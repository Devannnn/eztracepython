#!/bin/bash
export USE_PYTORCH=0

# VARIABLES
LOG_DIR="../logs"
TIMES_TRACE_DIR="$LOG_DIR/times_trace"
RECAP_TRACE_DIR="$LOG_DIR/recap_trace"
datetime=$(date +"%Y-%m-%d_%H:%M:%S")

# CLEAN INSTALL
./script_install.sh > /dev/null
mkdir -p $TIMES_TRACE_DIR
mkdir -p $RECAP_TRACE_DIR

# START THE CAMPAIGN
start_time=$(date +%s.%N)
echo -e "\e[1;44m  \e[1;33m =============================================================== \e[0m "
echo -e "\e[1;44m  \e[1;33m ===                 STARTING TEST CAMPAIGN                  === \e[0m "
echo -e "\e[1;44m  \e[1;33m =============================================================== \e[0m "

# FUNCTION TO LAUNCH A TEST
execute_benchmark() {
    local MODE=$1
    export EZTRACEPYTHON_TESTING=$MODE
    echo -e "Executing micro benchmark with EZTRACEPYTHON_TESTING = ${EZTRACEPYTHON_TESTING}"
    if ! ./micro_benchmark.sh; then
        exit 1
    fi
    echo -e "\e[1;42m\e[1;33m Done \e[0m"
}

# EXECUTE TESTS
types=("PYTHON" "CALLING" "INSTRUMENTATION" "FILTERING" "FULL" "FULL_FILTERED")
for type in "${types[@]}"; do
    execute_benchmark "$type"
done

# END THE TESTS
unset EZTRACEPYTHON_TESTING
end_time=$(date +%s.%N)
elapsed_time=$(echo "$end_time - $start_time" | bc)
echo -e "\nCampaign done in ${elapsed_time} seconds"
echo -e "You can find you results under ${LOG_DIR} \n"

# FUNCTION TO DISPLAY RESULT FOR ONE SCRIPT
display_result() {
    script_name=$1
    output_file="${RECAP_TRACE_DIR}/${script_name}_${datetime}.txt"
    ./extract_results.sh $script_name $output_file
    python3 display_results.py $output_file
}

# DISPLAY RESULTS
display_result "simple_calls"
display_result "simple_calls_many"

# END THE CAMPAIGN
echo -e "\e[1;44m  \e[1;33m =============================================================== \e[0m "
echo -e "\e[1;44m  \e[1;33m ===                     STOP TEST CAMPAIGN                  === \e[0m "
echo -e "\e[1;44m  \e[1;33m =============================================================== \e[0m "