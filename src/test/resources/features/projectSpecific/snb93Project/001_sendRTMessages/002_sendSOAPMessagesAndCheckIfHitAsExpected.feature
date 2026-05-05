#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@mqmessage_sanity -Dheadless=false

@002_send_test_messages
@snb_apps_93_001
@smoketesting

Feature: 002 Verification of SOAP message processing in real-time

  Background:
    Given I open NetReveal Environment

  Scenario: Sending an message using SOAP, and checking the WLM response
    When I send messages via SOAP API from files 15 times and return with "HIT"
      | SWIFT_MT_SSU_TESTDATA_SOAP.xml            |
      | SWIFT_MX_AML_TESTDATA_SOAP.xml            |
      | SWIFT_MX_COMPLIANCE_TESTDATA_SOAP.xml     |
      | SWIFT_MX_PAYOPS_TESTDATA_SOAP.xml         |
      | SWIFT_MX_SSU_TESTDATA_SOAP.xml            |
      | SARIE_MT_COMPLIANCE_TESTDATA_SOAP.xml     |
      | SWIFT_MT_AML_TESTDATA_SOAP.xml            |
      | SWIFT_MT_COMPLIANCE_TESTDATA_SOAP.xml     |
      | SWIFT_MT_PAYOPS_TESTDATA_SOAP.xml         |
      | SARIE_MT_AML_TESTDATA_SOAP.xml            |
      | SARIE_MT_PAYOPS_TESTDATA_SOAP.xml         |
      | SARIE_MT_SSU_TESTDATA_SOAP.xml            |
      | SARIE_MX_AML_TESTDATA_SOAP.xml            |
      | SARIE_MX_COMPLIANCE_TESTDATA_SOAP.xml     |
      | SARIE_MX_PAYOPS_TESTDATA_SOAP.xml         |
      | SARIE_MX_SSU_TESTDATA_SOAP.xml            |
      | QUICKPAY_IN_SNB_2ALERTS_TESTDATA_SOAP.xml |
      | MONEYGRAM_SSU_TESTDATA_SOAP.xml           |
      | MONEYGRAM_COMPLIANCE_TESTDATA_SOAP.xml    |
      | MONEYGRAM_AML_TESTDATA_SOAP.xml           |
      | MONEYGRAM_PAYOPS_TESTDATA_SOAP.xml        |

    When I send messages via SOAP API from files 15 times to RT2 and return with "HIT" and remember transaction IDs
      | PRESCREENING_AML_TESTDATA_SOAP.xml        |
      | PRESCREENING_FRAUD_TESTDATA_SOAP.xml      |
      | PRESCREENING_LEGAL_TESTDATA_SOAP.xml      |
      | PRESCREENING_PRESCRE_TESTDATA_SOAP.xml    |
      | PRESCREENING_PRESCRE_TESTDATA_SOAP.xml    |
      | PRESCREENING_PRESCRE_TESTDATA_SOAP.xml    |
      | PRESCREENING_PRESCRE_TESTDATA_SOAP.xml    |
      | PRESCREENING_PRESCRE_TESTDATA_SOAP.xml    |
      | PRESCREENING_PRESCRE_TESTDATA_SOAP.xml    |
      | PRESCREENING_PRESCRE_TESTDATA_SOAP.xml    |
      | PRESCREENING_PRESCRE_TESTDATA_SOAP.xml    |
      | PRESCREENING_PRESCRE_TESTDATA_SOAP.xml    |
      | PRESCREENING_SSU_TESTDATA_SOAP.xml        |