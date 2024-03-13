@all
@common
@P2
@Common_AmlSlaDashboardModifications
@Common_AmlSlaDashboardModificationsTest3

Feature: [DNBPLATMIG-5381] AML SLA Dashboard modifications Test 3

  Background:
    Given I open environment
    And I log into application by login: "dnb_aml_analyst" and password: "Password1"
    And I select menu option: "Dashboards->Alerts dashboards->SLA Dashboard" to call screen
    # WLM/CDD Scenarios SLA link
    And I click element by id: "DNB_Alerts_SLA_Dashboard_buttonSectionDNB_WLM_CDD_ScenariosSLA20_spanicon"

  @DNBPLATMIG-5381_3
  Scenario Outline: Adding exemplary WLM scenario - <checkReason>
    When I click arrow icon button with hint: "Add New Scenario" and choose text link: "<textLink>"
    And I select value: "<checkReason>" from dropdown list with name: "V_CHECK_REASON" in popup section
    And I select value: "<typeSubtype>" from dropdown list with name: "V_DOMAIN_CODE" in popup section
    And I enter value: "<sla>" to text field: "V_SLA_DAYS" in popup section
    And I select value: "<orgUnit>" from tokenized list with name: "DNB_WLM_CDD_Scenarios_SLA_AddOrgunitCode_tokenised_dropdown_DNB_WLM_CDD_Scenarios_SLA_AddNewScenario_select_tokenised_chosen" in popup section
    And I click button with label: "Add Scenario" in popup section
    And I select value: "<checkReason>" from tokenized list with name: "DNB_WLM_CDD_Scenarios_SLA_Code_tokenised_dropdown_DNB_WLM_CDD_Scenarios_SLA_SearchForConditions_select_tokenised_chosen"
    And I click button with label: "Submit"
    Then I see value: "<checkReason>" in field: "CHECK_REASON" in the table
    And I see value: "<sla>" in field: "SLA_DESCRIPTION" in the table
    And I see value: "<typeSubtype>" in field: "DOMAIN_ID" in the table
    When I click button with label: "Audit Log"
    Then I see value: "Add Scenario (Mass Action)" in field: "cell_DNB_WLM_CDD_Scenarios_SLA_AuditLog_TypeAction" in the table
    And I see value: "New Scenario <checkReason> with domain <typeSubTypeAbb> and org unit <orgUnit> was added." in field: "cell_DNB_WLM_CDD_Scenarios_SLA_AuditLog_Comment" in the table
    And I logout from application

    Examples:
      | textLink     | checkReason | typeSubtype    | sla | orgUnit | typeSubTypeAbb |
      | WLM Scenario | SANCTIONS   | WLM - Employee | 9   | AMNO    | WLM_EMP        |
      | WLM Scenario | PEP         | WLM - Employee | 11  | AMNO    | WLM_EMP        |
      | WLM Scenario | SELFPEP     | WLM - Employee | 12  | AMNO    | WLM_EMP        |

  @DNBPLATMIG-5381_3
  Scenario Outline: Adding exemplary CDD scenario
    When I click arrow icon button with hint: "Add New Scenario" and choose text link: "<textLink>"
    And I select value: "<typeSubtype>" from dropdown list with name: "V_DOMAIN_CODE" in popup section
    And I enter value: "<sla>" to text field: "V_SLA_DAYS" in popup section
    And I select value: "<orgUnit>" from tokenized list with name: "DNB_WLM_CDD_Scenarios_SLA_AddOrgunitCode_1_tokenised_dropdown_DNB_WLM_CDD_Scenarios_SLA_AddNewCDDScenario_select_tokenised_chosen" in popup section
    And I click button with label: "Add Scenario" in popup section
    Then I see value: "<sla>" in field: "SLA_DESCRIPTION" in the table
    And I see value: "<typeSubtype>" in field: "DOMAIN_ID" in the table
    When I click button with label: "Audit Log"
    Then I see value: "Add Scenario (Mass Action)" in field: "cell_DNB_WLM_CDD_Scenarios_SLA_AuditLog_TypeAction" in the table
    And I see value: "New Scenario PEP_OTHER with domain CDD and org unit <orgUnit> was added." in field: "cell_DNB_WLM_CDD_Scenarios_SLA_AuditLog_Comment" in the table
    And I logout from application

    Examples:
      | textLink     | typeSubtype               | sla | orgUnit |
      | CDD Scenario | CDD - Customer Acceptance | 11  | AMNO    |

  @DNBPLATMIG-5381_3
  Scenario Outline: Editing scenario (Mass Action)
    When I enter value: "<orgUnit>" to filter field: "Org Unit Code"
    And I enter value: "<oldSla>" to filter field: "SLA"
    And I click on select check box in row: "1" in section name: "Matching WLM/CDD Scenarios SLA"
    And I click button with label: "Edit Scenario"
    And I enter value: "<newSla>" to text field: "M_SLA_DAYS" in popup section
    And I select value: "<typeDays>" from dropdown list with name: "M_WORKING_DAYS" in popup section
    And I click button with label: "Save" in popup section
    And I clear filters on interactive section
    Then I see value: "<newSlaValueTable>" in field: "SLA_DESCRIPTION" in the table
    When I click button with label: "Audit Log"
    Then I see value: "Edit Scenario (Mass Action)" in field: "cell_DNB_WLM_CDD_Scenarios_SLA_AuditLog_TypeAction" in the table
    And I see value: "Scenario <checkReason> with domain <typeSubTypeAbb> and org unit <orgUnit> was updated." in field: "cell_DNB_WLM_CDD_Scenarios_SLA_AuditLog_Comment" in the table
    And I logout from application

    Examples:
      | orgUnit | oldSla | newSla | typeDays     | checkReason | typeSubTypeAbb | newSlaValueTable |
      | AMNO    | 9      | 20     | Calendar Day | SANCTIONS   | WLM_EMP        | 20 calendar days |

  @DNBPLATMIG-5381_3
  Scenario Outline: Deleting scenario
    When I enter value: "<orgUnit>" to filter field: "Org Unit Code"
    And I click on checkbox with name: "allbox_DNB_WLM_CDD_Scenarios_SLA_MatchingConditions_interactiveListTable"
    And I click button with label: "Delete Scenario"
    Then I click button with label: "Delete SLA scenario" in popup section
    And I see success containing message: "CFG-20009 - Workflow action completed."
    When I clear filters on interactive section
    Then I do not see value: "<orgUnit>" in field: "ORGUNIT_CODE"
    When I click button with label: "Audit Log"
    And I select value: "Delete Scenario (Mass Action)" from dropdown list with name: "ACTION"
    And I click button with label: "Submit"
    # All created scenarios
    Then I see at least: "4" rows in section name: "Audit Log"
    And I see value: "Delete Scenario (Mass Action)" in field: "cell_DNB_WLM_CDD_Scenarios_SLA_AuditLog_TypeAction" in the table
    And I see value: "Scenario PEP_OTHER with domain CDD and org unit <orgUnit> was deleted." in field: "cell_DNB_WLM_CDD_Scenarios_SLA_AuditLog_Comment" in the table
    And I logout from application

    Examples:
      | orgUnit |
      | AMNO    |

  @DNBPLATMIG-5381_3
  Scenario Outline: Checking SLA of CDD alert
    When I go to Alert with id: "<alertID>" relating customerId: "<custID>" with view: "Generic"
    And I click on tab with label: "Alert Management"
    And I store value in field: "ALERT_IDENTIFIER"
    Then I see value: "" in date field: "DUE_TIMESTAMP"
    When I select menu option: "Dashboards->Alerts dashboards->SLA Dashboard" to call screen
    And I open section with text: "Alert Attributes" if it is not opened
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click second search button on SLA Dashboard Page
    Then I see value: "<sla>" in field: "dc-table-column" in the table
    And I see value: "" in field: "dc-table-column" in the table
    And I logout from application

    Examples:
      | custID | alertID | sla           |
      | 121215 | CDD*    | Not specified |

  @DNBPLATMIG-5381_3
  Scenario Outline: Checking SLA of WLM Alert
    When I go to Alert with id: "<alertID>" relating customerId: "<custID>" with view: "Generic"
    And I click on tab with label: "Alert Management"
    And I store value in field: "ALERT_IDENTIFIER"
    Then I assert that alert has correct sla equal to: "1" based on Created on date and due date on WLM Sanctions and Pep details Page
    When I select menu option: "Dashboards->Alerts dashboards->SLA Dashboard" to call screen
    # View: Alert Lists
    And I click element by id: "DNB_Alerts_SLA_Dashboard_buttonSectionDNB_Alerts_SLA_Dashboard_AlertsListButton40_spanicon"
    And I open section with text: "Alert Attributes" if it is not opened
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    Then I see value: "<sla>" in field: " SLA_DESCRIPTION" in the table
    And I assert that sla due date is actually: "1" working days
    And I logout from application

    Examples:
      | custID | alertID | sla           |
      | 121215 | WCR*    | 1 working day |

  @DNBPLATMIG-5381_3
  Scenario Outline: Editing scenario (Bubble)
    When I enter value: "<checkReason>" to filter field: "Check Reason"
    And I enter value: "<typeSubType>" to filter field: "Type/Sub-Type"
    And I click icon button with hint: "Edit scenario", in row: "1" in field " EDIT_SCENARIO" in section name: "Matching WLM/CDD Scenarios SLA"
    And I enter value: "<newSla>" to text field: "E_SLA_DAYS" in popup section
    And I select value: "<typeDays>" from dropdown list with name: "E_WORKING_DAYS" in popup section
    And I click button with label: "Save" in popup section
    Then I see value: "<newSlaTableValue>" in field: "SLA_DESCRIPTION" in the table
    When I click button with label: "Audit Log"
    Then I see value: "Edit Scenario" in field: "cell_DNB_WLM_CDD_Scenarios_SLA_AuditLog_TypeAction" in the table
    And I see value: "Scenario <checkReason> with domain <typeSubTypeAbb> and org unit <orgUnit> was updated." in field: "cell_DNB_WLM_CDD_Scenarios_SLA_AuditLog_Comment" in the table
    And I logout from application

    Examples:
      | orgUnit | newSla | typeDays     | checkReason | typeSubTypeAbb | typeSubType           | newSlaTableValue |
      | SHA     | 1      | Calendar Day | SANCTIONS   | WLM_PEP        | WLM - Sanctions & PEP | 1 calendar day   |

    # TODO Export to CSV

  @DNBPLATMIG-5381_3
  Scenario Outline: Recalculating SLA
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
    And I enter value: "WCB*" to text field: "ALERT_IDENTIFIER"
    And I click second search button on SLA Dashboard Page
    Then I see value: "<newSlaTableValue>" in field: "dc-table-column" in the table
    And I logout from application

    Examples:
      | orgUnit   | typeSubType           | newSlaTableValue |
      | Norway PB | WLM - Sanctions & PEP | 1 calendar day   |