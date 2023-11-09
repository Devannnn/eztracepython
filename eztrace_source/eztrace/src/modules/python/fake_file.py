def b():
    print('execution dans b()')
    return 1

def a():
    print('execution dans a()')
    b()
    return 2

a()