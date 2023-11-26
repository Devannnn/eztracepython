types=("PYTHON" "CALLING" "INSTRUMENTATION" "FILTERING" "TRACING" "FULL")
path="../logs/times/"
output_file=$1

if [ -e "$output_file" ]; then
    rm "$output_file"
fi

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

echo -e "\e[1;42m\e[1;33m Results for simple_calls.py \e[0m"
echo "simple_calls.py" >> "$output_file"
echo "SCRIPT RESULT" >> "$output_file"
for type in "${types[@]}"; do
    file="${path}${type}simple_calls.txt"
    result=$(convert_to_seconds "$(grep "real" "$file" | awk '{print $2}')")
    printf "%-20s %-10s\n" "$type" "${result}s" 
    echo "$type $result" >> "$output_file"
done

# echo -e "\e[1;42m\e[1;33m Results for simple_calls_many.py \e[0m"
# echo -e "\nsimple_calls_many.py" >> "$output_file"
# echo "SCRIPT RESULT" >> "$output_file"
# for type in "${types[@]}"; do
#     file="${path}${type}simple_calls_many.txt"
#     result=$(convert_to_seconds "$(grep "real" "$file" | awk '{print $2}')")
#     printf "%-20s %-10s\n" "$type" "${result}s"
#     echo "$type $result" >> "$output_file"
# done