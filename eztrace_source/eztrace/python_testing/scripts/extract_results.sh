# VARIABLES
EZTRACEPYTHON_TESTING_LIST=("PYTHON" "CALLING" "INSTRUMENTATION" "FILTERING" "FULL")
LOG_DIR="../logs"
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
printf "%-20s %-10s %-10s\n" "SCRIPT" "RESULT" "RESULT_FILTERED"
echo -e "SCRIPT RESULT RESULT_FILTERED">> "$OUTPUT_FILE"
for EZTRACEPYTHON_TESTING in "${EZTRACEPYTHON_TESTING_LIST[@]}"; do
    file_without_filter="${TIMES_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_WITHOUT_FILTERING_${SCRIPT_NAME}.txt"
    file_with_filter="${TIMES_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_WITH_FILTERING_${SCRIPT_NAME}.txt"

    if [ ! -e "$file_without_filter" ] || [ ! -e "$file_with_filter" ]; then
        echo "[ERROR] In $0, one or both of the following files do not exist: "
        echo "$file_without_filter"
        echo "$file_with_filter"
        exit 1
    fi

    result_without_filter=$(convert_to_seconds "$(grep "real" "$file_without_filter" | awk '{print $2}')")
    result_with_filter=$(convert_to_seconds "$(grep "real" "$file_with_filter" | awk '{print $2}')")

    printf "%-20s %-10s %-10s\n" "$EZTRACEPYTHON_TESTING" "${result_without_filter}s" "${result_with_filter}s"
    echo "$EZTRACEPYTHON_TESTING $result_without_filter $result_with_filter" >> "$OUTPUT_FILE"
done

# COMPUTE THE ADDITIONAL COST PER EVENT
calculate_overhead() {
    local FILTERING_STATUS=$1

    local file_vanilla="${TIMES_TRACE_DIR}/PYTHON_${FILTERING_STATUS}_${SCRIPT_NAME}.txt"
    local file_script="${TIMES_TRACE_DIR}/FULL_${FILTERING_STATUS}_${SCRIPT_NAME}.txt"

    local result_vanilla=$(convert_to_seconds "$(grep "real" "$file_vanilla" | awk '{print $2}')")
    local result_script=$(convert_to_seconds "$(grep "real" "$file_script" | awk '{print $2}')")
    local diff=$(echo $result_script - $result_vanilla | bc)

    local file_events="${OTF2_TRACE_DIR}/FULL_${SCRIPT_NAME}/eztrace_log.otf2"
    local number_events=$(otf2-print "$file_events" 2>&1 | tail -n +6 | wc -l)
    local overhead_per_event=$(echo "scale=7; $diff / $number_events" | bc)

    printf "%-25s %-30s %-9s\n" "FULL_${FILTERING_STATUS}" "Overhead for ${number_events} events" "${diff}s"
    printf "%-25s %-30s %-9s\n" "FULL_${FILTERING_STATUS}" "Overhead per event" "${overhead_per_event}s"
}

echo -e "\e[1;41m\e[1;33m Overhead \e[0m"
calculate_overhead "WITHOUT_FILTERING"
calculate_overhead "WITH_FILTERING"
echo ""

exit 0