import ctypes


c_print_lib = ctypes.CDLL('./c_function.so')

c_print_lib.c_print()

