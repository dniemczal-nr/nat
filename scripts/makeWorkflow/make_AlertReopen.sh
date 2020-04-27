#!/bin/bash
TEST_ROOT=$(pwd)/scripts
ITERATE=$1
#Disprove to Reopen
${TEST_ROOT}/run_test_bro.sh @NewToDisprove $ITERATE
${TEST_ROOT}/run_test_bro.sh @DisproveToReopen $ITERATE
