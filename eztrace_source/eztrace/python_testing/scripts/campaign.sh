#!/bin/bash
export USE_PYTORCH=0

# Clean install
./script_install.sh > /dev/null
mkdir -p ./../logs/times_trace
mkdir -p ./../logs/recap_trace

start_time=$(date +%s.%N)
echo -e "\e[1;44m  \e[1;33m =============================================================== \e[0m "
echo -e "\e[1;44m  \e[1;33m ===                 STARTING TEST CAMPAIGN                  === \e[0m "
echo -e "\e[1;44m  \e[1;33m =============================================================== \e[0m "

# Executing the tested script directly
export EZTRACEPYTHON_TESTING="PYTHON"
echo -e "Executing micro benchmark with EZTRACEPYTHON_TESTING = ${EZTRACEPYTHON_TESTING}"
{ time python3 ./../python_files/simple_calls.py 0 1; } >/dev/null 2> "./../logs/times_trace/${EZTRACEPYTHON_TESTING}_simple_calls.txt"
{ time python3 ./../python_files/simple_calls_many.py 1 2; } >/dev/null 2> "./../logs/times_trace/${EZTRACEPYTHON_TESTING}_simple_calls_many.txt"
if [[ "$USE_PYTORCH" == 1 ]]; then
    { time python3 ./../python_files/pytorch_nn.py; } >/dev/null 2> "./../logs/times_trace/${EZTRACEPYTHON_TESTING}_pytorch_nn.txt"
fi
echo -e "\e[1;42m\e[1;33m Done \e[0m"


execute_benchmark() {
    local MODE=$1
    export EZTRACEPYTHON_TESTING=$MODE
    echo -e "Executing micro benchmark with EZTRACEPYTHON_TESTING = ${EZTRACEPYTHON_TESTING}"
    ./micro_benchmark.sh
    echo -e "\e[1;42m\e[1;33m Done \e[0m"
}


# Only calling the tested scripts from the tracing one
execute_benchmark "CALLING"

# Adding the tracer without intercepting
execute_benchmark "INSTRUMENTATION"

# Adding filters
execute_benchmark "FILTERING"

# Intercepting function enter/leave
execute_benchmark "TRACING"

# Full program with EzTrace
unset EZTRACEPYTHON_TESTING
echo -e "Executing micro benchmark with EZTRACEPYTHON_TESTING = FULL"
./micro_benchmark.sh
echo -e "\e[1;42m\e[1;33m Done \e[0m"

# Unset after done
unset EZTRACEPYTHON_TESTING

end_time=$(date +%s.%N)
elapsed_time=$(echo "$end_time - $start_time" | bc)
echo -e "\nCampaign done in ${elapsed_time} seconds"
echo -e "You can find you results under /logs/times_trace \n"

datetime=$(date +"%Y-%m-%d_%H:%M:%S")

# DISPLAYING RESULTS FOR simple_calls.py
script_name="simple_calls"
output_file="../logs/recap_trace/${script_name}_${datetime}.txt"
./extract_results.sh $script_name $output_file
python3 display_results.py $output_file

# DISPLAYING RESULTS FOR simple_calls_many.py
script_name="simple_calls_many"
output_file="../logs/recap_trace/${script_name}_${datetime}.txt"
./extract_results.sh $script_name $output_file
python3 display_results.py $output_file

echo -e "\e[1;44m  \e[1;33m =============================================================== \e[0m "
echo -e "\e[1;44m  \e[1;33m ===                     STOP TEST CAMPAIGN                  === \e[0m "
echo -e "\e[1;44m  \e[1;33m =============================================================== \e[0m "