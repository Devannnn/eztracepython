#!/bin/bash
export USE_PYTORCH=0

# Clean install
./script_install.sh > /dev/null
mkdir -p ./../logs/times

start_time=$(date +%s.%N)
echo -e "\e[1;44m  \e[1;33m =============================================================== \e[0m "
echo -e "\e[1;44m  \e[1;33m ===                 STARTING TEST CAMPAIGN                  === \e[0m "
echo -e "\e[1;44m  \e[1;33m =============================================================== \e[0m "

# Executing the tested script directly
export EZTRACEPYTHON_TESTING="PYTHON"
echo -e "Executing micro benchmark with EZTRACEPYTHON_TESTING = ${EZTRACEPYTHON_TESTING}"
{ time python3 ./../python_files/simple_calls.py 0 1; } >/dev/null 2> "./../logs/times/${EZTRACEPYTHON_TESTING}simple_calls.txt"
{ time python3 ./../python_files/simple_calls_many.py 1 2; } >/dev/null 2> "./../logs/times/${EZTRACEPYTHON_TESTING}simple_calls_many.txt"
if [[ "$USE_PYTORCH" == 1 ]]; then
    { time python3 ./../python_files/pytorch_nn.py; } >/dev/null 2> "./../logs/times/${EZTRACEPYTHON_TESTING}pytorch_nn.txt"
fi
echo -e "\e[1;42m\e[1;33m Done \e[0m"

# Only calling the tested scripts from the tracing one
export EZTRACEPYTHON_TESTING="CALLING"
echo -e "Executing micro benchmark with EZTRACEPYTHON_TESTING = ${EZTRACEPYTHON_TESTING}"
./micro_benchmark.sh
echo -e "\e[1;42m\e[1;33m Done \e[0m"

# Adding the tracer without intercepting
export EZTRACEPYTHON_TESTING="INSTRUMENTATION"
echo -e "Executing micro benchmark with EZTRACEPYTHON_TESTING = ${EZTRACEPYTHON_TESTING}"
./micro_benchmark.sh
echo -e "\e[1;42m\e[1;33m Done \e[0m"

# Adding filters
export EZTRACEPYTHON_TESTING="FILTERING"
echo -e "Executing micro benchmark with EZTRACEPYTHON_TESTING = ${EZTRACEPYTHON_TESTING}"
./micro_benchmark.sh
echo -e "\e[1;42m\e[1;33m Done \e[0m"

# Intercepting function enter/leave
export EZTRACEPYTHON_TESTING="TRACING"
echo -e "Executing micro benchmark with EZTRACEPYTHON_TESTING = ${EZTRACEPYTHON_TESTING}"
./micro_benchmark.sh
echo -e "\e[1;42m\e[1;33m Done \e[0m"

# Full program with EzTrace
unset EZTRACEPYTHON_TESTING
echo -e "Executing micro benchmark with EZTRACEPYTHON_TESTING = FULL"
./micro_benchmark.sh
echo -e "\e[1;42m\e[1;33m Done \e[0m"

# Full program with filtering by function name
export EZTRACEPYTHON_TESTING="FILTERING_BY_FUNCTIONS"
echo -e "Executing micro benchmark with EZTRACEPYTHON_TESTING = FILTERING_BY_FUNCTIONS"
./micro_benchmark.sh
echo -e "\e[1;42m\e[1;33m Done \e[0m"

# Unset after done
unset EZTRACEPYTHON_TESTING

end_time=$(date +%s.%N)
elapsed_time=$(echo "$end_time - $start_time" | bc)
echo -e "\nCampaign done in ${elapsed_time} seconds"
echo -e "You can find you results under /logs/times \n"

datetime=$(date +"%Y-%m-%d_%H:%M:%S")

# DISPLAYING RESULTS FOR simple_calls.py
input_file="simple_calls"
output_file="../logs/times/$results_${input_file}_${datetime}.txt"
./extract_results.sh $input_file $output_file
python3 display_results.py $output_file

# DISPLAYING RESULTS FOR simple_calls_many.py
input_file="simple_calls_many"
output_file="../logs/times/$results_${input_file}_${datetime}.txt"
./extract_results.sh $input_file $output_file
python3 display_results.py $output_file

echo -e "\e[1;44m  \e[1;33m =============================================================== \e[0m "
echo -e "\e[1;44m  \e[1;33m ===                     STOP TEST CAMPAIGN                  === \e[0m "
echo -e "\e[1;44m  \e[1;33m =============================================================== \e[0m "