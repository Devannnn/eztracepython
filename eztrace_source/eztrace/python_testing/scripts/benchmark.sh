#!/bin/bash
# We consider that eztracepython is already installed. 
# If not, use script install.sh located at root folder

# VARIABLES
SCRIPT_NAME=$1
LOG_DIR="../logs"
TIMES_TRACE_DIR="$LOG_DIR/times_trace"
OTF2_TRACE_DIR="$LOG_DIR/otf2_trace"
PYTHON_DIR="./../python_files"

FILE_WITHOUT_FILTER="${TIMES_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_WITHOUT_FILTERING_${SCRIPT_NAME}.txt"
FILE_WITH_FILTER="${TIMES_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_WITH_FILTERING_${SCRIPT_NAME}.txt"

# EXECUTE BENCHMARK
if [ "$EZTRACEPYTHON_TESTING" == "PYTHON" ]; then
    if ! { time python3 ${PYTHON_DIR}/${SCRIPT_NAME}.py ; } >/dev/null 2> $FILE_WITHOUT_FILTER; then
        echo "[ERROR] Execution ${SCRIPT_NAME}.py with EZTRACEPYTHON_TESTING = ${EZTRACEPYTHON_TESTING}"
        exit 1
    fi
    cp "$FILE_WITHOUT_FILTER" "$FILE_WITH_FILTER"
else
    # EXECUTION WITH FILTERING
    if ! { time ./../../install/bin/eztrace.preload -t python -o ${OTF2_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_${SCRIPT_NAME} ${PYTHON_DIR}/${SCRIPT_NAME}.py -pyf "function_filter.txt"; } >/dev/null 2> "${TIMES_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_WITH_FILTERING_${SCRIPT_NAME}.txt"; then
        echo "[ERROR] Execution ${SCRIPT_NAME}.py with EZTRACEPYTHON_TESTING = ${EZTRACEPYTHON_TESTING}"
        exit 1
    fi
    # EXECUTION WITHOUT FILTERING
    if ! { time ./../../install/bin/eztrace.preload -t python -o ${OTF2_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_${SCRIPT_NAME} ${PYTHON_DIR}/${SCRIPT_NAME}.py; } >/dev/null 2> "${TIMES_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_WITHOUT_FILTERING_${SCRIPT_NAME}.txt"; then
        echo "[ERROR] Execution ${SCRIPT_NAME}.py with EZTRACEPYTHON_TESTING = ${EZTRACEPYTHON_TESTING}"
        exit 1
    fi
fi
