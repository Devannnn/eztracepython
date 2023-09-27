import sys
import trace
import sys
import importlib
import importlib.util

def trace_calls(frame, event, arg):
#    print("Event "+event);
    if event != 'call' and event != 'return':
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
    print('%s to %s on line %s of %s from line %s of %s' % \
        (event, func_name, func_line_no, func_filename,
         caller_line_no, caller_filename))
    return  trace_calls

module_filename=sys.argv[1]

spec=importlib.util.spec_from_file_location("module_name", module_filename)
foo = importlib.util.module_from_spec(spec)

print("about to run")
sys.settrace(trace_calls)
sys._getframe().f_trace = trace_calls
spec.loader.exec_module(foo)

print("run done")

