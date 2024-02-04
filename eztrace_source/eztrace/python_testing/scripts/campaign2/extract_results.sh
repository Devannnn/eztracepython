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
printf "%-20s %-20s %-20s %-20s %-20s\n" "SCRIPT" "VANILLA" "WITHOUT_FILTER" "FILTER_PYTHON" "FILTER_C"
echo -e "SCRIPT VANILLA WITHOUT_FILTER FILTER_PYTHON FILTER_C">> "$OUTPUT_FILE"
for EZTRACEPYTHON_TESTING in "${EZTRACEPYTHON_TESTING_LIST[@]}"; do
    FILE_RESULT_VANILLA="${TIMES_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_VANILLA_${SCRIPT_NAME}.txt"
    FILE_RESULT_WITHOUT_FILTER="${TIMES_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_WITHOUT_FILTERING_${SCRIPT_NAME}.txt"
    FILE_RESULT_FOR_PYTHON_FILTER="${TIMES_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_WITH_PYTHON_FILTERING_${SCRIPT_NAME}.txt"
    FILE_RESULT_FOR_C_FILTER="${TIMES_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_WITH_C_FILTERING_${SCRIPT_NAME}.txt"

    if [ ! -e "$FILE_RESULT_VANILLA" ] || [ ! -e "$FILE_RESULT_WITHOUT_FILTER" ] || [ ! -e "$FILE_RESULT_FOR_PYTHON_FILTER" ] || [ ! -e "$FILE_RESULT_FOR_C_FILTER" ]; then
        echo "[ERROR] In $0, one or several of the following files do not exist: "
        echo "$FILE_RESULT_VANILLA"
        echo "$FILE_RESULT_WITHOUT_FILTER"
        echo "$FILE_RESULT_FOR_PYTHON_FILTER"
        echo "$FILE_RESULT_FOR_C_FILTER"
        exit 1
    fi

    RESULT_VANILLA=$(convert_to_seconds "$(grep "real" "$FILE_RESULT_VANILLA" | awk '{print $2}')")
    RESULT_WITHOUT_FILTER=$(convert_to_seconds "$(grep "real" "$FILE_RESULT_WITHOUT_FILTER" | awk '{print $2}')")
    RESULT_FOR_PYTHON_FILTER=$(convert_to_seconds "$(grep "real" "$FILE_RESULT_FOR_PYTHON_FILTER" | awk '{print $2}')")
    RESULT_FOR_C_FILTER=$(convert_to_seconds "$(grep "real" "$FILE_RESULT_FOR_C_FILTER" | awk '{print $2}')")

    printf "%-20s %-20s %-20s %-20s %-20s\n" "$EZTRACEPYTHON_TESTING" "${RESULT_VANILLA}s" "${RESULT_WITHOUT_FILTER}s" "${RESULT_FOR_PYTHON_FILTER}s" "${RESULT_FOR_C_FILTER}s"
    echo "$EZTRACEPYTHON_TESTING $RESULT_VANILLA $RESULT_WITHOUT_FILTER $RESULT_FOR_PYTHON_FILTER $RESULT_FOR_C_FILTER" >> "$OUTPUT_FILE"
done

exit 0