#mvn clean verify -Dcucumber.filter.tags=@mxmessage_sanity2 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Background
@mxmessage_sanity
@001_send_test_messages
@002_send_test_messages
@snb_apps_93_001

Feature: 00 Sanity - 10 - Verification of MX message processing in real-time

  Background:
    Given I open NetReveal Environment

  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_MONEYGRAM_AML_TESTDATA.xml
    When I clear the message queue "QPMG.OUT.1"
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_MONEYGRAM_AML_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "QPMG.IN"
    And I wait here for: "2" seconds
    And I save all WLM TF responses on queue "QPMG.OUT.1"
    And I save all responses to file "testFiles/MxMessages/sanity/messages/MULTIPLE_MONEYGRAM_AML_TESTDATA.xml.out"
    And I read the checks from the response file and confirm HIT for unique messages Id in file "testFiles/MxMessages/sanity/messages/MULTIPLE_MONEYGRAM_AML_TESTDATA.xml.out"

  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_MONEYGRAM_COMPLIANCE_TESTDATA.xml
    When I clear the message queue "QPMG.OUT.1"
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_MONEYGRAM_COMPLIANCE_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "QPMG.IN"
    And I wait here for: "2" seconds
    And I save all WLM TF responses on queue "QPMG.OUT.1"
    And I save all responses to file "testFiles/MxMessages/sanity/messages/MULTIPLE_MONEYGRAM_COMPLIANCE_TESTDATA.xml.out"
    And I read the checks from the response file and confirm HIT for unique messages Id in file "testFiles/MxMessages/sanity/messages/MULTIPLE_MONEYGRAM_COMPLIANCE_TESTDATA.xml.out"

  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_MONEYGRAM_IN_SNB_2ALERTS_TESTDATA.xml
    When I clear the message queue "QPMG.OUT.1"
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_MONEYGRAM_IN_SNB_2ALERTS_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "QPMG.IN"
    And I wait here for: "2" seconds
    And I save all WLM TF responses on queue "QPMG.OUT.1"
    And I save all responses to file "testFiles/MxMessages/sanity/messages/MULTIPLE_MONEYGRAM_IN_SNB_2ALERTS_TESTDATA.xml.out"
    And I read the checks from the response file and confirm HIT for unique messages Id in file "testFiles/MxMessages/sanity/messages/MULTIPLE_MONEYGRAM_IN_SNB_2ALERTS_TESTDATA.xml.out"

  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_MONEYGRAM_PAYOPS_TESTDATA.xml
    When I clear the message queue "QPMG.OUT.1"
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_MONEYGRAM_PAYOPS_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "QPMG.IN"
    And I wait here for: "2" seconds
    And I save all WLM TF responses on queue "QPMG.OUT.1"
    And I save all responses to file "testFiles/MxMessages/sanity/messages/MULTIPLE_MONEYGRAM_PAYOPS_TESTDATA.xml.out"
    And I read the checks from the response file and confirm HIT for unique messages Id in file "testFiles/MxMessages/sanity/messages/MULTIPLE_MONEYGRAM_PAYOPS_TESTDATA.xml.out"

  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_MONEYGRAM_SSU_TESTDATA.xml
    When I clear the message queue "QPMG.OUT.1"
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_MONEYGRAM_SSU_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "QPMG.IN"
    And I wait here for: "2" seconds
    And I save all WLM TF responses on queue "QPMG.OUT.1"
    And I save all responses to file "testFiles/MxMessages/sanity/messages/MULTIPLE_MONEYGRAM_SSU_TESTDATA.xml.out"
    And I read the checks from the response file and confirm HIT for unique messages Id in file "testFiles/MxMessages/sanity/messages/MULTIPLE_MONEYGRAM_SSU_TESTDATA.xml.out"

  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_QUICKPAY_2ALERTS_QUICKPAY-IN-SNB_TESTDATA.xml
    When I clear the message queue "QPMG.OUT.1"
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_QUICKPAY_2ALERTS_QUICKPAY-IN-SNB_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "QPMG.IN"
    And I wait here for: "2" seconds
    And I save all WLM TF responses on queue "QPMG.OUT.1"
    And I save all responses to file "testFiles/MxMessages/sanity/messages/MULTIPLE_QUICKPAY_2ALERTS_QUICKPAY-IN-SNB_TESTDATA.xml.out"
    And I read the checks from the response file and confirm HIT for unique messages Id in file "testFiles/MxMessages/sanity/messages/MULTIPLE_QUICKPAY_2ALERTS_QUICKPAY-IN-SNB_TESTDATA.xml.out"

  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_QUICKPAY_AML_TESTDATA.xml
    When I clear the message queue "QPMG.OUT.1"
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_QUICKPAY_AML_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "QPMG.IN"
    And I wait here for: "2" seconds
    And I save all WLM TF responses on queue "QPMG.OUT.1"
    And I save all responses to file "testFiles/MxMessages/sanity/messages/MULTIPLE_QUICKPAY_AML_TESTDATA.xml.out"
    And I read the checks from the response file and confirm HIT for unique messages Id in file "testFiles/MxMessages/sanity/messages/MULTIPLE_QUICKPAY_AML_TESTDATA.xml.out"

  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_QUICKPAY_COMPLIANCE_TESTDATA.xml
    When I clear the message queue "QPMG.OUT.1"
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_QUICKPAY_COMPLIANCE_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "QPMG.IN"
    And I wait here for: "2" seconds
    And I save all WLM TF responses on queue "QPMG.OUT.1"
    And I save all responses to file "testFiles/MxMessages/sanity/messages/MULTIPLE_QUICKPAY_COMPLIANCE_TESTDATA.xml.out"
    And I read the checks from the response file and confirm HIT for unique messages Id in file "testFiles/MxMessages/sanity/messages/MULTIPLE_QUICKPAY_COMPLIANCE_TESTDATA.xml.out"

  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_QUICKPAY_IN_SNB_2ALERTS_TESTDATA.xml
    When I clear the message queue "QPMG.OUT.1"
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_QUICKPAY_IN_SNB_2ALERTS_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "QPMG.IN"
    And I wait here for: "2" seconds
    And I save all WLM TF responses on queue "QPMG.OUT.1"
    And I save all responses to file "testFiles/MxMessages/sanity/messages/MULTIPLE_QUICKPAY_IN_SNB_2ALERTS_TESTDATA.xml.out"
    And I read the checks from the response file and confirm HIT for unique messages Id in file "testFiles/MxMessages/sanity/messages/MULTIPLE_QUICKPAY_IN_SNB_2ALERTS_TESTDATA.xml.out"

  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_QUICKPAY_PAYOPS_TESTDATA.xml
    When I clear the message queue "QPMG.OUT.1"
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_QUICKPAY_PAYOPS_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "QPMG.IN"
    And I wait here for: "2" seconds
    And I save all WLM TF responses on queue "QPMG.OUT.1"
    And I save all responses to file "testFiles/MxMessages/sanity/messages/MULTIPLE_QUICKPAY_PAYOPS_TESTDATA.xml.out"
    And I read the checks from the response file and confirm HIT for unique messages Id in file "testFiles/MxMessages/sanity/messages/MULTIPLE_QUICKPAY_PAYOPS_TESTDATA.xml.out"

  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_QUICKPAY_RMT_IN_SNB_2ALERTS_TESTDATA.xml
    When I clear the message queue "QPMG.OUT.1"
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_QUICKPAY_RMT_IN_SNB_2ALERTS_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "QPMG.IN"
    And I wait here for: "2" seconds
    And I save all WLM TF responses on queue "QPMG.OUT.1"
    And I save all responses to file "testFiles/MxMessages/sanity/messages/MULTIPLE_QUICKPAY_RMT_IN_SNB_2ALERTS_TESTDATA.xml.out"
    And I read the checks from the response file and confirm HIT for unique messages Id in file "testFiles/MxMessages/sanity/messages/MULTIPLE_QUICKPAY_RMT_IN_SNB_2ALERTS_TESTDATA.xml.out"

  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_QUICKPAY_SSU_TESTDATA.xml
    When I clear the message queue "QPMG.OUT.1"
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_QUICKPAY_SSU_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "QPMG.IN"
    And I wait here for: "2" seconds
    And I save all WLM TF responses on queue "QPMG.OUT.1"
    And I save all responses to file "testFiles/MxMessages/sanity/messages/MULTIPLE_QUICKPAY_SSU_TESTDATA.xml.out"
    And I read the checks from the response file and confirm HIT for unique messages Id in file "testFiles/MxMessages/sanity/messages/MULTIPLE_QUICKPAY_SSU_TESTDATA.xml.out"

  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_SARIE_MT_2Alerts_TESTDATA.xml
    When I clear the message queue "BESS.OUT.1"
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SARIE_MT_2Alerts_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "BESS.IN"
    And I wait here for: "2" seconds
    And I save all WLM TF responses on queue "BESS.OUT.1"
    And I save all responses to file "testFiles/MxMessages/sanity/messages/MULTIPLE_SARIE_MT_2Alerts_TESTDATA.xml.out"
    And I read the checks from the response file and confirm HIT for unique messages Id in file "testFiles/MxMessages/sanity/messages/MULTIPLE_SARIE_MT_2Alerts_TESTDATA.xml.out"

  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_SARIE_MT_AML_TESTDATA.xml
    When I clear the message queue "BESS.OUT.1"
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SARIE_MT_AML_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "BESS.IN"
    And I wait here for: "2" seconds
    And I save all WLM TF responses on queue "BESS.OUT.1"
    And I save all responses to file "testFiles/MxMessages/sanity/messages/MULTIPLE_SARIE_MT_AML_TESTDATA.xml.out"
    And I read the checks from the response file and confirm HIT for unique messages Id in file "testFiles/MxMessages/sanity/messages/MULTIPLE_SARIE_MT_AML_TESTDATA.xml.out"

  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_SARIE_MT_COMPLIANCE_TESTDATA.xml
    When I clear the message queue "BESS.OUT.1"
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SARIE_MT_COMPLIANCE_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "BESS.IN"
    And I wait here for: "2" seconds
    And I save all WLM TF responses on queue "BESS.OUT.1"
    And I save all responses to file "testFiles/MxMessages/sanity/messages/MULTIPLE_SARIE_MT_COMPLIANCE_TESTDATA.xml.out"
    And I read the checks from the response file and confirm HIT for unique messages Id in file "testFiles/MxMessages/sanity/messages/MULTIPLE_SARIE_MT_COMPLIANCE_TESTDATA.xml.out"

  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_SARIE_MT_PAYOPS_TESTDATA.xml
    When I clear the message queue "BESS.OUT.1"
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SARIE_MT_PAYOPS_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "BESS.IN"
    And I wait here for: "2" seconds
    And I save all WLM TF responses on queue "BESS.OUT.1"
    And I save all responses to file "testFiles/MxMessages/sanity/messages/MULTIPLE_SARIE_MT_PAYOPS_TESTDATA.xml.out"
    And I read the checks from the response file and confirm HIT for unique messages Id in file "testFiles/MxMessages/sanity/messages/MULTIPLE_SARIE_MT_PAYOPS_TESTDATA.xml.out"

  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_SARIE_MT_SSU_TESTDATA.xml
    When I clear the message queue "BESS.OUT.1"
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SARIE_MT_SSU_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "BESS.IN"
    And I wait here for: "2" seconds
    And I save all WLM TF responses on queue "BESS.OUT.1"
    And I save all responses to file "testFiles/MxMessages/sanity/messages/MULTIPLE_SARIE_MT_SSU_TESTDATA.xml.out"
    And I read the checks from the response file and confirm HIT for unique messages Id in file "testFiles/MxMessages/sanity/messages/MULTIPLE_SARIE_MT_SSU_TESTDATA.xml.out"

  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_SARIE_MX_2Alerts_TESTDATA.xml
    When I clear the message queue "SNB.FROM.NETREVEAL.1"
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SARIE_MX_2Alerts_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I wait here for: "2" seconds
    And I save all WLM TF responses on queue "SNB.FROM.NETREVEAL.1"
    And I save all responses to file "testFiles/MxMessages/sanity/messages/MULTIPLE_SARIE_MX_2Alerts_TESTDATA.xml.out"
    And I read the checks from the response file and confirm HIT for unique messages Id in file "testFiles/MxMessages/sanity/messages/MULTIPLE_SARIE_MX_2Alerts_TESTDATA.xml.out"

  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_SARIE_MX_AML_TESTDATA.xml
    When I clear the message queue "SNB.FROM.NETREVEAL.1"
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SARIE_MX_AML_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I wait here for: "2" seconds
    And I save all WLM TF responses on queue "SNB.FROM.NETREVEAL.1"
    And I save all responses to file "testFiles/MxMessages/sanity/messages/MULTIPLE_SARIE_MX_AML_TESTDATA.xml.out"
    And I read the checks from the response file and confirm HIT for unique messages Id in file "testFiles/MxMessages/sanity/messages/MULTIPLE_SARIE_MX_AML_TESTDATA.xml.out"

  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_SARIE_MX_COMPLIANCE_TESTDATA.xml
    When I clear the message queue "SNB.FROM.NETREVEAL.1"
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SARIE_MX_COMPLIANCE_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I wait here for: "2" seconds
    And I save all WLM TF responses on queue "SNB.FROM.NETREVEAL.1"
    And I save all responses to file "testFiles/MxMessages/sanity/messages/MULTIPLE_SARIE_MX_COMPLIANCE_TESTDATA.xml.out"
    And I read the checks from the response file and confirm HIT for unique messages Id in file "testFiles/MxMessages/sanity/messages/MULTIPLE_SARIE_MX_COMPLIANCE_TESTDATA.xml.out"

  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_SARIE_MX_PAYOPS_TESTDATA.xml
    When I clear the message queue "SNB.FROM.NETREVEAL.1"
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SARIE_MX_PAYOPS_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I wait here for: "2" seconds
    And I save all WLM TF responses on queue "SNB.FROM.NETREVEAL.1"
    And I save all responses to file "testFiles/MxMessages/sanity/messages/MULTIPLE_SARIE_MX_PAYOPS_TESTDATA.xml.out"
    And I read the checks from the response file and confirm HIT for unique messages Id in file "testFiles/MxMessages/sanity/messages/MULTIPLE_SARIE_MX_PAYOPS_TESTDATA.xml.out"

  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_SARIE_MX_SSU_TESTDATA.xml
    When I clear the message queue "SNB.FROM.NETREVEAL.1"
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SARIE_MX_SSU_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I wait here for: "2" seconds
    And I save all WLM TF responses on queue "SNB.FROM.NETREVEAL.1"
    And I save all responses to file "testFiles/MxMessages/sanity/messages/MULTIPLE_SARIE_MX_SSU_TESTDATA.xml.out"
    And I read the checks from the response file and confirm HIT for unique messages Id in file "testFiles/MxMessages/sanity/messages/MULTIPLE_SARIE_MX_SSU_TESTDATA.xml.out"

  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_SWIFT_IN_2ALERTS_TESTDATA.xml
    When I clear the message queue "BESS.OUT.1"
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SWIFT_IN_2ALERTS_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "BESS.IN"
    And I wait here for: "2" seconds
    And I save all WLM TF responses on queue "BESS.OUT.1"
    And I save all responses to file "testFiles/MxMessages/sanity/messages/MULTIPLE_SWIFT_IN_2ALERTS_TESTDATA.xml.out"
    And I read the checks from the response file and confirm HIT for unique messages Id in file "testFiles/MxMessages/sanity/messages/MULTIPLE_SWIFT_IN_2ALERTS_TESTDATA.xml.out"

  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_SWIFT_MT_AML_TESTDATA.xml
    When I clear the message queue "BESS.OUT.1"
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SWIFT_MT_AML_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "BESS.IN"
    And I wait here for: "2" seconds
    And I save all WLM TF responses on queue "BESS.OUT.1"
    And I save all responses to file "testFiles/MxMessages/sanity/messages/MULTIPLE_SWIFT_MT_AML_TESTDATA.xml.out"
    And I read the checks from the response file and confirm HIT for unique messages Id in file "testFiles/MxMessages/sanity/messages/MULTIPLE_SWIFT_MT_AML_TESTDATA.xml.out"

  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_SWIFT_MT_COMPLIANCE_TESTDATA.xml
    When I clear the message queue "BESS.OUT.1"
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SWIFT_MT_COMPLIANCE_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "BESS.IN"
    And I wait here for: "2" seconds
    And I save all WLM TF responses on queue "BESS.OUT.1"
    And I save all responses to file "testFiles/MxMessages/sanity/messages/MULTIPLE_SWIFT_MT_COMPLIANCE_TESTDATA.xml.out"
    And I read the checks from the response file and confirm HIT for unique messages Id in file "testFiles/MxMessages/sanity/messages/MULTIPLE_SWIFT_MT_COMPLIANCE_TESTDATA.xml.out"

  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_SWIFT_MT_PAYOPS_TESTDATA.xml
    When I clear the message queue "BESS.OUT.1"
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SWIFT_MT_PAYOPS_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "BESS.IN"
    And I wait here for: "2" seconds
    And I save all WLM TF responses on queue "BESS.OUT.1"
    And I save all responses to file "testFiles/MxMessages/sanity/messages/MULTIPLE_SWIFT_MT_PAYOPS_TESTDATA.xml.out"
    And I read the checks from the response file and confirm HIT for unique messages Id in file "testFiles/MxMessages/sanity/messages/MULTIPLE_SWIFT_MT_PAYOPS_TESTDATA.xml.out"

  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_SWIFT_MT_SSU_TESTDATA.xml
    When I clear the message queue "BESS.OUT.1"
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SWIFT_MT_SSU_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "BESS.IN"
    And I wait here for: "2" seconds
    And I save all WLM TF responses on queue "BESS.OUT.1"
    And I save all responses to file "testFiles/MxMessages/sanity/messages/MULTIPLE_SWIFT_MT_SSU_TESTDATA.xml.out"
    And I read the checks from the response file and confirm HIT for unique messages Id in file "testFiles/MxMessages/sanity/messages/MULTIPLE_SWIFT_MT_SSU_TESTDATA.xml.out"

  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_SWIFT_MX_2Alerts_TESTDATA.xml
    When I clear the message queue "SNB.FROM.NETREVEAL.1"
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SWIFT_MX_2Alerts_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I wait here for: "2" seconds
    And I save all WLM TF responses on queue "SNB.FROM.NETREVEAL.1"
    And I save all responses to file "testFiles/MxMessages/sanity/messages/MULTIPLE_SWIFT_MX_2Alerts_TESTDATA.xml.out"
    And I read the checks from the response file and confirm HIT for unique messages Id in file "testFiles/MxMessages/sanity/messages/MULTIPLE_SWIFT_MX_2Alerts_TESTDATA.xml.out"

  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_SWIFT_MX_AML_TESTDATA.xml
    When I clear the message queue "SNB.FROM.NETREVEAL.1"
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SWIFT_MX_AML_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I wait here for: "2" seconds
    And I save all WLM TF responses on queue "SNB.FROM.NETREVEAL.1"
    And I save all responses to file "testFiles/MxMessages/sanity/messages/MULTIPLE_SWIFT_MX_AML_TESTDATA.xml.out"
    And I read the checks from the response file and confirm HIT for unique messages Id in file "testFiles/MxMessages/sanity/messages/MULTIPLE_SWIFT_MX_AML_TESTDATA.xml.out"

  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_SWIFT_MX_COMPLIANCE_TESTDATA.xml
    When I clear the message queue "SNB.FROM.NETREVEAL.1"
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SWIFT_MX_COMPLIANCE_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I wait here for: "2" seconds
    And I save all WLM TF responses on queue "SNB.FROM.NETREVEAL.1"
    And I save all responses to file "testFiles/MxMessages/sanity/messages/MULTIPLE_SWIFT_MX_COMPLIANCE_TESTDATA.xml.out"
    And I read the checks from the response file and confirm HIT for unique messages Id in file "testFiles/MxMessages/sanity/messages/MULTIPLE_SWIFT_MX_COMPLIANCE_TESTDATA.xml.out"

  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_SWIFT_MX_PAYOPS_TESTDATA.xml
    When I clear the message queue "SNB.FROM.NETREVEAL.1"
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SWIFT_MX_PAYOPS_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I wait here for: "2" seconds
    And I save all WLM TF responses on queue "SNB.FROM.NETREVEAL.1"
    And I save all responses to file "testFiles/MxMessages/sanity/messages/MULTIPLE_SWIFT_MX_PAYOPS_TESTDATA.xml.out"
    And I read the checks from the response file and confirm HIT for unique messages Id in file "testFiles/MxMessages/sanity/messages/MULTIPLE_SWIFT_MX_PAYOPS_TESTDATA.xml.out"

  Scenario: Sending a data message using MQ, and checking the WLM response for MULTIPLE_SWIFT_MX_SSU_TESTDATA.xml
    When I clear the message queue "SNB.FROM.NETREVEAL.1"
    When I prepare an unique WLM TF messages from SVN file "MULTIPLE_SWIFT_MX_SSU_TESTDATA.xml"
    And I send the prepared WLM TF messages for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I wait here for: "2" seconds
    And I save all WLM TF responses on queue "SNB.FROM.NETREVEAL.1"
    And I save all responses to file "testFiles/MxMessages/sanity/messages/MULTIPLE_SWIFT_MX_SSU_TESTDATA.xml.out"
    And I read the checks from the response file and confirm HIT for unique messages Id in file "testFiles/MxMessages/sanity/messages/MULTIPLE_SWIFT_MX_SSU_TESTDATA.xml.out"


