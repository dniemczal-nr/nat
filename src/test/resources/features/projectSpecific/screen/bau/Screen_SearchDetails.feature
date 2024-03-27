@all
@screen
@P2
@SearchScreenDetailsBAU
Feature: [BAU][P2] Screen BAU - Search Details

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBES-226
  Scenario Outline: [DNBES-226] Change standard date for <menuOption>
    When I select menu option: "<menuOption>" to call screen
    And I select View with name: "Generic"
    And I maximise section: "<section>"
    And I select value: "TO_CHAR(ADD_MONTHS(SYSDATE,-<periodOfTime>),'MM/DD/YYYY')" from "DUAL" where "1=1"
    Then I see value: "[TO_CHAR(ADD_MONTHS(SYSDATE,-<periodOfTime>),'MM/DD/YYYY')]" in text field: "CREATION_TIMESTAMP_FROM"
    And I logout from application

    Examples:
      | menuOption                           | section           | periodOfTime |
      | My Work->My Alerts->My Active Alerts | Search My Alerts  | 12           |
      | Group Work->All Alerts               | Search for Alerts | 1            |

  @DNBES-226
  Scenario Outline: [DNBES-22] Change standard date for <menuOption>
    When I select menu option: "<menuOption>" to call screen
    And I maximise section: "<section>"
    And I select value: "TO_CHAR(ADD_MONTHS(SYSDATE,-<periodOfTime>),'MM/DD/YYYY')" from "DUAL" where "1=1"
    Then I see value: "[TO_CHAR(ADD_MONTHS(SYSDATE,-<periodOfTime>),'MM/DD/YYYY')]" in text field: "<textField>"
    And I logout from application

    Examples:
      | menuOption                                      | section           | periodOfTime | textField                  |
      | My Work->My Cases->My Active Cases              | Search My Cases   | 12           | CREATION_TIMESTAMP_FROM    |
      | Dashboards->Alerts dashboards->Alerts Dashboard | Search for Alerts | 1            | WW_CREATION_TIMESTAMP_FROM |

  @DNBES-252
  Scenario Outline: [DNBES-252] Add new domain in searching screen for <menuOption>
    When I select menu option: "<menuOption>" to call screen
    And I maximise section: "<section>"
    Then I see value: "AML - External Employee" in dropdown list with name: "DOMAIN_ID"
    And I logout from application

    Examples:
      | menuOption                           | section          |
      | My Work->My Alerts->My Active Alerts | Search My Alerts |
      | My Work->My Cases->My Active Cases   | Search My Cases  |

  @DNBES-252
  Scenario Outline: [DNBES-252] Add new domain in searching screen for <menuOption>
    When I select menu option: "<menuOption>" to call screen
    And I maximise section: "<section>"
    And I open section with text: "Supplementary Attributes" if it is not opened
    Then I see value: "AML - External Employee" in dropdown list with name: "DOMAIN_ID"
    And I logout from application

    Examples:
      | menuOption             | section           |
      | Group Work->All Alerts | Search for Alerts |
      | Group Work->All Cases  | Search for Cases  |

  @DNBES-252
  Scenario: [DNBES-252] Add new domain in searching screen for Alerts Dashboard search screen
    When I select menu option: "Dashboards->Alerts dashboards->Alerts Dashboard" to call screen
    And I maximise section: "Search for Alerts"
    And I open section with text: "Alert Attributes" if it is not opened
    And I select value: "AML - External Employee" from tokenized list with name: "EIM__AlertsDashboardTypeSubType_tokenised_dropdown_EIM_AlertsDashboardSearch_select_tokenised_chosen"
    And I logout from application

  @DNBES-252
  Scenario Outline: [DNBES-252] Add new domain in searching screen for Cases Dashboard search screen
    When I select menu option: "Dashboards->Cases dashboards->Cases Dashboard" to call screen
    And I maximise section: "Search for Cases"
    And I select value: "<typeSubtype>" from tokenized list with name: "DNB_EIM__CasesDashboardDomain_tokenised_dropdown_DNB_EIM_CasesDashboardSearch_select_tokenised_chosen"
    And I click button with label: "Search"
    Then I see only cases with type: "<typeSubtype>" on Dashboards Page
    And I logout from application

    Examples:
      | typeSubtype             |
      | AML - External Employee |

