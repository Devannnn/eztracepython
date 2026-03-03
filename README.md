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
| `campaign1` | Baseline comparison across Python, instrumentation, filtering, and full tracing modes.     | [archive/results/campaign1](archive/results/campaign1) |
| `campaign2` | Compare full tracing with Python-side filtering and C-side filtering strategies.           | [archive/results/campaign2](archive/results/campaign2) |
| `campaign3` | Measure low-level Python tracing overhead versus plain Python execution.                   | [archive/results/campaign3](archive/results/campaign3) |
| `campaign4` | Evaluate timer-based Python function filtering impact on performance.                      | [archive/results/campaign4](archive/results/campaign4) |
| `campaign5` | Compare full C tracing and timer-based full C tracing modes.                               | [archive/results/campaign5](archive/results/campaign5) |
| `campaign6` | End-to-end comparison of full tracing variants with and without filtering in Python and C. | [archive/results/campaign6](archive/results/campaign6) |


## Credits

### Team Members

- Meryem Bouharra ([meryem.bouharra@telecom-sudparis.eu](mailto:meryem.bouharra@telecom-sudparis.eu))
- Devan Prigent ([devan.prgt@gmail.com](mailto:devan.prgt@gmail.com))
- Jules Risses ([jules.risse@gmail.com](mailto:jules.risse@gmail.com))

### Acknowledgments

- Upstream project: [EZTrace](https://eztrace.gitlab.io/eztrace/)
- Academic supervision: Francois Trahay, Telecom SudParis

