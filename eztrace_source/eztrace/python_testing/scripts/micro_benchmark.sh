#!/bin/bash

# We consider that eztracepython is already installed
# If not, use script install.sh located at root folder

if [ ! -n "${USE_PYTORCH}" ]; then
    USE_PYTORCH=0
fi

if [ ! -d "./../logs/times_trace" ]; then
    mkdir "./../logs/times_trace"
fi

if [ "$EZTRACEPYTHON_TESTING" == "PYTHON" ]; then
    if ! { time python3 ./../python_files/simple_calls.py 0 1; } >/dev/null 2> "./../logs/times_trace/${EZTRACEPYTHON_TESTING}_simple_calls.txt"; then
        echo "[ERROR] Execution simple_calls.py with EZTRACEPYTHON_TESTING = ${EZTRACEPYTHON_TESTING}"
        exit 1
    fi
    if ! { time python3 ./../python_files/simple_calls_many.py 1 2; } >/dev/null 2> "./../logs/times_trace/${EZTRACEPYTHON_TESTING}_simple_calls_many.txt"; then
        echo "[ERROR] Execution simple_calls_many.py with EZTRACEPYTHON_TESTING = ${EZTRACEPYTHON_TESTING}"
        exit 1
    fi
    if [[ "$USE_PYTORCH" == 1 ]]; then
        { time python3 ./../python_files/pytorch_nn.py; } >/dev/null 2> "./../logs/times_trace/${EZTRACEPYTHON_TESTING}_pytorch_nn.txt"
    fi
elif [ "$EZTRACEPYTHON_TESTING" == "FULL_FILTERED" ]; then
    if ! { time ./../../install/bin/eztrace.preload -t python -o ./../logs/oft2_trace/${EZTRACEPYTHON_TESTING}_simple_calls ./../python_files/simple_calls.py -pyf "function_filter.txt" 0 1; } >/dev/null 2> "./../logs/times_trace/${EZTRACEPYTHON_TESTING}_simple_calls.txt"; then
        echo "[ERROR] Execution simple_calls.py with EZTRACEPYTHON_TESTING = ${EZTRACEPYTHON_TESTING}"
        exit 1
    fi
    if ! { time ./../../install/bin/eztrace.preload -t python -o ./../logs/oft2_trace/${EZTRACEPYTHON_TESTING}_simple_calls_many ./../python_files/simple_calls_many.py -pyf "function_filter.txt" 1 2; } >/dev/null 2> "./../logs/times_trace/${EZTRACEPYTHON_TESTING}_simple_calls_many.txt"; then
        echo "[ERROR] Execution simple_calls_many.py with EZTRACEPYTHON_TESTING = ${EZTRACEPYTHON_TESTING}"
        exit 1
    fi
    if [[ "$USE_PYTORCH" == 1 ]]; then
        { time ./../../install/bin/eztrace.preload -t python -o ./../logs/oft2_trace/${EZTRACEPYTHON_TESTING}_pytorch_nn ./../python_files/pytorch_nn.py -pyf "function_filter_pytorch.txt"; } >/dev/null 2> "./../logs/times_trace/${EZTRACEPYTHON_TESTING}_pytorch_nn.txt"
    fi
else
    if ! { time ./../../install/bin/eztrace.preload -t python -o ./../logs/oft2_trace/${EZTRACEPYTHON_TESTING}_simple_calls ./../python_files/simple_calls.py 0 1; } >/dev/null 2> "./../logs/times_trace/${EZTRACEPYTHON_TESTING}_simple_calls.txt"; then
        echo "[ERROR] Execution simple_calls.py with EZTRACEPYTHON_TESTING = ${EZTRACEPYTHON_TESTING}"
        exit 1
    fi
    if ! { time ./../../install/bin/eztrace.preload -t python -o ./../logs/oft2_trace/${EZTRACEPYTHON_TESTING}_simple_calls_many ./../python_files/simple_calls_many.py 1 2; } >/dev/null 2> "./../logs/times_trace/${EZTRACEPYTHON_TESTING}_simple_calls_many.txt"; then
        echo "[ERROR] Execution simple_calls_many.py with EZTRACEPYTHON_TESTING = ${EZTRACEPYTHON_TESTING}"
        exit 1
    fi
    if [[ "$USE_PYTORCH" == 1 ]]; then
        { time ./../../install/bin/eztrace.preload -t python -o ./../logs/oft2_trace/${EZTRACEPYTHON_TESTING}_pytorch_nn ./../python_files/pytorch_nn.py; } >/dev/null 2> "./../logs/times_trace/${EZTRACEPYTHON_TESTING}_pytorch_nn.txt"
    fi
fi

