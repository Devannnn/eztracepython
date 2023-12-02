# VARIABLES
types=("PYTHON" "CALLING" "INSTRUMENTATION" "FILTERING" "FULL" "FULL_FILTERED")
path="../logs/times_trace/"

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
echo "${script_name}.py" >> "$output_file"
printf "%-20s %-10s %-10s\n" "SCRIPT" "RESULT" "DIFF"
echo -e "SCRIPT RESULT">> "$output_file"
previous=0
for type in "${types[@]}"; do
    file="${path}${type}_${script_name}.txt"
    result=$(convert_to_seconds "$(grep "real" "$file" | awk '{print $2}')")
    diff=$(echo $result - $previous | bc)
    printf "%-20s %-10s %-10s\n" "$type" "${result}s" "$diff"
    echo "$type $result" >> "$output_file"
    previous=$result
done

# COMPUTE THE ADDITIONAL COST PER EVENT
file_vanilla="${path}PYTHON_${script_name}.txt"
file_eztrace="${path}FULL_${script_name}.txt"
file_eztrace_filtered="${path}FULL_FILTERED_${script_name}.txt"

result_vanilla=$(convert_to_seconds "$(grep "real" "$file_vanilla" | awk '{print $2}')")
result_eztrace=$(convert_to_seconds "$(grep "real" "$file_eztrace" | awk '{print $2}')")
result_eztrace_filtered=$(convert_to_seconds "$(grep "real" "$file_eztrace_filtered" | awk '{print $2}')")

diff_eztrace=$(echo $result_eztrace - $result_vanilla | bc)
diff_eztrace_filtered=$(echo $result_eztrace_filtered - $result_vanilla | bc)

file_events="../logs/oft2_trace/FULL_FILTERED_${script_name}/eztrace_log.otf2"
file_events_filtered="../logs/oft2_trace/FULL_${script_name}/eztrace_log.otf2"

number_events=$(otf2-print "$file_events" 2>&1 | tail -n +6 | wc -l)
number_events_filtered=$(otf2-print "$file_events_filtered" 2>&1 | tail -n +6 | wc -l)

echo -e "\n[FULL] Surcoût pour ${number_events} évènements : ${diff_eztrace}s"
overload_per_event=$(echo "scale=5; $diff_eztrace / $number_events" | bc)
echo -e "[FULL] Surcoût par évènement         : ${overload_per_event}s"

echo -e "[FULL_FILTERED] Surcoût pour ${number_events} évènements : ${diff_eztrace_filtered}s"
overload_per_event_filtered=$(echo "scale=5; $diff_eztrace_filtered / $number_events" | bc)
echo -e "[FULL_FILTERED] Surcoût par évènement         : ${overload_per_event_filtered}s"

exit 0