# VARIABLES
EZTRACEPYTHON_TESTING="FILTERING_PYTHON_TIMERS"
LOG_DIR="../../logs"
TIMES_TRACE_DIR="$LOG_DIR/times_trace"

# ARGUMENTS
if [ $# -ne 2 ]; then
    echo "Usage: $0 SCRIPT_NAME OUTPUT_FILE"
    exit 1
fi
SCRIPT_NAME=$1
OUTPUT_FILE=$2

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

# EXTRACT RESULTS
FILE="${TIMES_TRACE_DIR}/${EZTRACEPYTHON_TESTING}_${SCRIPT_NAME}.txt"
execution_time=$(convert_to_seconds "$(grep "real" "$FILE" | awk '{print $2}')")

FILE="${TIMES_TRACE_DIR}/C_REPARTITION_${SCRIPT_NAME}.txt"
eztrace_python_enter=$(grep "eztrace_python_enter" "$FILE" | awk '{print $2}')
eztrace_python_leave=$(grep "eztrace_python_leave" "$FILE" | awk '{print $2}')
search_function_overhead=$(grep "search_function" "$FILE" | awk '{print $2}')
eztrace_overhead=$(echo "$eztrace_python_enter + $eztrace_python_leave" | bc)

FILE="${TIMES_TRACE_DIR}/C_CALL_${SCRIPT_NAME}.txt"
conversion_overhead=$(grep "convert_timer" "$FILE" | awk '{print $2}')
c_part_overhead=$(grep "call_to_c_timer" "$FILE" | awk '{print $2}')
clib_overhead=$(echo "$c_part_overhead - ($eztrace_overhead + $search_function_overhead)" | bc)

python_time=$(echo "$execution_time - $c_part_overhead" | bc)
echo -e "PART OVERHEAD"> "$OUTPUT_FILE"
echo -e "python_overhead" $python_time>> "$OUTPUT_FILE"
echo -e "clib_overhead" $clib_overhead>> "$OUTPUT_FILE"
echo -e "eztrace_overhead" $eztrace_overhead>> "$OUTPUT_FILE"
echo -e "search_function_overhead" $search_function_overhead>> "$OUTPUT_FILE"

exit 0