#!/bin/bash
# We consider that eztracepython is already installed. 
# If not, use script install.sh located at root folder

# VARIABLES
SCRIPT_NAME=$1
ROOT_DIR="./../.."
PYTHON_DIR="$ROOT_DIR/python_files"
LOG_DIR="$ROOT_DIR/logs"
TIMES_TRACE_DIR="$LOG_DIR/times_trace"
OTF2_TRACE_DIR="$LOG_DIR/otf2_trace"

# TARGET FOLDERS
FILE_FUNCTIONS="$ROOT_DIR/scripts/tests/function_filter.txt"
FILE_RESULT_PYTHON="${TIMES_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_PYTHON_${SCRIPT_NAME}.txt"
FILE_RESULT_PYTHON_TRACER="${TIMES_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_PYTHON_TRACER_${SCRIPT_NAME}.txt"
FILE_RESULT_C_TRACER="${TIMES_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_C_TRACER_${SCRIPT_NAME}.txt"

# EXECUTION WITHOUT EZTRACEPYTHON
if ! { time python3 ${PYTHON_DIR}/${SCRIPT_NAME}.py ; } >/dev/null 2> $FILE_RESULT_PYTHON; then
    echo "[ERROR] Execution ${SCRIPT_NAME}.py with EZTRACEPYTHON_TESTING = ${EZTRACEPYTHON_TESTING}"
    exit 1
fi

# EXECUTION WITH PYTHON TRACER
if ! { time ./../../../install/bin/eztrace.preload -t python -o ${OTF2_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_${SCRIPT_NAME} ${PYTHON_DIR}/${SCRIPT_NAME}.py; } >/dev/null 2> "$FILE_RESULT_PYTHON_TRACER"; then
    echo "[ERROR] Execution ${SCRIPT_NAME}.py with EZTRACEPYTHON_TESTING = ${EZTRACEPYTHON_TESTING}"
    exit 1
fi

# EXECUTION WITH EZTRACEPYTHON WITH TRACER C
export EZTRACEPYTHON_TESTING="TRACING_FULL_C"
if ! { time ./../../../install/bin/eztrace.preload -t python -o ${OTF2_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_${SCRIPT_NAME} ${PYTHON_DIR}/${SCRIPT_NAME}.py; } >/dev/null 2> "$FILE_RESULT_C_TRACER"; then
    echo "[ERROR] Execution ${SCRIPT_NAME}.py with EZTRACEPYTHON_TESTING = ${EZTRACEPYTHON_TESTING}"
    exit 1
fi

unset EZTRACEPYTHON_TESTING
