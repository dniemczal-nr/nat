#!/bin/bash
#New to Triage
${TEST_ROOT}/scripts/run_test_bro.sh @AChangeToTriage 30
#Triage to Awaiting alocation
${TEST_ROOT}/scripts/run_test_bro.sh @AChangeToAwaitAllocation 18
#Awainting Alocation to In Progress
${TEST_ROOT}/scripts/run_test_bro.sh @AChangeToInProgress 10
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
