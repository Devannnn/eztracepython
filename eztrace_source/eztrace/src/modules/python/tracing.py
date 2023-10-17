#!/usr/bin/env python
# encoding: utf-8

import sys
import ctypes

# Call to the shared library
c_print_lib = ctypes.CDLL('./c_function.so')
# Definition of the function arguments
c_print_lib.c_print.argtypes = [
    ctypes.c_char_p, ctypes.c_int, ctypes.c_char_p, ctypes.c_int, ctypes.c_char_p]
# Definition of the return type
c_print_lib.c_print.restype = ctypes.c_void_p


def trace_calls(frame, event, arg):
    if event != 'call':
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

    # The next two lines allow to call a C function
    c_print_lib.c_print(
        func_name.encode('utf-8'),
        ctypes.c_int(func_line_no),
        func_filename.encode('utf-8'),
        ctypes.c_int(caller_line_no),
        caller_filename.encode('utf-8')
    )


def b():
    print('in b()')


def a():
    print('in a()')
    b()


sys.settrace(trace_calls)
a()
