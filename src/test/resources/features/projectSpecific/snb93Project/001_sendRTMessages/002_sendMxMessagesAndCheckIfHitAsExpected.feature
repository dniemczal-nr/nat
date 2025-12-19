#mvn clean verify -Dcucumber.filter.tags=@mxmessage_sanity2 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Background
@mxmessage_sanity
@001_send_test_messages
@002_send_test_messages
@snb_apps_93_001

Feature: 00 Sanity - 10 - Verification of MX message processing in real-time

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Sending a data message using MQ, and checking the WLM response
    When I clear the message queue "<queue.out>"
    When I prepare an unique WLM TF messages from SVN file "<xml_file>"
    And I send the prepared WLM TF messages for IMI CIB on queue "<queue.in>"
    And I wait here for: "5" seconds
    And I save all WLM TF responses on queue "<queue.out>"
    And I save all responses to file "testFiles/MxMessages/sanity/messages/<xml_file>.out"
    And I read the checks from the response file and confirm HIT for unique messages Id in file "testFiles/MxMessages/sanity/messages/<xml_file>.out"

    Examples:
      | xml_file                                               | queue.in         | queue.out            |
      | MULTIPLE_MONEYGRAM_AML_TESTDATA.xml                    | QPMG.IN          | QPMG.OUT.1           |
      | MULTIPLE_MONEYGRAM_COMPLIANCE_TESTDATA.xml             | QPMG.IN          | QPMG.OUT.1           |
      | MULTIPLE_MONEYGRAM_IN_SNB_2ALERTS_TESTDATA.xml         | QPMG.IN          | QPMG.OUT.1           |
      | MULTIPLE_MONEYGRAM_PAYOPS_TESTDATA.xml                 | QPMG.IN          | QPMG.OUT.1           |
      | MULTIPLE_MONEYGRAM_SSU_TESTDATA.xml                    | QPMG.IN          | QPMG.OUT.1           |
      | MULTIPLE_QUICKPAY_2ALERTS_QUICKPAY-IN-SNB_TESTDATA.xml | QPMG.IN          | QPMG.OUT.1           |
      | MULTIPLE_QUICKPAY_AML_TESTDATA.xml                     | QPMG.IN          | QPMG.OUT.1           |
      | MULTIPLE_QUICKPAY_COMPLIANCE_TESTDATA.xml              | QPMG.IN          | QPMG.OUT.1           |
      | MULTIPLE_QUICKPAY_IN_SNB_2ALERTS_TESTDATA.xml          | QPMG.IN          | QPMG.OUT.1           |
      | MULTIPLE_QUICKPAY_PAYOPS_TESTDATA.xml                  | QPMG.IN          | QPMG.OUT.1           |
      | MULTIPLE_QUICKPAY_RMT_IN_SNB_2ALERTS_TESTDATA.xml      | QPMG.IN          | QPMG.OUT.1           |
      | MULTIPLE_QUICKPAY_SSU_TESTDATA.xml                     | QPMG.IN          | QPMG.OUT.1           |
      | MULTIPLE_SARIE_MT_2Alerts_TESTDATA.xml                 | BESS.IN          | BESS.OUT.1           |
      | MULTIPLE_SARIE_MT_AML_TESTDATA.xml                     | BESS.IN          | BESS.OUT.1           |
      | MULTIPLE_SARIE_MT_COMPLIANCE_TESTDATA.xml              | BESS.IN          | BESS.OUT.1           |
      | MULTIPLE_SARIE_MT_PAYOPS_TESTDATA.xml                  | BESS.IN          | BESS.OUT.1           |
      | MULTIPLE_SARIE_MT_SSU_TESTDATA.xml                     | BESS.IN          | BESS.OUT.1           |
      | MULTIPLE_SARIE_MX_2Alerts_TESTDATA.xml                 | SNB.TO.NETREVEAL | SNB.FROM.NETREVEAL.1 |
      | MULTIPLE_SARIE_MX_AML_TESTDATA.xml                     | SNB.TO.NETREVEAL | SNB.FROM.NETREVEAL.1 |
      | MULTIPLE_SARIE_MX_COMPLIANCE_TESTDATA.xml              | SNB.TO.NETREVEAL | SNB.FROM.NETREVEAL.1 |
      | MULTIPLE_SARIE_MX_PAYOPS_TESTDATA.xml                  | SNB.TO.NETREVEAL | SNB.FROM.NETREVEAL.1 |
      | MULTIPLE_SARIE_MX_SSU_TESTDATA.xml                     | SNB.TO.NETREVEAL | SNB.FROM.NETREVEAL.1 |
      | MULTIPLE_SWIFT_IN_2ALERTS_TESTDATA.xml                 | BESS.IN          | BESS.OUT.1           |
      | MULTIPLE_SWIFT_MT_AML_TESTDATA.xml                     | BESS.IN          | BESS.OUT.1           |
      | MULTIPLE_SWIFT_MT_COMPLIANCE_TESTDATA.xml              | BESS.IN          | BESS.OUT.1           |
      | MULTIPLE_SWIFT_MT_PAYOPS_TESTDATA.xml                  | BESS.IN          | BESS.OUT.1           |
      | MULTIPLE_SWIFT_MT_SSU_TESTDATA.xml                     | BESS.IN          | BESS.OUT.1           |
      | MULTIPLE_SWIFT_MX_2Alerts_TESTDATA.xml                 | SNB.TO.NETREVEAL | SNB.FROM.NETREVEAL.1 |
      | MULTIPLE_SWIFT_MX_AML_TESTDATA.xml                     | SNB.TO.NETREVEAL | SNB.FROM.NETREVEAL.1 |
      | MULTIPLE_SWIFT_MX_COMPLIANCE_TESTDATA.xml              | SNB.TO.NETREVEAL | SNB.FROM.NETREVEAL.1 |
      | MULTIPLE_SWIFT_MX_PAYOPS_TESTDATA.xml                  | SNB.TO.NETREVEAL | SNB.FROM.NETREVEAL.1 |
      | MULTIPLE_SWIFT_MX_SSU_TESTDATA.xml                     | SNB.TO.NETREVEAL | SNB.FROM.NETREVEAL.1 |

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


