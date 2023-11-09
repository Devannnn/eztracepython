#!/usr/bin/env python
# encoding: utf-8
import sys
import ctypes
import importlib
import importlib.util
    
# Verify args
if len(sys.argv) > 1 :
    python_file = sys.argv[1]
    sys.argv[1:] = sys.argv[2:]
else:
    print("<Usage> tracing.py filename arg1 arg2 ...")
    exit()

# Call to the shared library
relative_path_to_library = "./../lib/libeztrace-python.so"
c_print_lib = ctypes.CDLL(relative_path_to_library)
# Definition of the function arguments and the return type for both functions
c_print_lib.eztrace_python_enter.argtypes = [ctypes.c_char_p, ctypes.c_int, ctypes.c_char_p, ctypes.c_int, ctypes.c_char_p]
c_print_lib.eztrace_python_enter.restype = ctypes.c_void_p
c_print_lib.eztrace_python_leave.argtypes = [ctypes.c_char_p, ctypes.c_int, ctypes.c_char_p, ctypes.c_int, ctypes.c_char_p]
c_print_lib.eztrace_python_leave.restype = ctypes.c_void_p 

# Variable pour activer/désactiver la trace
trace_enabled = True

# Definition of the tracer function
def tracer(frame, event, arg):
    global trace_enabled
    if not trace_enabled:
        return

    if (event != 'call') and (event != 'return') :
        return
    co = frame.f_code
    func_name = co.co_name
    if func_name == 'write':
        # Ignore write() calls from print statements
        return
    func_line_no = frame.f_lineno
    func_filename = co.co_filename
    caller = frame.f_back
    caller_line_no = caller.f_lineno
    caller_filename = caller.f_code.co_filename

    if func_filename == '<frozen importlib._bootstrap_external>' or func_filename == '<frozen importlib._bootstrap>':
        return
    if caller_filename == '<frozen importlib._bootstrap_external>' or caller_filename == '<frozen importlib._bootstrap>':
        return

    if (event == 'call'):
        c_print_lib.eztrace_python_enter(
            func_name.encode('utf-8'),
            ctypes.c_int(func_line_no),
            func_filename.encode('utf-8'),
            ctypes.c_int(caller_line_no),
            caller_filename.encode('utf-8'))
    if (event == 'return'):
        c_print_lib.eztrace_python_leave(
            func_name.encode('utf-8'),
            ctypes.c_int(func_line_no),
            func_filename.encode('utf-8'),
            ctypes.c_int(caller_line_no),
            caller_filename.encode('utf-8'))
    return tracer


spec=importlib.util.spec_from_file_location("module_name", python_file)
foo = importlib.util.module_from_spec(spec)
sys.settrace(tracer)
sys._getframe().f_trace = tracer
spec.loader.exec_module(foo)

# Désactiver la trace après l'exécution
trace_enabled = False

