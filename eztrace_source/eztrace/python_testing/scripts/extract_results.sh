# VARIABLES
types=("PYTHON" "CALLING" "INSTRUMENTATION" "FILTERING" "TRACING" "FULL")
path="../logs/times/"

# ARGUMENTS
if [ $# -ne 2 ]; then
    echo "Usage: $0 input_file output_file"
    exit 1
fi
input_file=$1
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

echo -e "\e[1;42m\e[1;33m Results for ${input_file}.py \e[0m"
echo "${input_file}.py" >> "$output_file"
printf "%-20s %-10s %-10s\n" "SCRIPT" "RESULT" "DIFF" | tee "$output_file"
previous=0
for type in "${types[@]}"; do
    file="${path}${type}${input_file}.txt"
    result=$(convert_to_seconds "$(grep "real" "$file" | awk '{print $2}')")
    diff=$(echo $result - $previous | bc)
    printf "%-20s %-10s %-10s\n" "$type" "${result}s" "$diff"
    echo "$type $result $diff" >> "$output_file"
    previous=$result
done

exit 0