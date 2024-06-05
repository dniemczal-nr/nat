@all
@common
@P2
@Common_AmlSlaDashboardModifications
@Common_AmlSlaDashboardModificationsWLMCDDDashboardPageCDD

Feature: [DNBPLATMIG-5381] AML SLA Dashboard modifications - WLM CDD Dashboard Page (CDD)

  Background:
    Given I open environment
    And I log into application by login: "dnb_aml_analyst" and password: "Password1"
    And I select menu option: "Dashboards->Alerts dashboards->SLA Dashboard" to call screen
    # WLM/CDD Scenarios SLA link
    And I click element by id: "DNB_Alerts_SLA_Dashboard_buttonSectionDNB_WLM_CDD_ScenariosSLA20_spanicon"

  @DNBPLATMIG-5381_4
  Scenario Outline: Adding exemplary CDD scenario
    When I click arrow icon button with hint: "Add New Scenario" and choose text link: "<textLink>"
    And I select value: "<typeSubtype>" from dropdown list with name: "V_DOMAIN_CODE" in popup section
    And I enter value: "<sla>" to text field: "V_SLA_DAYS" in popup section
    And I select value: "<orgUnit>" from tokenized list with name: "DNB_WLM_CDD_Scenarios_SLA_AddOrgunitCode_1_tokenised_dropdown_DNB_WLM_CDD_Scenarios_SLA_AddNewCDDScenario_select_tokenised_chosen" in popup section
    And I select value: "<typeDays>" from dropdown list with name: "V_WORKING_DAYS" in popup section
    And I click button with label: "Add Scenario" in popup section
    Then I see value: "<sla>" in field: "SLA_DESCRIPTION" in the table
    And I see value: "<typeSubtype>" in field: "DOMAIN_ID" in the table
    When I click button with label: "Audit Log"
    And I select value: "<action>" from dropdown list with name: "ACTION"
    And I click button with label: "Submit"
    Then I see value: "<action>" in field: "cell_DNB_WLM_CDD_Scenarios_SLA_AuditLog_TypeAction" in the table
    And I see value: "New Scenario PEP_OTHER with domain CDD and org unit <orgUnit> was added." in field: "cell_DNB_WLM_CDD_Scenarios_SLA_AuditLog_Comment" in the table
    And I logout from application

    Examples:
      | textLink     | typeSubtype               | sla | typeDays     | orgUnit | action                     |
      | CDD Scenario | CDD - Customer Acceptance | 3   | Calendar Day | PBNO    | Add Scenario (Mass Action) |
      | CDD Scenario | CDD - Customer Acceptance | 3   | Calendar Day | AMNO    | Add Scenario (Mass Action) |
      | CDD Scenario | CDD - Customer Acceptance | 3   | Calendar Day | SMNO    | Add Scenario (Mass Action) |
      | CDD Scenario | CDD - Customer Acceptance | 3   | Calendar Day | PMNO    | Add Scenario (Mass Action) |
      | CDD Scenario | CDD - Employee            | 5   | Calendar Day | AMNO    | Add Scenario (Mass Action) |

  @DNBPLATMIG-5381_4
  Scenario Outline: Recalculating SLA
    # View: Alerts List
    When I click element by id: "DNB_Alerts_SLA_Dashboard_buttonSectionDNB_Alerts_SLA_Dashboard_AlertsListButton40_spanicon"
    And I enter value: "<typeSubType>" to filter field: "Type/Sub-Type"
    And I enter value: "<orgUnit>" to filter field: "Organization Unit"
    And I enter value: "<detectionScenario>" to filter field: "Detection Scenario"
    And I click on checkbox with name: "allbox_DNB_AlertsSLADashboardListView2_interactiveListTable"
    And I click button with label: "Recalculate SLA and Due Date"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    When I enter value: "<newSlaTableValue>" to filter field: "SLA"
    Then I see value: "<newSlaTableValue>" in field: " SLA_DESCRIPTION" in the table
    # Alerts SLA Dashboard
    When I click element by id: "DNB_Alerts_SLA_Dashboard_buttonSectionDNB_Button_BackToAlertsSLADashboard0_spanicon"
    And I open section with text: "Alert Attributes" if it is not opened
    And I enter value: "CDD%" to text field: "ALERT_IDENTIFIER"
    And I click second search button on SLA Dashboard Page
    Then I see value: "<newSlaTableValue>" in field: "dc-table-column" in the table
    And I logout from application

    Examples:
      | orgUnit   | typeSubType               | newSlaTableValue | detectionScenario |
      | Norway PB | CDD - Customer Acceptance | 3 calendar days  | PEP               |

  @DNBPLATMIG-5381_4
  Scenario Outline: Editing scenario (Mass Action)
    When I enter value: "<orgUnit>" to filter field: "Org Unit Code"
    And I enter value: "<typeSubType>" to filter field: "Type/Sub-Type"
    And I click on select check box in row: "1" in section name: "Matching WLM/CDD Scenarios SLA"
    And I click button with label: "Edit Scenario"
    And I enter value: "<newSla>" to text field: "M_SLA_DAYS" in popup section
    And I select value: "<typeDays>" from dropdown list with name: "M_WORKING_DAYS" in popup section
    And I click button with label: "Save" in popup section
    And I clear filters on interactive section
    Then I see value: "<newSlaValueTable>" in field: "SLA_DESCRIPTION" in the table
    When I click button with label: "Audit Log"
    And I select value: "<action>" from dropdown list with name: "ACTION"
    And I click button with label: "Submit"
    Then I see value: "<action>" in field: "cell_DNB_WLM_CDD_Scenarios_SLA_AuditLog_TypeAction" in the table
    And I see value: "Scenario <checkReason> with domain <typeSubTypeAbb> and org unit <orgUnit> was updated." in field: "cell_DNB_WLM_CDD_Scenarios_SLA_AuditLog_Comment" in the table
    And I logout from application

    Examples:
      | orgUnit | newSla | typeDays    | checkReason | typeSubTypeAbb | newSlaValueTable | typeSubType               | action                      |
      | SMNO    | 5      | Working Day | PEP_OTHER   | CDD            | 5 working days   | CDD - Customer Acceptance | Edit Scenario (Mass Action) |

  @DNBPLATMIG-5381_4
  Scenario Outline: Recalculating SLA after edit
    # View: Alerts List
    When I click element by id: "DNB_Alerts_SLA_Dashboard_buttonSectionDNB_Alerts_SLA_Dashboard_AlertsListButton40_spanicon"
    And I enter value: "<typeSubType>" to filter field: "Type/Sub-Type"
    And I enter value: "<orgUnit>" to filter field: "Organization Unit"
    And I click on checkbox with name: "allbox_DNB_AlertsSLADashboardListView2_interactiveListTable"
    And I click button with label: "Recalculate SLA and Due Date"
    Then I see success containing message: "CFG-20009 - Workflow action completed."
    When I enter value: "<newSlaTableValue>" to filter field: "SLA"
    Then I see value: "<newSlaTableValue>" in field: " SLA_DESCRIPTION" in the table
    # Alerts SLA Dashboard
    When I click element by id: "DNB_Alerts_SLA_Dashboard_buttonSectionDNB_Button_BackToAlertsSLADashboard0_spanicon"
    And I open section with text: "Alert Attributes" if it is not opened
    And I click second search button on SLA Dashboard Page
    Then I see value: "<newSlaTableValue>" in field: "dc-table-column" in the table
    And I logout from application

    Examples:
      | orgUnit    | typeSubType               | newSlaTableValue |
      | Norway SME | CDD - Customer Acceptance | 5 working days   |