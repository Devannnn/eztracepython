import sys
arg1 = sys.argv[1]
arg2 = sys.argv[2]

def b(arg):
    print(f'execution dans b() with arg = {arg}')
    return 1

def a(arg1,arg2):
    print(f'execution dans a() with arg = {arg1}')
    b(arg2)
    return 2

a(arg1,arg2)