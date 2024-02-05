# VARIABLES
EZTRACEPYTHON_TESTING_LIST=("FULL")
LOG_DIR="../../logs"
TIMES_TRACE_DIR="$LOG_DIR/times_trace"
OTF2_TRACE_DIR="$LOG_DIR/otf2_trace"

# ARGUMENTS
if [ $# -ne 2 ]; then
    echo "Usage: $0 SCRIPT_NAME OUTPUT_FILE"
    exit 1
fi
SCRIPT_NAME=$1
OUTPUT_FILE=$2
if [ -e "$OUTPUT_FILE" ]; then
    rm "$OUTPUT_FILE"
fi

# EXTRACT RESULTS
convert_to_seconds() {
    local duration=$1
    local minutes=$(echo "$duration" | cut -dm -f1)
    local seconds=$(echo "$duration" | cut -dm -f2 | tr -d 's' | tr ',' '.')    
    local total_seconds=$(echo "$minutes * 60 + $seconds" | bc)
    if [ "${total_seconds:0:1}" = "." ]; then
        total_seconds="0$total_seconds"
    fi
    echo "$total_seconds"
}

# DISPLAY RESULTS TABLE
echo -e "\e[1;42m\e[1;33m Results for ${SCRIPT_NAME}.py \e[0m"
echo -e "\e[1;41m\e[1;33m Performance \e[0m"
echo "${SCRIPT_NAME}.py" >> "$OUTPUT_FILE"
printf "%-20s %-20s %-20s %-20s %-20s %-20s\n" "SCRIPT" "PYTHON" "PYTHON_TRACER" "PYTHON_TRACER_FILTERED" "C_TRACER" "C_TRACER_FILTERED"
echo -e "SCRIPT PYTHON PYTHON_TRACER PYTHON_TRACER_FILTERED C_TRACER C_TRACER_FILTERED">> "$OUTPUT_FILE"
for EZTRACEPYTHON_TESTING in "${EZTRACEPYTHON_TESTING_LIST[@]}"; do
    FILE_RESULT_PYTHON="${TIMES_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_PYTHON_${SCRIPT_NAME}.txt"
    FILE_RESULT_PYTHON_TRACER="${TIMES_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_PYTHON_TRACER_${SCRIPT_NAME}.txt"
    FILE_RESULT_PYTHON_TRACER_FILTERED="${TIMES_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_PYTHON_TRACER_FILTERED_${SCRIPT_NAME}.txt"
    FILE_RESULT_C_TRACER="${TIMES_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_C_TRACER_${SCRIPT_NAME}.txt"
    FILE_RESULT_C_TRACER_FILTERED="${TIMES_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_C_TRACER_FILTERED_${SCRIPT_NAME}.txt"

    if [ ! -e "$FILE_RESULT_PYTHON" ] || [ ! -e "$FILE_RESULT_PYTHON_TRACER" ] || [ ! -e "$FILE_RESULT_PYTHON_TRACER_FILTERED" ] || [ ! -e "$FILE_RESULT_C_TRACER" ] || [ ! -e "$FILE_RESULT_C_TRACER_FILTERED" ]; then
        echo "[ERROR] In $0, one or several of the following files do not exist: "
        echo "$FILE_RESULT_PYTHON"
        echo "$FILE_RESULT_PYTHON_TRACER"
        echo "$FILE_RESULT_PYTHON_TRACER_FILTERED"
        echo "$FILE_RESULT_C_TRACER"
        echo "$FILE_RESULT_C_TRACER_FILTERED"
        exit 1
    fi

    RESULT_PYTHON=$(convert_to_seconds "$(grep "real" "$FILE_RESULT_PYTHON" | awk '{print $2}')")
    RESULT_PYTHON_TRACER=$(convert_to_seconds "$(grep "real" "$FILE_RESULT_PYTHON_TRACER" | awk '{print $2}')")
    RESULT_PYTHON_TRACER_FILTERED=$(convert_to_seconds "$(grep "real" "$FILE_RESULT_PYTHON_TRACER_FILTERED" | awk '{print $2}')")
    RESULT_C_TRACER=$(convert_to_seconds "$(grep "real" "$FILE_RESULT_C_TRACER" | awk '{print $2}')")
    RESULT_C_TRACER_FILTERED=$(convert_to_seconds "$(grep "real" "$FILE_RESULT_C_TRACER_FILTERED" | awk '{print $2}')")

    printf "%-20s %-20s %-20s %-20s %-20s %-20s\n" "TIME" "${RESULT_PYTHON}s" "${RESULT_PYTHON_TRACER}s" "${RESULT_PYTHON_TRACER_FILTERED}s" "${RESULT_C_TRACER}s" "${RESULT_C_TRACER_FILTERED}s"
    echo "$EZTRACEPYTHON_TESTING $RESULT_PYTHON $RESULT_PYTHON_TRACER $RESULT_PYTHON_TRACER_FILTERED $RESULT_C_TRACER $RESULT_C_TRACER_FILTERED" >> "$OUTPUT_FILE"
done

exit 0