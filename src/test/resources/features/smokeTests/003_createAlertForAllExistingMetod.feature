#mvn clean verify -Dcucumber.filter.tags="@SmokeTest" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SmokeTest

Feature: 003 - Smoke - Create one Alert each method

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Generate Single Lookup Transaction Filtering Alert for value: "<values>"
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->Trade Finance Manual Transaction Screening"
    And I select value: "Exportfinanzierung" from dropdown list with name: "DEPARTMENT"
    And I select value: "AVAL" from dropdown list with name: "ORGUNIT_ID"
    And I enter value: "<values>" to text field with Id: "WLMRB_TradeFinanceBOLookup_SL_AGS__WLMRB_ApplicantName_E_MEMO_3"
    And I enter unique number to text field with Id: "WLMRB_TradeFinanceBOLookup_SL_AGS__WLMRB_ReferenceNumber_ManualScreening_E_TEXT_3"
    And I click on Worldcheck box
    And I click button with label: "Perform"
    And I wait here for: "2" seconds
    And I click element by id: "WLMRB_TradeFinanceBOLookupResult_1tab"
    Then I see at least: "1" rows in section: "WLMRB_TradeFinanceBOLookupResult_1_listTable"

    Examples:
      | users     | values           |
      | admin     | AL MAZIDIH       |

  Scenario Outline: Generate RT JMS Transaction Screening Alert
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I send xml RT messages via JMS API from file "./testFiles/templates/template.txt" and return "BAE.TRXSUSPECTACKQUEUE" with "HIT"

    Examples:
      | users     |
      | admin     |

  Scenario Outline: Generate RT SOAP Transaction Filtering Alert
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I send messages via SOAP API from file "./testFiles/realTimeMessages/SOAP_message.xml" and return with "HIT"

    Examples:
      | users     |
      | admin     |

      @WIP
  Scenario Outline: Generate RT Pulsar Transaction Filtering Alert
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I send messages via Pulsar from file "<file>" to "<inputTopic>" and return to "<responseTopic>" with "<HIT/NOHT>"

    Examples:
      | users     | file                                                                                                         | inputTopic                                | responseTopic                              | HIT/NOHT |
      | admin     | ./testFiles/realTimeMessages/Pulsar/bae/internal/nr-wlm-GenericTransaction-in/pulsar-swift-example_msg3.xml  | bae/internal/nr-wlm-GenericTransaction-in | bae/internal/nr-wlm-GenericTransaction-out | NOHIT    |