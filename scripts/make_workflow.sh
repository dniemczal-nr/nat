#!/bin/bash
TEST_ROOT=$(pwd)
#New to Disprove
${TEST_ROOT}/scripts/run_test_bro.sh @TC467162 X
#New to Match
${TEST_ROOT}/scripts/run_test_bro.sh @TC467163 X
#New to Refer
${TEST_ROOT}/scripts/run_test_bro.sh @TC467181 X
#Non-Suspicious from Triage 
#./scripts/run_test_bro.sh @ANotInvestigated 2
#Non-Suspicious from In Progress
${TEST_ROOT}/scripts/run_test_bro.sh @AToNonSuspicious 2
#Suspicious from In Progress
${TEST_ROOT}/scripts/run_test_bro.sh @AChangeToSuspicious 2
#Link to new case
${TEST_ROOT}/scripts/scripts/run_test_bro.sh @ALinkToNewCaseGroup 2
#New case
${TEST_ROOT}/scripts/run_test_bro.sh @CNewCaseCreate 7
#Link to new case group
${TEST_ROOT}/scripts/run_test_bro.sh @CLinkCaseToNewCaseGroup 2
