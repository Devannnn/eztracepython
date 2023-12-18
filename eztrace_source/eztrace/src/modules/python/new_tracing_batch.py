#!/usr/bin/env python
# encoding: utf-8
import sys
import ctypes
import importlib.util
import time

# Verify args
if len(sys.argv) > 1:
    python_file = sys.argv[1]
    sys.argv[1:] = sys.argv[2:]
else:
    print("<Usage> tracing.py python_file arg1 arg2 ...")
    exit()
    

# Constants and Configurations
LIB_DIR = "@CMAKE_INSTALL_PREFIX@/@CMAKE_INSTALL_LIBDIR@"

def load_eztrace_library():
    python_c_path = f"{LIB_DIR}/libeztrace-python.so"
    try:
        return ctypes.CDLL(python_c_path)
    except OSError as e:
        print(f"Failed to load the eztrace library: {e}")
        sys.exit(1)

def register_filters(c_trace_lib, source_module_name):
    try:
        c_trace_lib.register_filters(source_module_name.encode('utf-8'))
    except Exception as e:
        print(f"Error registering filters: {e}")
        sys.exit(1)

# Buffer to accumulate function entry and exit data
function_calls_buffer = []

# Function to flush the buffer to the C library
def flush_buffer(c_trace_lib):
    if function_calls_buffer:
        # Assuming a function to batch process entries in the C library
        for event_type, func_name in function_calls_buffer:
            if event_type == 'call':
                c_trace_lib.eztrace_python_enter(func_name)
            elif event_type == 'return':
                c_trace_lib.eztrace_python_leave(func_name)
        # Clear the buffer after flushing
        function_calls_buffer.clear()

# Modified tracer function to buffer function calls
def tracer(frame, event, arg):
    module_name = frame.f_globals.get('__name__', "")
    func_name = frame.f_code.co_name

    # FILTERING
    res = c_trace_lib.filtering_in_c(event.encode('utf-8'),
                                     module_name.encode('utf-8'),
                                     func_name.encode('utf-8'))
    if res == 1:
        return None

    # TRACING
    if event == 'call':
        function_calls_buffer.append(('call', func_name.encode('utf-8')))
    elif event == 'return':
        function_calls_buffer.append(('return', func_name.encode('utf-8')))

    return tracer

if __name__ == "__main__":
    # Verify args
    if len(sys.argv) > 1:
        python_file = sys.argv[1]
        sys.argv[1:] = sys.argv[2:]
    else:
        print("<Usage> tracing.py python_file arg1 arg2 ...")
        sys.exit(1)

    # Load the shared library
    c_trace_lib = load_eztrace_library()
    source_module_name = f"eztracepython_{python_file.split('/')[-1]}"

    # Register filters
    register_filters(c_trace_lib, source_module_name)

    # Import tested script as a module and execute it
    spec = importlib.util.spec_from_file_location(source_module_name, python_file)
    foo = importlib.util.module_from_spec(spec)
    sys.settrace(tracer)
    sys._getframe().f_trace = tracer

    # Periodically flush the buffer (adjust the interval as needed)
    flush_interval = 100  # For example, flush every 100 function calls
    for i, frame in enumerate(foo.frames()):
        try:
            # Execute the frame
            frame.f_globals.update(foo.__dict__)
            frame.f_locals.update(foo.__dict__)
            exec(frame.f_code, frame.f_globals, frame.f_locals)
        finally:
            # Disable tracing after executing the frame
            sys.settrace(None)
            # Flush the buffer periodically
            if i % flush_interval == 0:
                flush_buffer(c_trace_lib)

    # Flush any remaining entries in the buffer
    flush_buffer(c_trace_lib)

