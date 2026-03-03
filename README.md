# EzTracePython

EzTracePython extends [EZTrace](https://eztrace.gitlab.io/eztrace/) with Python tracing work and experimentation scripts. This repository was developed as a third-year engineering project at the French engineering school Telecom SudParis under the supervision of Francois Trahay.

## Overview

- **What it is**: a student-led open-source extension around EZTrace, an HPC tracing framework.
- **Main contribution area**: Python tracing module work plus benchmarking and analysis workflows.
- **What to read first**:
  - [Python module source (`eztrace_source/eztrace/src/modules/python`)](eztrace_source/eztrace/src/modules/python)
  - [Project report (`archive/deliverables/report.pdf`)](archive/deliverables/report.pdf)
  - [Archive index (`archive/README.md`)](archive/README.md)

## Repository Scope

This repository contains:

- `eztrace_source/eztrace/`: EZTrace source tree used for the project, including the Python module and test infrastructure.
- `archive/`: project-level documents, including deliverables and internal meeting notes.

For upstream EZTrace reference documentation, see:

- [eztrace_source/eztrace/doc/building.md](eztrace_source/eztrace/doc/building.md)
- [eztrace_source/eztrace/doc/using.md](eztrace_source/eztrace/doc/using.md)
- [eztrace_source/eztrace/doc/plugin.md](eztrace_source/eztrace/doc/plugin.md)

## Quick Start

Review prerequisites and build options in [eztrace_source/eztrace/doc/building.md](eztrace_source/eztrace/doc/building.md).

## Results Summary

Benchmark artifacts are archived under `archive/results/`.


| Campaign    | Goal                                                                                       | Folder                                                 |
| ----------- | ------------------------------------------------------------------------------------------ | ------------------------------------------------------ |
| `campaign1` | Establish a baseline and identify the main overhead sources (instrumentation, filtering, and C-side recording). | [archive/results/campaign1](archive/results/campaign1) |
| `campaign2` | Evaluate the new filtering design and compare Python-side filtering with C-side filtering. | [archive/results/campaign2](archive/results/campaign2) |
| `campaign3` | Break down tracing overhead to isolate costly parts across Python code, Python-to-C calls, and C internals. | [archive/results/campaign3](archive/results/campaign3) |
| `campaign4` | Optimize function lookup by replacing the linked-list search with a hash table implementation. | [archive/results/campaign4](archive/results/campaign4) |
| `campaign5` | Reimplement the tracer in C (via CPython tracing APIs) to reduce Python tracer and Python-to-C transition costs. | [archive/results/campaign5](archive/results/campaign5) |
| `campaign6` | Provide a final end-to-end comparison of Python tracer vs C tracer, with and without filtering. | [archive/results/campaign6](archive/results/campaign6) |


## Upstream Integration

The Python tracing module developed in this project is integrated in the upstream EZTrace repository:

- [Upstream file: `src/modules/python/eztrace_python.c`](https://gitlab.com/eztrace/eztrace/-/blob/master/src/modules/python/eztrace_python.c?ref_type=heads)

## Credits

### Team Members

- Meryem Bouharra ([meryem.bouharra@telecom-sudparis.eu](mailto:meryem.bouharra@telecom-sudparis.eu))
- Devan Prigent ([devan.prgt@gmail.com](mailto:devan.prgt@gmail.com))
- Jules Risses ([jules.risse@gmail.com](mailto:jules.risse@gmail.com))

### Acknowledgments

- Upstream project: [EZTrace](https://eztrace.gitlab.io/eztrace/)
- Academic supervision: Francois Trahay, Telecom SudParis

