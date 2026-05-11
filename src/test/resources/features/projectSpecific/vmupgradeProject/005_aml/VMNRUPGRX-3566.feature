#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-3566" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3566
@aml_regression
@aml_regression_set_02
@full_regression

Feature: [VMNRUPGRX-3566] - When clicked on unlink key action for Linked status alert, the audit log is not updating properly

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify Audit Log Entry at Alert Details for Linked status alert - Alert Source Manual
    When I wait here for: "3" seconds
    And I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field                | value                     |
      | Created Between/From | 01/01/2015                |
      | Alert Source         | MANUAL                    |
      | Active/Inactive      | Active                    |
      | Status               | Linked                    |
      | Type/Subtype         | AML - Suspicious Activity |
    And I wait for end of the processing
    And I scroll to element with id: "VMEIM_AlertsSearchResults_interactiveListTable"
    And I select the first available alert on All Alerts Page
    And I select key action type: "Unlink"
    And I enter value: "NAT - QA Review ABTest" to text field: "COMMENT"
    And I click button with label: "Save"
    And I click button with label: "Audit"
    And I get table with name "EIM_AuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field  | value  |
      | Action | Unlink |
    And I logout
    And I wait here for: "3" seconds

    Examples:
      | user                |
      | test_lpe_inv        |

  Scenario Outline: Verify Audit Log Entry at Alert Details for Linked status alert - Alert Source Scenario Manager
    When I wait here for: "3" seconds
    And I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field                | value                     |
      | Created Between/From | 01/01/2015                |
      | Alert Source         | SM                        |
      | Active/Inactive      | Active                    |
      | Status               | Linked                    |
      | Type/Subtype         | AML - Suspicious Activity |
    And I wait for end of the processing
    And I scroll to element with id: "VMEIM_AlertsSearchResults_interactiveListTable"
    And I select the first available alert on All Alerts Page
    And I select key action type: "Unlink"
    And I enter value: "NAT - QA Review ABTest" to text field: "COMMENT"
    And I click button with label: "Save"
    And I click button with label: "Audit"
    And I get table with name "EIM_AuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field  | value  |
      | Action | Unlink |

    Examples:
      | user                |
      | test_lpe_inv        |
