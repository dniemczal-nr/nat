#!/bin/bash
TEST_ROOT=$(pwd)/scripts/makeworkflow
#New to Disprove
${TEST_ROOT}/make_AlertDisprove.sh 3
#New to Match
${TEST_ROOT}/make_AlertSuspected.sh 3
#New to Refer
${TEST_ROOT}/make_AlertReferred.sh 3
#New to Reopen
${TEST_ROOT}/make_AlertReopen.sh 3
#New to Linked
${TEST_ROOT}/make_AlertLinked.sh 3
#New to Awaiting Information
${TEST_ROOT}/make_AlertAwaitingInformation.sh 3

