#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_07_wlmTfRegression_04 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
@ISPT3_branch_FR_IMI_CIB_07_wlmTfRegression_04
Feature: 07 WLM TF - 04

  Background:
    Given I open NetReveal Environment


  Scenario: Sending an MX message using MQ, and checking the WLM response
    Given I clear the message queue "QLTNNF0.DATAGRAM.GWO.ISOBOUI1"
    When I send the mxMessages with numbers in batches file "./test_numbers_FR_MX"
