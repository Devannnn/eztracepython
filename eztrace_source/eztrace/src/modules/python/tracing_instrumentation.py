#!/usr/bin/env python
# encoding: utf-8
import sys
import ctypes
import importlib
import importlib.util

# Verify args
if len(sys.argv) > 1:
    python_file = sys.argv[1]
    sys.argv[1:] = sys.argv[2:]
else:
    print("<Usage> tracing.py filename arg1 arg2 ...")
    exit()

# Call to the shared library
libdir = "@CMAKE_INSTALL_PREFIX@/@CMAKE_INSTALL_LIBDIR@"
python_c_path = libdir + "/libeztrace-python.so"
c_trace_lib = ctypes.CDLL(python_c_path)

# Definition of the function arguments and the return type for both functions
c_trace_lib.eztrace_python_enter.argtypes = [ctypes.c_char_p]
c_trace_lib.eztrace_python_enter.restype = ctypes.c_void_p
c_trace_lib.eztrace_python_leave.argtypes = [ctypes.c_char_p]
c_trace_lib.eztrace_python_leave.restype = ctypes.c_void_p

# Activates tracing
trace_enabled = True

# Define tracer function
def tracer(frame, event, arg):
    # INSTRUMENTATION
    global trace_enabled
    if not trace_enabled:
        return

# Import tested script as a module and executes it
spec = importlib.util.spec_from_file_location("module_name", python_file)
foo = importlib.util.module_from_spec(spec)
sys.settrace(tracer)
sys._getframe().f_trace = tracer
spec.loader.exec_module(foo)

# Disable tracing and clean C structures
trace_enabled = False
c_trace_lib.free_list()
