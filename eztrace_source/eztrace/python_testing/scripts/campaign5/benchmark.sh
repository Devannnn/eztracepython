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
FILE_WITH_PYTHON_FILTER="${TIMES_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_WITH_PYTHON_FILTERING_${SCRIPT_NAME}.txt"
FILE_WITH_C_FILTER="${TIMES_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_WITH_C_FILTERING_${SCRIPT_NAME}.txt"
FILE_WITHOUT_FILTER="${TIMES_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_WITHOUT_FILTERING_${SCRIPT_NAME}.txt"
FUNCTIONS_FILE="$ROOT_DIR/scripts/tests/function_filter.txt"

# EXECUTION WITHOUT FILTERING
if ! { time ./../../../install/bin/eztrace.preload -t python -o ${OTF2_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_${SCRIPT_NAME} ${PYTHON_DIR}/${SCRIPT_NAME}.py; } >/dev/null 2> "$FILE_WITHOUT_FILTER"; then
    echo "[ERROR] Execution ${SCRIPT_NAME}.py with EZTRACEPYTHON_TESTING = ${EZTRACEPYTHON_TESTING}"
    exit 1
fi

# CREATE FUNCTION_FILTER.TXT
if [ $SCRIPT_NAME == "pytorch_nn" ]; then
    echo "MSELoss backwards model loss_fn" > "$FUNCTIONS_FILE"
else
    echo "a" > "$FUNCTIONS_FILE"
fi

# EXECUTION WITH FILTERING IN PYTHON
export EZTPY_FUNCTION_FILTER="$FUNCTIONS_FILE"
if ! { time ./../../../install/bin/eztrace.preload -t python -o ${OTF2_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_${SCRIPT_NAME} ${PYTHON_DIR}/${SCRIPT_NAME}.py; } >/dev/null 2> "$FILE_WITH_PYTHON_FILTER"; then
    echo "[ERROR] Execution ${SCRIPT_NAME}.py with EZTRACEPYTHON_TESTING = ${EZTRACEPYTHON_TESTING}"
    exit 1
fi

# EXECUTION WITH FILTERING IN C
export EZTRACEPYTHON_TESTING="FILTERING_C"
if ! { time ./../../../install/bin/eztrace.preload -t python -o ${OTF2_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_${SCRIPT_NAME} ${PYTHON_DIR}/${SCRIPT_NAME}.py; } >/dev/null 2> "$FILE_WITH_C_FILTER"; then
    echo "[ERROR] Execution ${SCRIPT_NAME}.py with EZTRACEPYTHON_TESTING = ${EZTRACEPYTHON_TESTING}"
    exit 1
fi
unset EZTRACEPYTHON_TESTING
unset EZTPY_FUNCTION_FILTER

