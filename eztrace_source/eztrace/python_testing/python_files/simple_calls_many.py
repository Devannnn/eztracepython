import sys
arg1 = sys.argv[1]
arg2 = sys.argv[2]
NB_EXEC = 100000
NB_EXEC_INSIDE = 10


def b(arg):
    print(f'execution dans b() with arg = {arg}')
    return 1


def a(arg1, arg2):
    print(f'execution dans a() with arg = {arg1}')
    for i in range(NB_EXEC_INSIDE):
        b(arg2)
        arg2 += 1
    return 2


for i in range(NB_EXEC):
    a(arg1, arg2)
