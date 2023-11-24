#!/bin/bash

export EZTRACEPYTHON_TESTING="CALLING"
./micro_benchmark.sh

export EZTRACEPYTHON_TESTING="INSTRUMENTATION"
./micro_benchmark.sh

export EZTRACEPYTHON_TESTING="FILTERING"
./micro_benchmark.sh

export EZTRACEPYTHON_TESTING="TESTING"
./micro_benchmark.sh

unset EZTRACEPYTHON_TESTING
./micro_benchmark.sh