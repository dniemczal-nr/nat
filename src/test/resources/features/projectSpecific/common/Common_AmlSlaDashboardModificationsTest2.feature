@all
#@common
@P2
@Common_AmlSlaDashboardModifications
@Common_AmlSlaDashboardModificationsTest2

Feature: [DNBPLATMIG-5381] AML SLA Dashboard modifications

  Background:
    Given I open environment
    And I log into application by login: "dnb_aml_analyst" and password: "Password1"
    And I select menu option: "Dashboards->Alerts dashboards->SLA Dashboard" to call screen

  @DNBPLATMIG-5381_2
  Scenario: EA17 SLA validation
    # AML Scenarios SLA link
    When I click element by id: "DNB_Alerts_SLA_Dashboard_buttonSectionDNB_AML_SLA30_spanicon"
    And I enter value: "EA17" to filter field: "Scenario Code"
    Then I see value: "1 working day" in field: "SLA_DESCRIPTION" in the table
    And I logout from application

  @DNBPLATMIG-5381_2
  Scenario Outline: EA17 SLA validation on particular alerts - valid SLA date
    When I open section with text: "Alert Attributes" if it is not opened
    And I select value: "TO_CHAR(CURRENT_DATE+1, 'dd/MM/yyyy')" from "DUAL" where "1=1" and store it as a variable: "followingDate"
    And I enter value: "<alertID>" to text field: "ALERT_IDENTIFIER"
    And I click second search button on SLA Dashboard Page
    Then I see value: "EA17 - Transactions with financial havens" in field: "dc-table-column" in the table
    And I see value: "<sla>" in field: "dc-table-column" in the table
    And I see value: "<orgUnit>" in field: "dc-table-column" in the table
    When I click on the bar with label: "[followingDate]" on the chart with the title: "Alerts per Due Date"
    Then I see value: "<date>" in field: "filter"
    And I logout from application

    Examples:
      | alertID                   | sla           | orgUnit   | date            |
      | asExternalAlert0000000001 | 1 working day | Norway PB | [followingDate] |
      | asExternalAlert0000000002 | 1 working day | Norway PB | [followingDate] |

  @DNBPLATMIG-5381_2
  Scenario Outline: EA17 SLA validation on particular alerts - sla NULL
    When I open section with text: "Alert Attributes" if it is not opened
    And I select value: "TO_CHAR(CURRENT_DATE+1, 'dd/MM/yyyy')" from "DUAL" where "1=1" and store it as a variable: "followingDate"
    And I enter value: "<alertID>" to text field: "ALERT_IDENTIFIER"
    And I click second search button on SLA Dashboard Page
    Then I see value: "EA17 - Transactions with financial havens" in field: "dc-table-column" in the table
    And I see value: "<sla>" in field: "dc-table-column" in the table
    And I see value: "<orgUnit>" in field: "dc-table-column" in the table
    When I click on the bar with label: "<date>" on the chart with the title: "Alerts per Due Date"
    Then I see value: "<date>" in field: "filter"
    And I logout from application

    Examples:
      | alertID                   | sla  | orgUnit   | date           |
      | asExternalAlert0000000003 | NULL | Norway PM | Empty Due Date |

  @DNBPLATMIG-5381_2
  Scenario Outline: Adding new scenarios
     # AML Scenarios SLA link
    When I click element by id: "DNB_Alerts_SLA_Dashboard_buttonSectionDNB_AML_SLA30_spanicon"
    And I click button with label: "Add New Scenario"
    # Adding scenario
    And I enter value: "<scenarioCode>" to text field: "V_SCENARIO_CODE" in popup section
    And I enter value: "<scenarioName>" to text field: "V_SCENARIO_NAME" in popup section
    And I select value: "<priority>" from dropdown list with name: "V_PRIORITY" in popup section
    And I enter value: "<sla>" to text field: "V_SLA_DAYS" in popup section
    And I select value: "<dayType>" from dropdown list with name: "V_WORKING_DAYS" in popup section
    And I select value: "<firstOrgUnit>" from tokenized list with name: "DNB_AML_Scenarios_SLA_AddOrgunitCode_1_tokenised_dropdown" in popup section
    And I select value: "<secOrgUnit>" from tokenized list with name: "DNB_AML_Scenarios_SLA_AddOrgunitCode_1_tokenised_dropdown" in popup section
    And I click button with label: "Add Scenario" in popup section
    # Validation
    And I enter value: "<scenarioCode>" to filter field: "Scenario Code"
    Then I see value: "<firstOrgUnitCode>" in field: "ORGUNIT_CODE" in the table
    And I see value: "<secOrgUnitCode>" in field: "ORGUNIT_CODE" in the table
    And I see value: "<scenarioName>" in field: "SCENARIO_NAME" in the table
    And I see value: "<sla>" in field: "SLA_DESCRIPTION" in the table
    And I logout from application

    Examples:
      | scenarioCode | scenarioName                              | priority | sla | dayType     | firstOrgUnit     | firstOrgUnitCode | secOrgUnit       | secOrgUnitCode |
      | EA17         | EA17 - Transactions with financial havens | 1_High   | 2   | Working Day | PBNO - Norway PB | PBNO             | PMNO - Norway PM | PMNO           |
      | EA17         | EA17 - Transactions with financial havens | 2_Medium | 5   | Working Day | PBNO - Norway PB | PBNO             | PMNO - Norway PM | PMNO           |
      | EA17         | EA17 - Transactions with financial havens | 3_Low    | 10  | Working Day | PBNO - Norway PB | PBNO             | PMNO - Norway PM | PMNO           |

  @DNBPLATMIG-5381_2
  Scenario: Recalculating SLA and Due Date
     # View: Alerts List
    When I click element by id: "DNB_Alerts_SLA_Dashboard_buttonSectionDNB_Alerts_SLA_Dashboard_AlertsListButton40_spanicon"
    And I enter value: "<detectionScenario>" to filter field: "Detection Scenario"
    And I click on checkbox with name: "allbox_DNB_AlertsSLADashboardListView2_interactiveListTable"
    And I click button with label: "Recalculate SLA and Due Date"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    And I logout from application

  @DNBPLATMIG-5381_2
  Scenario Outline: Recalculating SLA and Due Date - validation when SLA is valid
     # View: Alerts List
    When I click element by id: "DNB_Alerts_SLA_Dashboard_buttonSectionDNB_Alerts_SLA_Dashboard_AlertsListButton40_spanicon"
    And I enter value: "<detectionScenario>" to filter field: "Detection Scenario"
    And I enter value: "<alertID>" to filter field: "Alert Identifier"
    Then I see value: "<sla>" in field: "SLA_DESCRIPTION" in the table
    And I assert that sla due date is actually: "<days>" working days
    And I logout from application

    Examples:
      | detectionScenario                         | alertID                   | sla            | days |
      | EA17 - Transactions with financial havens | ExternalAlert1000000006   | 5 working days | 5    |
      | EA17 - Transactions with financial havens | asExternalAlert0000000001 | 2 working days | 2    |
      | EA17 - Transactions with financial havens | asExternalAlert0000000002 | 2 working days | 2    |
      | EA17 - Transactions with financial havens | asExternalAlert0000000003 | 2 working days | 2    |

  @DNBPLATMIG-5381_2
  Scenario Outline: Recalculating SLA and Due Date - validation when SLA is invalid
     # View: Alerts List
    When I click element by id: "DNB_Alerts_SLA_Dashboard_buttonSectionDNB_Alerts_SLA_Dashboard_AlertsListButton40_spanicon"
    And I enter value: "<detectionScenario>" to filter field: "Detection Scenario"
    And I enter value: "<alertID>" to filter field: "Alert Identifier"
    Then I see value: "<sla>" in field: "SLA_DESCRIPTION" in the table
    And I see value: "" in field: "WW_DUE_TIMESTAMP" in the table
    And I logout from application

    Examples:
      | detectionScenario                         | alertID                 | sla  |
      | EA17 - Transactions with financial havens | ExternalAlert1000000005 | NULL |
      | EA17 - Transactions with financial havens | ExternalAlert2000000005 | NULL |

  @DNBPLATMIG-5381_2
  Scenario Outline: Checking Due Date on particular alerts
    When I go to Alert with id: "<alertID>"
    And I click on tab with label: "Alert Management"
    Then I assert that alert has correct sla equal to: "<days>" based on Created on date and due date
    And I logout from application

    Examples:
      | alertID                   | days |
      | ExternalAlert1000000006   | 5    |
      | asExternalAlert0000000001 | 2    |