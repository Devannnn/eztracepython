#!/bin/bash

# VARIABLES
LOG_DIR="../logs"
TIMES_TRACE_DIR="$LOG_DIR/times_trace"
OTF2_TRACE_DIR="$LOG_DIR/otf2_trace"
PYTHON_DIR="./../python_files"

# We consider that eztracepython is already installed
# If not, use script install.sh located at root folder
if [ ! -n "${USE_PYTORCH}" ]; then
    USE_PYTORCH=0
fi

if [ ! -d "${TIMES_TRACE_DIR}" ]; then
    mkdir "${TIMES_TRACE_DIR}"
fi

if [ "$EZTRACEPYTHON_TESTING" == "PYTHON" ]; then
    if ! { time python3 ${PYTHON_DIR}/simple_calls.py 0 1; } >/dev/null 2> "${TIMES_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_simple_calls.txt"; then
        echo "[ERROR] Execution simple_calls.py with EZTRACEPYTHON_TESTING = ${EZTRACEPYTHON_TESTING}"
        exit 1
    fi
    if ! { time python3 ${PYTHON_DIR}/simple_calls_many.py 1 2; } >/dev/null 2> "${TIMES_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_simple_calls_many.txt"; then
        echo "[ERROR] Execution simple_calls_many.py with EZTRACEPYTHON_TESTING = ${EZTRACEPYTHON_TESTING}"
        exit 1
    fi
    if [[ "$USE_PYTORCH" == 1 ]]; then
        { time python3 ${PYTHON_DIR}/pytorch_nn.py; } >/dev/null 2> "${TIMES_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_pytorch_nn.txt"
    fi
elif [ "$EZTRACEPYTHON_TESTING" == "FULL_FILTERED" ]; then
    if ! { time ./../../install/bin/eztrace.preload -t python -o ${OTF2_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_simple_calls ${PYTHON_DIR}/simple_calls.py -pyf "function_filter.txt" 0 1; } >/dev/null 2> "${TIMES_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_simple_calls.txt"; then
        echo "[ERROR] Execution simple_calls.py with EZTRACEPYTHON_TESTING = ${EZTRACEPYTHON_TESTING}"
        exit 1
    fi
    if ! { time ./../../install/bin/eztrace.preload -t python -o ${OTF2_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_simple_calls_many ${PYTHON_DIR}/simple_calls_many.py -pyf "function_filter.txt" 1 2; } >/dev/null 2> "${TIMES_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_simple_calls_many.txt"; then
        echo "[ERROR] Execution simple_calls_many.py with EZTRACEPYTHON_TESTING = ${EZTRACEPYTHON_TESTING}"
        exit 1
    fi
    if [[ "$USE_PYTORCH" == 1 ]]; then
        { time ./../../install/bin/eztrace.preload -t python -o ${OTF2_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_pytorch_nn ${PYTHON_DIR}/pytorch_nn.py -pyf "function_filter_pytorch.txt"; } >/dev/null 2> "${TIMES_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_pytorch_nn.txt"
    fi
else
    if ! { time ./../../install/bin/eztrace.preload -t python -o ${OTF2_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_simple_calls ${PYTHON_DIR}/simple_calls.py 0 1; } >/dev/null 2> "${TIMES_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_simple_calls.txt"; then
        echo "[ERROR] Execution simple_calls.py with EZTRACEPYTHON_TESTING = ${EZTRACEPYTHON_TESTING}"
        exit 1
    fi
    if ! { time ./../../install/bin/eztrace.preload -t python -o ${OTF2_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_simple_calls_many ${PYTHON_DIR}/simple_calls_many.py 1 2; } >/dev/null 2> "${TIMES_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_simple_calls_many.txt"; then
        echo "[ERROR] Execution simple_calls_many.py with EZTRACEPYTHON_TESTING = ${EZTRACEPYTHON_TESTING}"
        exit 1
    fi
    if [[ "$USE_PYTORCH" == 1 ]]; then
        { time ./../../install/bin/eztrace.preload -t python -o ${OTF2_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_pytorch_nn ${PYTHON_DIR}/pytorch_nn.py; } >/dev/null 2> "${TIMES_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_pytorch_nn.txt"
    fi
fi

