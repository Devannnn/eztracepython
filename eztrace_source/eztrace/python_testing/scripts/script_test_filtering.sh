#!/bin/bash

script_dir=$(realpath "$(dirname "${BASH_SOURCE[0]}")")
cd "$script_dir"

./script_install.sh

cat "./function_filter.txt"
./../../install/bin/eztrace.preload -t python -o ./../logs/FILTERING_a_simple_calls_many "./../python_files/simple_calls_many.py" -pyf "function_filter.txt" 0 1;

echo b > "./function_filter.txt"
cat "./function_filter.txt"
./../../install/bin/eztrace.preload -t python -o ./../logs/FILTERING_b_simple_calls_many "./../python_files/simple_calls_many.py" -pyf "function_filter.txt" 0 1;

echo a > "./function_filter.txt"
cat "./function_filter.txt"
./../../install/bin/eztrace.preload -t python -o ./../logs/FILTERING_sourceonly_simple_calls_many "./../python_files/simple_calls_many.py" -pys 0 1;

./../../install/bin/eztrace.preload -t python -o ./../logs/FILTERING_both_simple_calls_many "./../python_files/simple_calls_many.py" -pyf "function_filter.txt" -pys 0 1;

./../../install/bin/eztrace.preload -t python -o ./../logs/FILTERING_bothv2_simple_calls_many "./../python_files/simple_calls_many.py" -pys -pyf "function_filter.txt" 0 1;