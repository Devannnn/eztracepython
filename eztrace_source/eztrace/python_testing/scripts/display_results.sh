
types=("PLAIN" "CALLING" "INSTRUMENTATION" "FILTERING" "TRACING" "VANILLA")
path="../logs/times/"

echo -e "\e[1;42m\e[1;33m Results for simple_calls.py \e[0m"
for type in "${types[@]}"; do
    file="${path}${type}simple_calls.txt"
    result=$(grep "real" "$file"| awk '{print $2}')
    printf "%-20s %-10s\n" "$type" "$result"
done

echo -e "\e[1;42m\e[1;33m Results for simple_calls_many.py \e[0m"
for type in "${types[@]}"; do
    file="${path}${type}simple_calls_many.txt"
    result=$(grep "real" "$file"| awk '{print $2}')
    printf "%-20s %-10s\n" "$type" "$result"
done