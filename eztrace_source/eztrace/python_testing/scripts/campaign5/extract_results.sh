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
printf "%-20s %-20s %-20s %-20s\n" "SCRIPT" "WITHOUT_FILTER" "FILTER_PYTHON" "FILTER_C"
echo -e "SCRIPT WITHOUT_FILTER FILTER_PYTHON FILTER_C">> "$OUTPUT_FILE"
for EZTRACEPYTHON_TESTING in "${EZTRACEPYTHON_TESTING_LIST[@]}"; do
    file_without_filter="${TIMES_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_WITHOUT_FILTERING_${SCRIPT_NAME}.txt"
    file_with_python_filter="${TIMES_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_WITH_PYTHON_FILTERING_${SCRIPT_NAME}.txt"
    file_with_c_filter="${TIMES_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_WITH_C_FILTERING_${SCRIPT_NAME}.txt"

    if [ ! -e "$file_without_filter" ] || [ ! -e "$file_with_python_filter" ] || [ ! -e "$file_with_c_filter" ]; then
        echo "[ERROR] In $0, one or both of the following files do not exist: "
        echo "$file_without_filter"
        echo "$file_with_python_filter"
        echo "$file_with_c_filter"
        exit 1
    fi

    result_without_filter=$(convert_to_seconds "$(grep "real" "$file_without_filter" | awk '{print $2}')")
    result_with_python_filter=$(convert_to_seconds "$(grep "real" "$file_with_python_filter" | awk '{print $2}')")
    result_with_c_filter=$(convert_to_seconds "$(grep "real" "$file_with_c_filter" | awk '{print $2}')")

    printf "%-20s %-20s %-20s %-20s\n" "$EZTRACEPYTHON_TESTING" "${result_without_filter}s" "${result_with_python_filter}s" "${result_with_c_filter}s"
    echo "$EZTRACEPYTHON_TESTING $result_without_filter $result_with_python_filter $result_with_c_filter" >> "$OUTPUT_FILE"
done

exit 0