#  Scenario: Sending an MT message using SOAP, and checking the WLM response
#    When I send messages via SOAP API from files and return with "HIT"
#      | SWIFT_MT_SSU_TESTDATA_SOAP.xml        |
#      | SWIFT_MX_AML_TESTDATA_SOAP.xml        |
#      | SWIFT_MX_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SWIFT_MX_PAYOPS_TESTDATA_SOAP.xml     |
#      | SWIFT_MX_SSU_TESTDATA_SOAP.xml        |
#      | SARIE_MT_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SWIFT_MT_AML_TESTDATA_SOAP.xml        |
#      | SWIFT_MT_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SWIFT_MT_PAYOPS_TESTDATA_SOAP.xml     |
#      | SARIE_MT_AML_TESTDATA_SOAP.xml        |
#      | SARIE_MT_PAYOPS_TESTDATA_SOAP.xml     |
#      | SARIE_MT_SSU_TESTDATA_SOAP.xml        |
#      | SARIE_MX_AML_TESTDATA_SOAP.xml        |
#      | SARIE_MX_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SARIE_MX_PAYOPS_TESTDATA_SOAP.xml     |
#      | SARIE_MX_SSU_TESTDATA_SOAP.xml        |
#      | SWIFT_MT_SSU_TESTDATA_SOAP.xml        |
#      | SWIFT_MX_AML_TESTDATA_SOAP.xml        |
#      | SWIFT_MX_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SWIFT_MX_PAYOPS_TESTDATA_SOAP.xml     |
#      | SWIFT_MX_SSU_TESTDATA_SOAP.xml        |
#      | SARIE_MT_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SWIFT_MT_AML_TESTDATA_SOAP.xml        |
#      | SWIFT_MT_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SWIFT_MT_PAYOPS_TESTDATA_SOAP.xml     |
#      | SARIE_MT_AML_TESTDATA_SOAP.xml        |
#      | SARIE_MT_PAYOPS_TESTDATA_SOAP.xml     |
#      | SARIE_MT_SSU_TESTDATA_SOAP.xml        |
#      | SARIE_MX_AML_TESTDATA_SOAP.xml        |
#      | SARIE_MX_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SARIE_MX_PAYOPS_TESTDATA_SOAP.xml     |
#      | SARIE_MX_SSU_TESTDATA_SOAP.xml        |
#      | SWIFT_MT_SSU_TESTDATA_SOAP.xml        |
#      | SWIFT_MX_AML_TESTDATA_SOAP.xml        |
#      | SWIFT_MX_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SWIFT_MX_PAYOPS_TESTDATA_SOAP.xml     |
#      | SWIFT_MX_SSU_TESTDATA_SOAP.xml        |
#      | SARIE_MT_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SWIFT_MT_AML_TESTDATA_SOAP.xml        |
#      | SWIFT_MT_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SWIFT_MT_PAYOPS_TESTDATA_SOAP.xml     |
#      | SARIE_MT_AML_TESTDATA_SOAP.xml        |
#      | SARIE_MT_PAYOPS_TESTDATA_SOAP.xml     |
#      | SARIE_MT_SSU_TESTDATA_SOAP.xml        |
#      | SARIE_MX_AML_TESTDATA_SOAP.xml        |
#      | SARIE_MX_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SARIE_MX_PAYOPS_TESTDATA_SOAP.xml     |
#      | SARIE_MX_SSU_TESTDATA_SOAP.xml        |
#      | SWIFT_MT_SSU_TESTDATA_SOAP.xml        |
#      | SWIFT_MX_AML_TESTDATA_SOAP.xml        |
#      | SWIFT_MX_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SWIFT_MX_PAYOPS_TESTDATA_SOAP.xml     |
#      | SWIFT_MX_SSU_TESTDATA_SOAP.xml        |
#      | SARIE_MT_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SWIFT_MT_AML_TESTDATA_SOAP.xml        |
#      | SWIFT_MT_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SWIFT_MT_PAYOPS_TESTDATA_SOAP.xml     |
#      | SARIE_MT_AML_TESTDATA_SOAP.xml        |
#      | SARIE_MT_PAYOPS_TESTDATA_SOAP.xml     |
#      | SARIE_MT_SSU_TESTDATA_SOAP.xml        |
#      | SARIE_MX_AML_TESTDATA_SOAP.xml        |
#      | SARIE_MX_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SARIE_MX_PAYOPS_TESTDATA_SOAP.xml     |
#      | SARIE_MX_SSU_TESTDATA_SOAP.xml        |
#      | SWIFT_MT_SSU_TESTDATA_SOAP.xml        |
#      | SWIFT_MX_AML_TESTDATA_SOAP.xml        |
#      | SWIFT_MX_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SWIFT_MX_PAYOPS_TESTDATA_SOAP.xml     |
#      | SWIFT_MX_SSU_TESTDATA_SOAP.xml        |
#      | SARIE_MT_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SWIFT_MT_AML_TESTDATA_SOAP.xml        |
#      | SWIFT_MT_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SWIFT_MT_PAYOPS_TESTDATA_SOAP.xml     |
#      | SARIE_MT_AML_TESTDATA_SOAP.xml        |
#      | SARIE_MT_PAYOPS_TESTDATA_SOAP.xml     |
#      | SARIE_MT_SSU_TESTDATA_SOAP.xml        |
#      | SARIE_MX_AML_TESTDATA_SOAP.xml        |
#      | SARIE_MX_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SARIE_MX_PAYOPS_TESTDATA_SOAP.xml     |
#      | SARIE_MX_SSU_TESTDATA_SOAP.xml        |
#      | SWIFT_MT_SSU_TESTDATA_SOAP.xml        |
#      | SWIFT_MX_AML_TESTDATA_SOAP.xml        |
#      | SWIFT_MX_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SWIFT_MX_PAYOPS_TESTDATA_SOAP.xml     |
#      | SWIFT_MX_SSU_TESTDATA_SOAP.xml        |
#      | SARIE_MT_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SWIFT_MT_AML_TESTDATA_SOAP.xml        |
#      | SWIFT_MT_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SWIFT_MT_PAYOPS_TESTDATA_SOAP.xml     |
#      | SARIE_MT_AML_TESTDATA_SOAP.xml        |
#      | SARIE_MT_PAYOPS_TESTDATA_SOAP.xml     |
#      | SARIE_MT_SSU_TESTDATA_SOAP.xml        |
#      | SARIE_MX_AML_TESTDATA_SOAP.xml        |
#      | SARIE_MX_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SARIE_MX_PAYOPS_TESTDATA_SOAP.xml     |
#      | SARIE_MX_SSU_TESTDATA_SOAP.xml        |
#      | SWIFT_MT_SSU_TESTDATA_SOAP.xml        |
#      | SWIFT_MX_AML_TESTDATA_SOAP.xml        |
#      | SWIFT_MX_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SWIFT_MX_PAYOPS_TESTDATA_SOAP.xml     |
#      | SWIFT_MX_SSU_TESTDATA_SOAP.xml        |
#      | SARIE_MT_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SWIFT_MT_AML_TESTDATA_SOAP.xml        |
#      | SWIFT_MT_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SWIFT_MT_PAYOPS_TESTDATA_SOAP.xml     |
#      | SARIE_MT_AML_TESTDATA_SOAP.xml        |
#      | SARIE_MT_PAYOPS_TESTDATA_SOAP.xml     |
#      | SARIE_MT_SSU_TESTDATA_SOAP.xml        |
#      | SARIE_MX_AML_TESTDATA_SOAP.xml        |
#      | SARIE_MX_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SARIE_MX_PAYOPS_TESTDATA_SOAP.xml     |
#      | SARIE_MX_SSU_TESTDATA_SOAP.xml        |
#      | SWIFT_MT_SSU_TESTDATA_SOAP.xml        |
#      | SWIFT_MX_AML_TESTDATA_SOAP.xml        |
#      | SWIFT_MX_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SWIFT_MX_PAYOPS_TESTDATA_SOAP.xml     |
#      | SWIFT_MX_SSU_TESTDATA_SOAP.xml        |
#      | SARIE_MT_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SWIFT_MT_AML_TESTDATA_SOAP.xml        |
#      | SWIFT_MT_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SWIFT_MT_PAYOPS_TESTDATA_SOAP.xml     |
#      | SARIE_MT_AML_TESTDATA_SOAP.xml        |
#      | SARIE_MT_PAYOPS_TESTDATA_SOAP.xml     |
#      | SARIE_MT_SSU_TESTDATA_SOAP.xml        |
#      | SARIE_MX_AML_TESTDATA_SOAP.xml        |
#      | SARIE_MX_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SARIE_MX_PAYOPS_TESTDATA_SOAP.xml     |
#      | SARIE_MX_SSU_TESTDATA_SOAP.xml        |
#      | SWIFT_MT_SSU_TESTDATA_SOAP.xml        |
#      | SWIFT_MX_AML_TESTDATA_SOAP.xml        |
#      | SWIFT_MX_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SWIFT_MX_PAYOPS_TESTDATA_SOAP.xml     |
#      | SWIFT_MX_SSU_TESTDATA_SOAP.xml        |
#      | SARIE_MT_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SWIFT_MT_AML_TESTDATA_SOAP.xml        |
#      | SWIFT_MT_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SWIFT_MT_PAYOPS_TESTDATA_SOAP.xml     |
#      | SARIE_MT_AML_TESTDATA_SOAP.xml        |
#      | SARIE_MT_PAYOPS_TESTDATA_SOAP.xml     |
#      | SARIE_MT_SSU_TESTDATA_SOAP.xml        |
#      | SARIE_MX_AML_TESTDATA_SOAP.xml        |
#      | SARIE_MX_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SARIE_MX_PAYOPS_TESTDATA_SOAP.xml     |
#      | SARIE_MX_SSU_TESTDATA_SOAP.xml        |
#      | SWIFT_MT_SSU_TESTDATA_SOAP.xml        |
#      | SWIFT_MX_AML_TESTDATA_SOAP.xml        |
#      | SWIFT_MX_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SWIFT_MX_PAYOPS_TESTDATA_SOAP.xml     |
#      | SWIFT_MX_SSU_TESTDATA_SOAP.xml        |
#      | SARIE_MT_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SWIFT_MT_AML_TESTDATA_SOAP.xml        |
#      | SWIFT_MT_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SWIFT_MT_PAYOPS_TESTDATA_SOAP.xml     |
#      | SARIE_MT_AML_TESTDATA_SOAP.xml        |
#      | SARIE_MT_PAYOPS_TESTDATA_SOAP.xml     |
#      | SARIE_MT_SSU_TESTDATA_SOAP.xml        |
#      | SARIE_MX_AML_TESTDATA_SOAP.xml        |
#      | SARIE_MX_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SARIE_MX_PAYOPS_TESTDATA_SOAP.xml     |
#      | SARIE_MX_SSU_TESTDATA_SOAP.xml        |
#      | SWIFT_MT_SSU_TESTDATA_SOAP.xml        |
#      | SWIFT_MX_AML_TESTDATA_SOAP.xml        |
#      | SWIFT_MX_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SWIFT_MX_PAYOPS_TESTDATA_SOAP.xml     |
#      | SWIFT_MX_SSU_TESTDATA_SOAP.xml        |
#      | SARIE_MT_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SWIFT_MT_AML_TESTDATA_SOAP.xml        |
#      | SWIFT_MT_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SWIFT_MT_PAYOPS_TESTDATA_SOAP.xml     |
#      | SARIE_MT_AML_TESTDATA_SOAP.xml        |
#      | SARIE_MT_PAYOPS_TESTDATA_SOAP.xml     |
#      | SARIE_MT_SSU_TESTDATA_SOAP.xml        |
#      | SARIE_MX_AML_TESTDATA_SOAP.xml        |
#      | SARIE_MX_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SARIE_MX_PAYOPS_TESTDATA_SOAP.xml     |
#      | SARIE_MX_SSU_TESTDATA_SOAP.xml        |
#      | SWIFT_MT_SSU_TESTDATA_SOAP.xml        |
#      | SWIFT_MX_AML_TESTDATA_SOAP.xml        |
#      | SWIFT_MX_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SWIFT_MX_PAYOPS_TESTDATA_SOAP.xml     |
#      | SWIFT_MX_SSU_TESTDATA_SOAP.xml        |
#      | SARIE_MT_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SWIFT_MT_AML_TESTDATA_SOAP.xml        |
#      | SWIFT_MT_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SWIFT_MT_PAYOPS_TESTDATA_SOAP.xml     |
#      | SARIE_MT_AML_TESTDATA_SOAP.xml        |
#      | SARIE_MT_PAYOPS_TESTDATA_SOAP.xml     |
#      | SARIE_MT_PAYOPS_TESTDATA_SOAP.xml     |
#      | SARIE_MT_PAYOPS_TESTDATA_SOAP.xml     |
#      | SARIE_MT_PAYOPS_TESTDATA_SOAP.xml     |
#      | SARIE_MT_SSU_TESTDATA_SOAP.xml        |
#      | SARIE_MX_AML_TESTDATA_SOAP.xml        |
#      | SARIE_MX_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SARIE_MX_PAYOPS_TESTDATA_SOAP.xml     |
#      | SARIE_MX_SSU_TESTDATA_SOAP.xml        |
#      | SWIFT_MT_SSU_TESTDATA_SOAP.xml        |
#      | SWIFT_MX_AML_TESTDATA_SOAP.xml        |
#      | SWIFT_MX_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SWIFT_MX_PAYOPS_TESTDATA_SOAP.xml     |
#      | SWIFT_MX_SSU_TESTDATA_SOAP.xml        |
#      | SARIE_MT_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SWIFT_MT_AML_TESTDATA_SOAP.xml        |
#      | SWIFT_MT_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SWIFT_MT_PAYOPS_TESTDATA_SOAP.xml     |
#      | SARIE_MT_AML_TESTDATA_SOAP.xml        |
#      | SARIE_MT_PAYOPS_TESTDATA_SOAP.xml     |
#      | SARIE_MT_SSU_TESTDATA_SOAP.xml        |
#      | SARIE_MX_AML_TESTDATA_SOAP.xml        |
#      | SARIE_MX_COMPLIANCE_TESTDATA_SOAP.xml |
#      | SARIE_MX_PAYOPS_TESTDATA_SOAP.xml     |
#      | SARIE_MX_SSU_TESTDATA_SOAP.xml        |
#      #Quickpay AML and Compliance
#      | QUICKPAY_IN_SNB_2ALERTS_TESTDATA_SOAP.xml    |
#      | QUICKPAY_IN_SNB_2ALERTS_TESTDATA_SOAP.xml    |
#      | QUICKPAY_IN_SNB_2ALERTS_TESTDATA_SOAP.xml    |
#      | QUICKPAY_IN_SNB_2ALERTS_TESTDATA_SOAP.xml    |
#      | QUICKPAY_IN_SNB_2ALERTS_TESTDATA_SOAP.xml    |
#      | QUICKPAY_IN_SNB_2ALERTS_TESTDATA_SOAP.xml    |
#      | QUICKPAY_IN_SNB_2ALERTS_TESTDATA_SOAP.xml    |
#      | QUICKPAY_IN_SNB_2ALERTS_TESTDATA_SOAP.xml    |
#      | QUICKPAY_IN_SNB_2ALERTS_TESTDATA_SOAP.xml    |
#      | QUICKPAY_IN_SNB_2ALERTS_TESTDATA_SOAP.xml    |
#      | QUICKPAY_IN_SNB_2ALERTS_TESTDATA_SOAP.xml    |
#      | QUICKPAY_IN_SNB_2ALERTS_TESTDATA_SOAP.xml    |
#      | QUICKPAY_IN_SNB_2ALERTS_TESTDATA_SOAP.xml    |
#      | QUICKPAY_IN_SNB_2ALERTS_TESTDATA_SOAP.xml    |
#      | QUICKPAY_IN_SNB_2ALERTS_TESTDATA_SOAP.xml    |
#      | QUICKPAY_IN_SNB_2ALERTS_TESTDATA_SOAP.xml    |
#      | QUICKPAY_IN_SNB_2ALERTS_TESTDATA_SOAP.xml    |
#      | QUICKPAY_IN_SNB_2ALERTS_TESTDATA_SOAP.xml    |
#      | QUICKPAY_IN_SNB_2ALERTS_TESTDATA_SOAP.xml    |
#      | QUICKPAY_IN_SNB_2ALERTS_TESTDATA_SOAP.xml    |
#      | QUICKPAY_IN_SNB_2ALERTS_TESTDATA_SOAP.xml    |
#      | QUICKPAY_IN_SNB_2ALERTS_TESTDATA_SOAP.xml    |
#      | QUICKPAY_IN_SNB_2ALERTS_TESTDATA_SOAP.xml    |
#      | QUICKPAY_IN_SNB_2ALERTS_TESTDATA_SOAP.xml    |
#      #MoneyGram SSU  COMPLIANCE - AML & PAYOPS
#      | MONEYGRAM_SSU_TESTDATA_SOAP.xml  |
#      | MONEYGRAM_SSU_TESTDATA_SOAP.xml  |
#      | MONEYGRAM_SSU_TESTDATA_SOAP.xml  |
#      | MONEYGRAM_SSU_TESTDATA_SOAP.xml  |
#      | MONEYGRAM_SSU_TESTDATA_SOAP.xml  |
#      | MONEYGRAM_SSU_TESTDATA_SOAP.xml  |
#      | MONEYGRAM_SSU_TESTDATA_SOAP.xml  |
#      | MONEYGRAM_SSU_TESTDATA_SOAP.xml  |
#      | MONEYGRAM_SSU_TESTDATA_SOAP.xml  |
#      | MONEYGRAM_SSU_TESTDATA_SOAP.xml  |
#      | MONEYGRAM_SSU_TESTDATA_SOAP.xml  |
#      | MONEYGRAM_SSU_TESTDATA_SOAP.xml  |
#      | MONEYGRAM_SSU_TESTDATA_SOAP.xml  |
#      | MONEYGRAM_COMPLIANCE_TESTDATA_SOAP.xml  |
#      | MONEYGRAM_COMPLIANCE_TESTDATA_SOAP.xml  |
#      | MONEYGRAM_COMPLIANCE_TESTDATA_SOAP.xml  |
#      | MONEYGRAM_COMPLIANCE_TESTDATA_SOAP.xml  |
#      | MONEYGRAM_COMPLIANCE_TESTDATA_SOAP.xml  |
#      | MONEYGRAM_COMPLIANCE_TESTDATA_SOAP.xml  |
#      | MONEYGRAM_COMPLIANCE_TESTDATA_SOAP.xml  |
#      | MONEYGRAM_COMPLIANCE_TESTDATA_SOAP.xml  |
#      | MONEYGRAM_COMPLIANCE_TESTDATA_SOAP.xml  |
#      | MONEYGRAM_COMPLIANCE_TESTDATA_SOAP.xml  |
#      | MONEYGRAM_COMPLIANCE_TESTDATA_SOAP.xml  |
#      | MONEYGRAM_COMPLIANCE_TESTDATA_SOAP.xml  |
#      | MONEYGRAM_COMPLIANCE_TESTDATA_SOAP.xml  |
#      | MONEYGRAM_COMPLIANCE_TESTDATA_SOAP.xml  |
#      | MONEYGRAM_COMPLIANCE_TESTDATA_SOAP.xml  |
#      | MONEYGRAM_AML_TESTDATA_SOAP.xml |
#      | MONEYGRAM_AML_TESTDATA_SOAP.xml |
#      | MONEYGRAM_AML_TESTDATA_SOAP.xml |
#      | MONEYGRAM_AML_TESTDATA_SOAP.xml |
#      | MONEYGRAM_AML_TESTDATA_SOAP.xml |
#      | MONEYGRAM_AML_TESTDATA_SOAP.xml |
#      | MONEYGRAM_AML_TESTDATA_SOAP.xml |
#      | MONEYGRAM_AML_TESTDATA_SOAP.xml |
#      | MONEYGRAM_AML_TESTDATA_SOAP.xml |
#      | MONEYGRAM_AML_TESTDATA_SOAP.xml |
#      | MONEYGRAM_AML_TESTDATA_SOAP.xml |
#      | MONEYGRAM_AML_TESTDATA_SOAP.xml |
#      | MONEYGRAM_AML_TESTDATA_SOAP.xml |
#      | MONEYGRAM_AML_TESTDATA_SOAP.xml |
#      | MONEYGRAM_AML_TESTDATA_SOAP.xml |
#      | MONEYGRAM_AML_TESTDATA_SOAP.xml |
#      | MONEYGRAM_PAYOPS_TESTDATA_SOAP.xml  |
#      | MONEYGRAM_PAYOPS_TESTDATA_SOAP.xml  |
#      | MONEYGRAM_PAYOPS_TESTDATA_SOAP.xml  |
#      | MONEYGRAM_PAYOPS_TESTDATA_SOAP.xml  |
#      | MONEYGRAM_PAYOPS_TESTDATA_SOAP.xml  |
#      | MONEYGRAM_PAYOPS_TESTDATA_SOAP.xml  |
#      | MONEYGRAM_PAYOPS_TESTDATA_SOAP.xml  |
#      | MONEYGRAM_PAYOPS_TESTDATA_SOAP.xml  |


