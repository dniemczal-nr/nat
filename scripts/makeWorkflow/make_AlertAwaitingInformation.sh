#!/bin/bash
TEST_ROOT=$(pwd)/scripts
ITERATE=$1
#New to Refer
${TEST_ROOT}/run_test_bro.sh @NewToReferred $ITERATE
${TEST_ROOT}/run_test_bro.sh @ReferredToAwaitingInformation $ITERATE
