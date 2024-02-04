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
FILE_RESULT_WITHOUT_FILTER="${TIMES_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_WITHOUT_FILTERING_${SCRIPT_NAME}.txt"
FILE_RESULT_FOR_PYTHON_FILTER="${TIMES_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_WITH_PYTHON_FILTERING_${SCRIPT_NAME}.txt"
FILE_RESULT_FOR_C_FILTER="${TIMES_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_WITH_C_FILTERING_${SCRIPT_NAME}.txt"

# EXECUTION WITHOUT EZTRACEPYTHON
if ! { time python3 ${PYTHON_DIR}/${SCRIPT_NAME}.py ; } >/dev/null 2> $FILE_RESULT_PYTHON; then
    echo "[ERROR] Execution ${SCRIPT_NAME}.py with EZTRACEPYTHON_TESTING = ${EZTRACEPYTHON_TESTING}"
    exit 1
fi

# EXECUTION WITH EZTRACEPYTHON WITHOUT FILTERING
if ! { time ./../../../install/bin/eztrace.preload -t python -o ${OTF2_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_${SCRIPT_NAME} ${PYTHON_DIR}/${SCRIPT_NAME}.py; } >/dev/null 2> "$FILE_RESULT_WITHOUT_FILTER"; then
    echo "[ERROR] Execution ${SCRIPT_NAME}.py with EZTRACEPYTHON_TESTING = ${EZTRACEPYTHON_TESTING}"
    exit 1
fi

# CREATE FUNCTION_FILTER.TXT
if [ $SCRIPT_NAME == "pytorch_nn" ]; then
    echo "linspace sin tensor unsqueeze print zero_grad backward parameters" > "$FILE_FUNCTIONS"
elif [ $SCRIPT_NAME == "simple_calls_many" ]; then
    echo "a" > "$FILE_FUNCTIONS"
elif [ $SCRIPT_NAME == "numpy_nn" ]; then
    echo "linspace sin array time dot sum transpose column_stack" > "$FILE_FUNCTIONS"
elif [ $SCRIPT_NAME == "pandas_example" ]; then
    export EZTPY_SOURCE_FILTER=1
    echo "" > "$FILE_FUNCTIONS"
else
    echo "a" > "$FILE_FUNCTIONS"
fi

# EXECUTION WITH EZTRACEPYTHON WITH FILTERING IN PYTHON
export EZTPY_FUNCTION_FILTER="$FILE_FUNCTIONS"
if ! { time ./../../../install/bin/eztrace.preload -t python -o ${OTF2_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_${SCRIPT_NAME} ${PYTHON_DIR}/${SCRIPT_NAME}.py; } >/dev/null 2> "$FILE_RESULT_FOR_PYTHON_FILTER"; then
    echo "[ERROR] Execution ${SCRIPT_NAME}.py with EZTRACEPYTHON_TESTING = ${EZTRACEPYTHON_TESTING}"
    exit 1
fi

# EXECUTION WITH EZTRACEPYTHON WITH FILTERING IN C
export EZTRACEPYTHON_TESTING="FILTERING_C"
if ! { time ./../../../install/bin/eztrace.preload -t python -o ${OTF2_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_${SCRIPT_NAME} ${PYTHON_DIR}/${SCRIPT_NAME}.py; } >/dev/null 2> "$FILE_RESULT_FOR_C_FILTER"; then
    echo "[ERROR] Execution ${SCRIPT_NAME}.py with EZTRACEPYTHON_TESTING = ${EZTRACEPYTHON_TESTING}"
    exit 1
fi
unset EZTRACEPYTHON_TESTING
unset EZTPY_FUNCTION_FILTER

