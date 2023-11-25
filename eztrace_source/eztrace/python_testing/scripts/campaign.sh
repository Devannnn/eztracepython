#!/bin/bash
export USE_PYTORCH=0

# Clean install
./script_install.sh > /dev/null
mkdir -p ./../logs/times

start_time=$(date +%s.%N)
echo -e "\n=========== STARTING TEST CAMPAIGN =========== \n"

# Executing the tested script directly
export EZTRACEPYTHON_TESTING="PLAIN"
echo -e "Executing micro benchmark with EZTRACEPYTHON_TESTING = ${EZTRACEPYTHON_TESTING}"
{ time python3 ./../python_files/simple_calls.py 0 1; } >/dev/null 2> "./../logs/times/${EZTRACEPYTHON_TESTING}simple_calls.txt"
{ time python3 ./../python_files/simple_calls_many.py 1 2; } >/dev/null 2> "./../logs/times/${EZTRACEPYTHON_TESTING}simple_calls_many.txt"
if [[ "$USE_PYTORCH" == 1 ]]; then
    { time python3 ./../python_files/pytorch_nn.py; } >/dev/null 2> "./../logs/times/${EZTRACEPYTHON_TESTING}pytorch_nn.txt"
fi
echo -e "Done \n"

# Only calling the tested scripts from the tracing one
export EZTRACEPYTHON_TESTING="CALLING"
echo -e "Executing micro benchmark with EZTRACEPYTHON_TESTING = ${EZTRACEPYTHON_TESTING}"
./micro_benchmark.sh
echo -e "Done \n"

# Adding the tracer without intercepting
export EZTRACEPYTHON_TESTING="INSTRUMENTATION"
echo -e "Executing micro benchmark with EZTRACEPYTHON_TESTING = ${EZTRACEPYTHON_TESTING}"
./micro_benchmark.sh
echo -e "Done \n"

# Adding filters
export EZTRACEPYTHON_TESTING="FILTERING"
echo -e "Executing micro benchmark with EZTRACEPYTHON_TESTING = ${EZTRACEPYTHON_TESTING}"
./micro_benchmark.sh
echo -e "Done \n"

# Intercepting function enter/leave
export EZTRACEPYTHON_TESTING="TRACING"
echo -e "Executing micro benchmark with EZTRACEPYTHON_TESTING = ${EZTRACEPYTHON_TESTING}"
./micro_benchmark.sh
echo -e "Done \n"

# Vanilla program
unset EZTRACEPYTHON_TESTING
echo -e "Executing micro benchmark with EZTRACEPYTHON_TESTING = VANILLA"
./micro_benchmark.sh
echo -e "Done ! \n"

end_time=$(date +%s.%N)
elapsed_time=$(echo "$end_time - $start_time" | bc)
echo -e "Campaign Done in ${elapsed_time} seconds"
echo "You can find you results under /logs/times"

echo -e "\n=========== STOP TEST CAMPAIGN ===========\n"