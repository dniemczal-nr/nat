#mvn clean verify -Dcucumber.filter.tags=@mxmessage_sanity2 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Background
@mxmessage_sanity
@001_send_test_messages
@002_send_test_messages
@snb_apps_93_001

Feature: 00 Sanity - 10 - Verification of MX message processing in real-time

  Background:
    Given I open NetReveal Environment

  Scenario: Sending an MX message using MQ, and checking the WLM response
    When I prepare a raw WLM TF message from SVN file "SSSMP1VUIO-739_Pain001.xml"
    And I send the prepared WLM TF message for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I save the WLM TF response on queue "SNB.FROM.NETREVEAL.1"
    And I save the response to file "testFiles/MxMessages/sanity/messages/sanitymxMessage.xml.out"
    And I read the checks from the response file and confirm HIT for first <value> tags "testFiles/MxMessages/sanity/messages/sanitymxMessage.xml.out"

  Scenario: Sending an MT message using SOAP, and checking the WLM response
    When I send messages via SOAP API from files and return with "HIT"
      | SWIFT_MT_SSU_TESTDATA_SOAP.xml        |
      | SWIFT_MX_AML_TESTDATA_SOAP.xml        |
      | SWIFT_MX_COMPLIANCE_TESTDATA_SOAP.xml |
      | SWIFT_MX_PAYOPS_TESTDATA_SOAP.xml     |
      | SWIFT_MX_SSU_TESTDATA_SOAP.xml        |
      | SARIE_MT_COMPLIANCE_TESTDATA_SOAP.xml |
      | SWIFT_MT_AML_TESTDATA_SOAP.xml        |
      | SWIFT_MT_COMPLIANCE_TESTDATA_SOAP.xml |
      | SWIFT_MT_PAYOPS_TESTDATA_SOAP.xml     |
      | SARIE_MT_AML_TESTDATA_SOAP.xml        |
      | SARIE_MT_PAYOPS_TESTDATA_SOAP.xml     |
      | SARIE_MT_SSU_TESTDATA_SOAP.xml        |
      | SARIE_MX_AML_TESTDATA_SOAP.xml        |
      | SARIE_MX_COMPLIANCE_TESTDATA_SOAP.xml |
      | SARIE_MX_PAYOPS_TESTDATA_SOAP.xml     |
      | SARIE_MX_SSU_TESTDATA_SOAP.xml        |
      | SWIFT_MT_SSU_TESTDATA_SOAP.xml        |
      | SWIFT_MX_AML_TESTDATA_SOAP.xml        |
      | SWIFT_MX_COMPLIANCE_TESTDATA_SOAP.xml |
      | SWIFT_MX_PAYOPS_TESTDATA_SOAP.xml     |
      | SWIFT_MX_SSU_TESTDATA_SOAP.xml        |
      | SARIE_MT_COMPLIANCE_TESTDATA_SOAP.xml |
      | SWIFT_MT_AML_TESTDATA_SOAP.xml        |
      | SWIFT_MT_COMPLIANCE_TESTDATA_SOAP.xml |
      | SWIFT_MT_PAYOPS_TESTDATA_SOAP.xml     |
      | SARIE_MT_AML_TESTDATA_SOAP.xml        |
      | SARIE_MT_PAYOPS_TESTDATA_SOAP.xml     |
      | SARIE_MT_SSU_TESTDATA_SOAP.xml        |
      | SARIE_MX_AML_TESTDATA_SOAP.xml        |
      | SARIE_MX_COMPLIANCE_TESTDATA_SOAP.xml |
      | SARIE_MX_PAYOPS_TESTDATA_SOAP.xml     |
      | SARIE_MX_SSU_TESTDATA_SOAP.xml        |
      | SWIFT_MT_SSU_TESTDATA_SOAP.xml        |
      | SWIFT_MX_AML_TESTDATA_SOAP.xml        |
      | SWIFT_MX_COMPLIANCE_TESTDATA_SOAP.xml |
      | SWIFT_MX_PAYOPS_TESTDATA_SOAP.xml     |
      | SWIFT_MX_SSU_TESTDATA_SOAP.xml        |
      | SARIE_MT_COMPLIANCE_TESTDATA_SOAP.xml |
      | SWIFT_MT_AML_TESTDATA_SOAP.xml        |
      | SWIFT_MT_COMPLIANCE_TESTDATA_SOAP.xml |
      | SWIFT_MT_PAYOPS_TESTDATA_SOAP.xml     |
      | SARIE_MT_AML_TESTDATA_SOAP.xml        |
      | SARIE_MT_PAYOPS_TESTDATA_SOAP.xml     |
      | SARIE_MT_SSU_TESTDATA_SOAP.xml        |
      | SARIE_MX_AML_TESTDATA_SOAP.xml        |
      | SARIE_MX_COMPLIANCE_TESTDATA_SOAP.xml |
      | SARIE_MX_PAYOPS_TESTDATA_SOAP.xml     |
      | SARIE_MX_SSU_TESTDATA_SOAP.xml        |
      | SWIFT_MT_SSU_TESTDATA_SOAP.xml        |
      | SWIFT_MX_AML_TESTDATA_SOAP.xml        |
      | SWIFT_MX_COMPLIANCE_TESTDATA_SOAP.xml |
      | SWIFT_MX_PAYOPS_TESTDATA_SOAP.xml     |
      | SWIFT_MX_SSU_TESTDATA_SOAP.xml        |
      | SARIE_MT_COMPLIANCE_TESTDATA_SOAP.xml |
      | SWIFT_MT_AML_TESTDATA_SOAP.xml        |
      | SWIFT_MT_COMPLIANCE_TESTDATA_SOAP.xml |
      | SWIFT_MT_PAYOPS_TESTDATA_SOAP.xml     |
      | SARIE_MT_AML_TESTDATA_SOAP.xml        |
      | SARIE_MT_PAYOPS_TESTDATA_SOAP.xml     |
      | SARIE_MT_SSU_TESTDATA_SOAP.xml        |
      | SARIE_MX_AML_TESTDATA_SOAP.xml        |
      | SARIE_MX_COMPLIANCE_TESTDATA_SOAP.xml |
      | SARIE_MX_PAYOPS_TESTDATA_SOAP.xml     |
      | SARIE_MX_SSU_TESTDATA_SOAP.xml        |
      | SWIFT_MT_SSU_TESTDATA_SOAP.xml        |
      | SWIFT_MX_AML_TESTDATA_SOAP.xml        |
      | SWIFT_MX_COMPLIANCE_TESTDATA_SOAP.xml |
      | SWIFT_MX_PAYOPS_TESTDATA_SOAP.xml     |
      | SWIFT_MX_SSU_TESTDATA_SOAP.xml        |
      | SARIE_MT_COMPLIANCE_TESTDATA_SOAP.xml |
      | SWIFT_MT_AML_TESTDATA_SOAP.xml        |
      | SWIFT_MT_COMPLIANCE_TESTDATA_SOAP.xml |
      | SWIFT_MT_PAYOPS_TESTDATA_SOAP.xml     |
      | SARIE_MT_AML_TESTDATA_SOAP.xml        |
      | SARIE_MT_PAYOPS_TESTDATA_SOAP.xml     |
      | SARIE_MT_SSU_TESTDATA_SOAP.xml        |
      | SARIE_MX_AML_TESTDATA_SOAP.xml        |
      | SARIE_MX_COMPLIANCE_TESTDATA_SOAP.xml |
      | SARIE_MX_PAYOPS_TESTDATA_SOAP.xml     |
      | SARIE_MX_SSU_TESTDATA_SOAP.xml        |
      | SWIFT_MT_SSU_TESTDATA_SOAP.xml        |
      | SWIFT_MX_AML_TESTDATA_SOAP.xml        |
      | SWIFT_MX_COMPLIANCE_TESTDATA_SOAP.xml |
      | SWIFT_MX_PAYOPS_TESTDATA_SOAP.xml     |
      | SWIFT_MX_SSU_TESTDATA_SOAP.xml        |
      | SARIE_MT_COMPLIANCE_TESTDATA_SOAP.xml |
      | SWIFT_MT_AML_TESTDATA_SOAP.xml        |
      | SWIFT_MT_COMPLIANCE_TESTDATA_SOAP.xml |
      | SWIFT_MT_PAYOPS_TESTDATA_SOAP.xml     |
      | SARIE_MT_AML_TESTDATA_SOAP.xml        |
      | SARIE_MT_PAYOPS_TESTDATA_SOAP.xml     |
      | SARIE_MT_SSU_TESTDATA_SOAP.xml        |
      | SARIE_MX_AML_TESTDATA_SOAP.xml        |
      | SARIE_MX_COMPLIANCE_TESTDATA_SOAP.xml |
      | SARIE_MX_PAYOPS_TESTDATA_SOAP.xml     |
      | SARIE_MX_SSU_TESTDATA_SOAP.xml        |
      | SWIFT_MT_SSU_TESTDATA_SOAP.xml        |
      | SWIFT_MX_AML_TESTDATA_SOAP.xml        |
      | SWIFT_MX_COMPLIANCE_TESTDATA_SOAP.xml |
      | SWIFT_MX_PAYOPS_TESTDATA_SOAP.xml     |
      | SWIFT_MX_SSU_TESTDATA_SOAP.xml        |
      | SARIE_MT_COMPLIANCE_TESTDATA_SOAP.xml |
      | SWIFT_MT_AML_TESTDATA_SOAP.xml        |
      | SWIFT_MT_COMPLIANCE_TESTDATA_SOAP.xml |
      | SWIFT_MT_PAYOPS_TESTDATA_SOAP.xml     |
      | SARIE_MT_AML_TESTDATA_SOAP.xml        |
      | SARIE_MT_PAYOPS_TESTDATA_SOAP.xml     |
      | SARIE_MT_SSU_TESTDATA_SOAP.xml        |
      | SARIE_MX_AML_TESTDATA_SOAP.xml        |
      | SARIE_MX_COMPLIANCE_TESTDATA_SOAP.xml |
      | SARIE_MX_PAYOPS_TESTDATA_SOAP.xml     |
      | SARIE_MX_SSU_TESTDATA_SOAP.xml        |
      | SWIFT_MT_SSU_TESTDATA_SOAP.xml        |
      | SWIFT_MX_AML_TESTDATA_SOAP.xml        |
      | SWIFT_MX_COMPLIANCE_TESTDATA_SOAP.xml |
      | SWIFT_MX_PAYOPS_TESTDATA_SOAP.xml     |
      | SWIFT_MX_SSU_TESTDATA_SOAP.xml        |
      | SARIE_MT_COMPLIANCE_TESTDATA_SOAP.xml |
      | SWIFT_MT_AML_TESTDATA_SOAP.xml        |
      | SWIFT_MT_COMPLIANCE_TESTDATA_SOAP.xml |
      | SWIFT_MT_PAYOPS_TESTDATA_SOAP.xml     |
      | SARIE_MT_AML_TESTDATA_SOAP.xml        |
      | SARIE_MT_PAYOPS_TESTDATA_SOAP.xml     |
      | SARIE_MT_SSU_TESTDATA_SOAP.xml        |
      | SARIE_MX_AML_TESTDATA_SOAP.xml        |
      | SARIE_MX_COMPLIANCE_TESTDATA_SOAP.xml |
      | SARIE_MX_PAYOPS_TESTDATA_SOAP.xml     |
      | SARIE_MX_SSU_TESTDATA_SOAP.xml        |
      | SWIFT_MT_SSU_TESTDATA_SOAP.xml        |
      | SWIFT_MX_AML_TESTDATA_SOAP.xml        |
      | SWIFT_MX_COMPLIANCE_TESTDATA_SOAP.xml |
      | SWIFT_MX_PAYOPS_TESTDATA_SOAP.xml     |
      | SWIFT_MX_SSU_TESTDATA_SOAP.xml        |
      | SARIE_MT_COMPLIANCE_TESTDATA_SOAP.xml |
      | SWIFT_MT_AML_TESTDATA_SOAP.xml        |
      | SWIFT_MT_COMPLIANCE_TESTDATA_SOAP.xml |
      | SWIFT_MT_PAYOPS_TESTDATA_SOAP.xml     |
      | SARIE_MT_AML_TESTDATA_SOAP.xml        |
      | SARIE_MT_PAYOPS_TESTDATA_SOAP.xml     |
      | SARIE_MT_SSU_TESTDATA_SOAP.xml        |
      | SARIE_MX_AML_TESTDATA_SOAP.xml        |
      | SARIE_MX_COMPLIANCE_TESTDATA_SOAP.xml |
      | SARIE_MX_PAYOPS_TESTDATA_SOAP.xml     |
      | SARIE_MX_SSU_TESTDATA_SOAP.xml        |
      | SWIFT_MT_SSU_TESTDATA_SOAP.xml        |
      | SWIFT_MX_AML_TESTDATA_SOAP.xml        |
      | SWIFT_MX_COMPLIANCE_TESTDATA_SOAP.xml |
      | SWIFT_MX_PAYOPS_TESTDATA_SOAP.xml     |
      | SWIFT_MX_SSU_TESTDATA_SOAP.xml        |
      | SARIE_MT_COMPLIANCE_TESTDATA_SOAP.xml |
      | SWIFT_MT_AML_TESTDATA_SOAP.xml        |
      | SWIFT_MT_COMPLIANCE_TESTDATA_SOAP.xml |
      | SWIFT_MT_PAYOPS_TESTDATA_SOAP.xml     |
      | SARIE_MT_AML_TESTDATA_SOAP.xml        |
      | SARIE_MT_PAYOPS_TESTDATA_SOAP.xml     |
      | SARIE_MT_SSU_TESTDATA_SOAP.xml        |
      | SARIE_MX_AML_TESTDATA_SOAP.xml        |
      | SARIE_MX_COMPLIANCE_TESTDATA_SOAP.xml |
      | SARIE_MX_PAYOPS_TESTDATA_SOAP.xml     |
      | SARIE_MX_SSU_TESTDATA_SOAP.xml        |