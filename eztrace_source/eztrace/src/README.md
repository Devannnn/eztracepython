# Source Tree Overview

This directory contains EZTrace source code, including core runtime, instrumentation, and modules.

## Main Subdirectories

- `core/`: core tracing runtime and shared internals.
- `instrumentation/`: instrumentation mechanisms and tracing hooks.
- `modules/`: module implementations (MPI, OpenMP, Pthread, CUDA, Python, etc.).
- `eztrace-lib/`: shared library/runtime support code.
- `plugin_creator/`: plugin generation templates and tooling.

## Project-Relevant Area

For EzTracePython work, start with:

- `modules/python/`


