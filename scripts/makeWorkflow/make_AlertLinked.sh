#!/bin/bash
TEST_ROOT=$(pwd)/scripts
ITERATE=$1
#New to Match
${TEST_ROOT}/run_test_bro.sh @NewToSuspected $ITERATE
${TEST_ROOT}/run_test_bro.sh @SuspectedToLinked $ITERATE
