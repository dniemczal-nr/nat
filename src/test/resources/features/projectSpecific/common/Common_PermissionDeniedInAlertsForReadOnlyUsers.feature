@all
@common
@P2
@Common_PermissionDeniedInAlertsReadOnlyUsers

Feature: [Common][P2][DNBPLATMIG-3989] Common - Users with Read Only access to Alerts are able to see User Name in the "Last Updated By" field in "Other Details" in Group Work -> All Alerts.

  Background:
    Given I open environment
    
  @DNBPLATMIG-3989_1
  Scenario Outline: [AC S14] Read-Only users
    When I log into application by login: "<user>" and password: "<password>"
    And I change user: "<user>" settings if there is force change password screen
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "<view>"
    And I enter value: "* " to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I click icon button with hint: "Other Details"
    Then I see value: "Permission denied" in field: "pairRight fieldspan_EIM_AlertListOtherDetails_LastUpdatedBy" in popup section
    When I click icon button with hint: "Close" in popup section
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "<sectionName>"
    And I click on tab with part of label: "Alert Management" if it exists
    Then I see following values in field
      | VALUE             | FIELD NAME               |
      | Permission denied | <assignedToFieldName>    |
      | Permission denied | <lastUpdatedByFieldName> |
      | Permission denied | <assignedByFieldName>    |
    And I logout from application

    Examples:
      | user                  | password  | view               | sectionName         | assignedToFieldName                              | lastUpdatedByFieldName                             | assignedByFieldName                              |
      | aml_readonly          | Password1 | Generic            | Matching Alerts     | pairRight fieldspan_AML__AssignedTo_RO_v32       | pairRight fieldspan_AML__AlertLastUpdatedBy_RO_v32 | pairRight fieldspan_AML__AssignedBy_RO_v32       |
      | cdd_readonly          | Password1 | -                  | Matching Alerts     | pairRight fieldspan_EIM_SMPrintSummaryAssignedTo | pairRight fieldspan_CDD_LastUpdatedBy              | pairRight fieldspan_EIM_SMAlertSummaryAssignedBy |
      | testuser_oddreadonly  | Password1 | -                  | Matching Alerts     | pairRight fieldspan_EIM_SMPrintSummaryAssignedTo | pairRight fieldspan_CDD_LastUpdatedBy              | pairRight fieldspan_EIM_SMAlertSummaryAssignedBy |
      | testuser_wlm_readonly | Password1 | Generic            | Matching Alerts     | pairRight fieldspan_WLM_assignedToName_v47       | pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47    | pairRight fieldspan_WLM_assignedBy_Name_v47      |
      | testuser_wlm_readonly | Password1 | Watch List Manager | Matching WLM Alerts | pairRight fieldspan_WLM_assignedToName_v47       | pairRight fieldspan_WLM_Alert_LastUpdatedBy_v47    | pairRight fieldspan_WLM_assignedBy_Name_v47      |

  @DNBPLATMIG-3989_2
  Scenario: [AC S14] Standard users - user: admin
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I enter value: "* " to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I click icon button with hint: "Other Details"
    Then I see value: "admin lastname" in field: "pairRight fieldspan_EIM_AlertListOtherDetails_LastUpdatedBy" in popup section
    And I click icon button with hint: "Close" in popup section
    When I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click on tab with part of label: "Alert Management"
    Then I see following values in field
      | VALUE          | FIELD NAME                                         |
      | admin lastname | pairRight fieldspan_AML__AlertLastUpdatedBy_RO_v32 |
      | admin lastname | pairRight fieldspan_AML__AssignedBy_RO_v32         |
    And I logout from application