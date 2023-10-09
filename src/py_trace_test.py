from sys import settrace

# Variable pour activer/désactiver la trace
trace_enabled = True

# local trace function which returns itself
def my_tracer(frame, event, arg = None):
    global trace_enabled
    if not trace_enabled:
        return
    # extracts frame code
    code = frame.f_code
    # extracts calling function name
    func_name = code.co_name
    # extracts the line number
    line_no = frame.f_lineno
    print(f"[TRACER] {event} encountered in {func_name}() at line number {line_no} ")
    return my_tracer

def fun():
    return "GFG"

def check():
    return fun()

settrace(my_tracer)
check()

# Désactiver la trace après l'exécution
trace_enabled = False
