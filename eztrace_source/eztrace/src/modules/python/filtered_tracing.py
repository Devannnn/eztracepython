#!/usr/bin/env python
# encoding: utf-8
import sys
import ctypes
import importlib
import importlib.util

# Verify args
if len(sys.argv) > 1:
    functions_file = sys.argv[1]
    python_file = sys.argv[2]
    sys.argv[2:] = sys.argv[3:]
else:
    print("<Usage> tracing.py functions_file script arg1 arg2 ...")
    exit()


def get_function_to_filter(functions_file):
    with open(functions_file, 'r') as file:
        content = file.read()
        return content

functions_to_trace = get_function_to_filter(functions_file)

# Call to the shared library
libdir = "@CMAKE_INSTALL_PREFIX@/@CMAKE_INSTALL_LIBDIR@"
python_c_path = libdir + "/libeztrace-python.so"
c_trace_lib = ctypes.CDLL(python_c_path)

# Definition of the function arguments and the return type for both functions
c_trace_lib.eztrace_python_enter.argtypes = [ctypes.c_char_p]
c_trace_lib.eztrace_python_enter.restype = ctypes.c_void_p
c_trace_lib.eztrace_python_leave.argtypes = [ctypes.c_char_p]
c_trace_lib.eztrace_python_leave.restype = ctypes.c_void_p
c_trace_lib.free_list.restype = ctypes.c_void_p

# Activates tracing
trace_enabled = True

# Define tracer function
def tracer(frame, event, arg):
    global functions_to_trace
    global trace_enabled
    if not trace_enabled:
        return
    if (event != 'call') and (event != 'return'):
        return
    co = frame.f_code
    func_name = co.co_name
    if func_name == 'write':
        # Ignore write() calls from print statements
        return
    func_filename = co.co_filename
    caller = frame.f_back
    caller_filename = caller.f_code.co_filename

    if func_filename not in functions_to_trace:
        return

    # Filters importlib calls
    if func_filename == '<frozen importlib._bootstrap_external>' or func_filename == '<frozen importlib._bootstrap>':
        return
    if caller_filename == '<frozen importlib._bootstrap_external>' or caller_filename == '<frozen importlib._bootstrap>':
        return

    if (event == 'call'):
        c_trace_lib.eztrace_python_enter(
            func_name.encode('utf-8'))
    if (event == 'return'):
        c_trace_lib.eztrace_python_leave(
            func_name.encode('utf-8'))
    return tracer


# Import tested script as a module and executes it
spec = importlib.util.spec_from_file_location("module_name", python_file)
foo = importlib.util.module_from_spec(spec)
sys.settrace(tracer)
sys._getframe().f_trace = tracer
spec.loader.exec_module(foo)

# Disable tracing and clean C structures
trace_enabled = False
c_trace_lib.free_list()
