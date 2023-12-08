# VARIABLES
types=("PYTHON" "CALLING" "INSTRUMENTATION" "FILTERING" "FULL" "FULL_FILTERED")
LOG_DIR="../logs"
TIMES_TRACE_DIR="$LOG_DIR/times_trace"
OTF2_TRACE_DIR="$LOG_DIR/otf2_trace"

# ARGUMENTS
if [ $# -ne 2 ]; then
    echo "Usage: $0 script_name output_file"
    exit 1
fi
script_name=$1
output_file=$2
if [ -e "$output_file" ]; then
    rm "$output_file"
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
echo -e "\e[1;42m\e[1;33m Results for ${script_name}.py \e[0m"
echo -e "\e[1;41m\e[1;33m Performance \e[0m"
echo "${script_name}.py" >> "$output_file"
printf "%-20s %-10s %-10s\n" "SCRIPT" "RESULT" "DIFF"
echo -e "SCRIPT RESULT">> "$output_file"
previous=0
for type in "${types[@]}"; do
    file="${TIMES_TRACE_DIR}/${type}_${script_name}.txt"

    if [ ! -e "$file" ]; then
        echo "[ERROR] In $0, the following file does not exist : $file"
        exit 1
    fi

    result=$(convert_to_seconds "$(grep "real" "$file" | awk '{print $2}')")
    diff=$(echo $result - $previous | bc)
    printf "%-20s %-10s %-10s\n" "$type" "${result}s" "$diff"
    echo "$type $result" >> "$output_file"
    previous=$result
done

# COMPUTE THE ADDITIONAL COST PER EVENT
calculate_overhead() {
    local type=$1

    local file_vanilla="${TIMES_TRACE_DIR}/PYTHON_${script_name}.txt"
    local file_script="${TIMES_TRACE_DIR}/${type}_${script_name}.txt"

    local result_vanilla=$(convert_to_seconds "$(grep "real" "$file_vanilla" | awk '{print $2}')")
    local result_script=$(convert_to_seconds "$(grep "real" "$file_script" | awk '{print $2}')")
    local diff=$(echo $result_script - $result_vanilla | bc)

    local file_events="${OTF2_TRACE_DIR}/${type}_${script_name}/eztrace_log.otf2"
    local number_events=$(otf2-print "$file_events" 2>&1 | tail -n +6 | wc -l)
    local overhead_per_event=$(echo "scale=7; $diff / $number_events" | bc)

    printf "%-25s %-30s %-9s\n" "${type}" "Overhead for ${number_events} events" "${diff}s"
    printf "%-25s %-30s %-9s\n" "${type}" "Overhead per event" "${overhead_per_event}s"
}

echo -e "\e[1;41m\e[1;33m Overhead \e[0m"
calculate_overhead "FULL"
calculate_overhead "FULL_FILTERED"
echo ""

exit 0