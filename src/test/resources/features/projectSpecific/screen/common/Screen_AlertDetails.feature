@all
@screen
@P2
@CaseDetailsScreen
Feature: Screen Common - Alert Details

  Background:
    Given I open environment

  @DNBPLATMIG-3341
  Scenario Outline: [AC S7][INTERNAL][DNBPLATMIG-3341] Read Only Alert user is able to see user name in fields: Assigned To, Last
  Updated By and Assigned By in Alert Management (AML)
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    And I create new Alert with alertDescription: "Test data", type: "<domain>", organizationUnit: "Norway Markets", score: "95"
    And I store value in field: "ALERT_IDENTIFIER"
    Then I logout from application
    When I log into application by login: "<user>" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    Then I see value: "Permission denied" in field: "fieldspan_AML__AssignedTo_RO_v32"
    And I see value: "Permission denied" in field: "fieldspan_AML__AlertLastUpdatedBy_RO_v32"
    And I see value: "Permission denied" in field: "fieldspan_AML__AssignedBy_RO_v32"
    And I logout from application
    Then I am on login page

    Examples:
      | domain                    | user         |
      | AML - Suspicious Activity | aml_readonly |
      | AML - Manual              | aml_readonly |

  @DNBPLATMIG-3341
  Scenario: [AC S7][INTERNAL][DNBPLATMIG-3341] Read Only Alert user is able to see user name in fields: Assigned To, Last Updated By
  and Assigned By in Alert Management (ODD)
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    And I create new ODD Alert with alertDescription: "Test data", organizationUnit: "Norway Markets", score: "95"
    And I store value in field: "ALERT_IDENTIFIER"
    Then I logout from application
    When I log into application by login: "testuser_oddreadonly" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I click button with label: "Clear"
    And I select current date to
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click on tab with label: "Alert Management"
    Then I see value: "Permission denied" in field: "fieldspan_EIM_SMPrintSummaryAssignedTo"
    And I see value: "Permission denied" in field: "fieldspan_CDD_LastUpdatedBy"
    And I see value: "Permission denied" in field: "fieldspan_EIM_SMAlertSummaryAssignedBy"
    And I logout from application

  @DNBPLATMIG-3341
  Scenario: [AC S7][INTERNAL][DNBPLATMIG-3341] Read Only Alert user is able to see user name in fields: Assigned To, Last Updated By and
  Assigned By in Alert Management (CDD)
    When I log into application by login: "cdd_readonly" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I click button with label: "Clear"
    And I enter value: "* " to text field: "ALERT_IDENTIFIER"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "CDD - Customer Acceptance" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click element with label: "Alert Management"
    Then I see value: "Permission denied" in field: "fieldspan_EIM_SMPrintSummaryAssignedTo "
    And I see value: "Permission denied" in field: "fieldspan_CDD_LastUpdatedBy"
    And I see value: "Permission denied" in field: "fieldspan_EIM_SMAlertSummaryAssignedBy"
    #When I run test for following jira stories: "DNBPLATMIG-3760"
    #And I see value: "Permission denied" in field: "ASSIGNED_TO" in row: "1" in section name: "All Alerts"
    #Then I clear step specific jiras
    And I logout from application

  @DNBPLATMIG-3341
  Scenario: [AC S7][INTERNAL][DNBPLATMIG-3341] Read Only Alert user is able to see user name in fields: Assigned To, Last Updated By and
  Assigned By in Alert Management (WLM)
    When I log into application by login: "testuser_wlm_readonly" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I enter value: "* " to text field: "ALERT_IDENTIFIER"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click element with label: "Alert Management"
    Then I see value: "Permission denied" in field: "fieldspan_WLM_assignedToName_v47"
    And I see value: "Permission denied" in field: "fieldspan_WLM_assignedBy_Name_v47"
    And I see value: "Permission denied" in field: "fieldspan_WLM_Alert_LastUpdatedBy_v47"
    And I logout from application
