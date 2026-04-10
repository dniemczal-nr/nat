#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-2678 -Dheadless=false


@snb_apps_93
@snb_apps_93_2.3.0
@SSSMP1VUIO-2678
@snb_apps_93_002
@snb_apps_93_mqe2e

Feature: SSSMP1VUIO-2678 - High Level e2e testing of PreScreening message processing

  Background:
    Given I open NetReveal Environment

  Scenario: Check if STOP_TRANS response value is getting populated by RT2 on response
    When I send SOAP messages from files to "RT2" and expect "STOP_TRANS" aligned with "N" result
      | PRESCREENING_AML_2RESPONSE_Y_TESTDATA_SOAP_RT2.xml |

  Scenario: Check if code response value is getting populated by RT2 on response
    When I send SOAP messages from files to "RT2" and expect "code" aligned with "HIT" result
      | PRESCREENING_AML_2RESPONSE_Y_TESTDATA_SOAP_RT2.xml |

  Scenario: Check if MATCH_ALG response value is getting populated by RT2 on response
    When I send SOAP messages from files to "RT2" and expect "MATCH_ALG" aligned with "FUZZY" result
      | PRESCREENING_AML_2RESPONSE_Y_TESTDATA_SOAP_RT2.xml |

  Scenario: Check if MessageId response value is getting populated by RT2 on response
    When I send SOAP messages from files to "RT2" and expect "MessageId" aligned with "PRESCREENING_AML_RT2" result
      | PRESCREENING_AML_2RESPONSE_Y_TESTDATA_SOAP_RT2.xml |
