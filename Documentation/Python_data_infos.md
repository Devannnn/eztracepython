# Python Frame and Code objects and what you can get from them

Quick recap of the attributes and methods available for frame and code objects, which are used by python tracer functions.
They all are internal types, used internally by the interpreter are exposed to the user. Their definitions may change with future versions of the interpreter.
SOURCE = https://docs.python.org/3/reference/datamodel.html#code-objects

## Frame Object

Frame objects represent execution frames. They may occur in traceback objects, and are also passed to registered trace functions.

### Attributes

_Read only_
| Attribute Name | Description |
| ----------------- | ----------- |
| `f_back` | Previous stack frame (towards the caller), or None if this is the bottom stack frame |
| `f_code` | Code object being executed in this frame |
| `f_locals` | Dictionary used to look up local variables |
| `f_globals` | Dictionary used to look up global variables |
| `f_builtins` | Used too lookup built-in (intrinsic) names |
| `f_lasti` | Precise instruction (this is an index into the bytecode string of the code object) |

_Writeable_
| Attribute Name | Description |
| ----------------- | ----------- |
| `f_trace` | If not None, is a function called for various events during code execution |
| `f_trace_lines` | Normally an event is triggered for each new source line - this can be disabled by setting it to False |
| `f_trace_opcodes` | Allows per-opcode events to be requested by setting it to True |
| `f_lineno` | Writing to this from within a trace function jumps to the given line |

### Methods

`.clear()`

- This method clears all references to local variables held by the frame. Also, if the frame belonged to a generator, the generator is finalized.

## Code Object

Code objects represent byte-compiled executable Python code, or bytecode. The difference between a code object and a function object is that the function object contains an explicit reference to the function’s globals (the module in which it was defined), while a code object contains no context; also the default argument values are stored in the function object, not in the code object (because they represent values calculated at run-time). Unlike function objects, code objects are immutable and contain no references (directly or indirectly) to mutable objects.

### Attributes

_Read only_
| Attribute Name | Deco_name scription |
| ----------------- | ----------- |
| `co_name` | Function name |
| `co_qualname` | Fully qualified function name |
| `co_argcount` | Total number of positional arguments (including positional-only arguments and default values); |
| `co_posonlyargcount` | Number of positional-only arguments (including default values); |
| `co_kwonlyargcount` | Number of keyword-only arguments (including default values) |
| `co_nlocals` | Number of local variables used by the function (including arguments) |
| `co_varnames` | Tuple containing the names of the local variables (starting with the argument names) |
| `co_cellvars` | Tuple containing the names of local variables that are referenced by nested functions |
| `co_freevars` | Tuple containing the names of free variables |
| `co_code` | String representing the sequence of bytecode instructions |
| `co_consts` | Tuple containing the literals used by the bytecode. If a code object represents a function, the first item in co_consts is the documentation string of the function, or None if undefined. |
| `co_names` | Tuple containing the names used by the bytecode |
| `co_filename` | Filename from which the code was compiled |
| `co_firstlineno` | First line number of the function |
| `co_lnotab` | String encoding the mapping from bytecode offsets to line numbers |
| `co_stacksize` | Integer encoding a number of flags for the interpreter |
| `co_flags` | Integer encoding a number of flags for the interpreter, see [HERE](https://docs.python.org/3/reference/datamodel.html#code-objects) for more |

### Methods

`.co_positions()`

- Returns an iterable over the source code positions of each bytecode instruction in the code object.
  The iterator returns tuples containing the `(start_line, end_line, start_column, end_column)`. The i-th tuple corresponds to the position of the source code that compiled to the i-th instruction. Column information is 0-indexed utf-8 byte offsets on the given source line.
  This positional information can be missing. A non-exhaustive lists of cases where this may happen:

  - Running the interpreter with -X no_debug_ranges.
  - Loading a pyc file compiled while using -X no_debug_ranges.
  - Position tuples corresponding to artificial instructions.
  - Line and column numbers that can’t be represented due to implementation specific limitations.

  When this occurs, some or all of the tuple elements can be None.
