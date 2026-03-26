#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_07_wlmTfRegression_04 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
@ISPT3_branch_HO_07_wlmTfRegression
@ISPT3_branch_HO_07_wlmTfRegression_03
Feature: 07 WLM TF - 03 - WLM TF regression

  Background:
    Given I open NetReveal Environment

  Scenario: Sending an MX message using MQ, and checking the WLM response
    Given I clear the message queue "QLTNNI0.DATAGRAM.GWO.ISOHOUI1"
    When I send the mxMessages for HO with numbers in batches file "./test_numbers_HO_MX"

    
    Scenario: Sending MX messages using MQ and checking WLM responses
      Given I clear the message queue "QLTNNI0.DATAGRAM.GWO.ISOHOUI1"
      When I send the mxMessages for HO with numbers in batches file "./test_numbers_HO_MX_2"