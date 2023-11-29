#!/bin/bash

# We consider that eztracepython is already installed
# If not, use script install.sh located at root folder

if [ ! -n "${USE_PYTORCH}" ]; then
    USE_PYTORCH=0
fi

if [ ! -d "./../logs/times" ]; then
    mkdir "./../logs/times"
fi

if [[ "${EZTRACEPYTHON_TESTING}" == "FILTERING_BY_FUNCTIONS" ]]; then
    { time ./../../install/bin/eztrace.preload -t python -o ./../logs/${EZTRACEPYTHON_TESTING}/simple_calls ./../python_files/simple_calls.py "./function_filter.txt" 0 1; } >/dev/null 2> "./../logs/times/${EZTRACEPYTHON_TESTING}simple_calls.txt"
    { time ./../../install/bin/eztrace.preload -t python -o ./../logs/${EZTRACEPYTHON_TESTING}/simple_calls_many ./../python_files/simple_calls_many.py "./function_filter.txt" 1 2; } >/dev/null 2> "./../logs/times/${EZTRACEPYTHON_TESTING}simple_calls_many.txt"
    exit 0
fi

if [ ! -n "${EZTRACEPYTHON_TESTING}" ]; then
    EZTRACEPYTHON_TESTING=FULL
fi

{ time ./../../install/bin/eztrace.preload -t python -o ./../logs/${EZTRACEPYTHON_TESTING}/simple_calls ./../python_files/simple_calls.py 0 1; } >/dev/null 2> "./../logs/times/${EZTRACEPYTHON_TESTING}simple_calls.txt"
{ time ./../../install/bin/eztrace.preload -t python -o ./../logs/${EZTRACEPYTHON_TESTING}/simple_calls_many ./../python_files/simple_calls_many.py 1 2; } >/dev/null 2> "./../logs/times/${EZTRACEPYTHON_TESTING}simple_calls_many.txt"

if [[ "$USE_PYTORCH" == 1 ]]; then
    { time ./../../install/bin/eztrace.preload -t python -o ./../logs/${EZTRACEPYTHON_TESTING}/pytorch_nn ./../python_files/pytorch_nn.py; } >/dev/null 2> "./../logs/times/${EZTRACEPYTHON_TESTING}pytorch_nn.txt"
fi