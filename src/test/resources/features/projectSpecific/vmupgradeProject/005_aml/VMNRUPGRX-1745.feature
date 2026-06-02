#mvn clean verify -Dcucumber.filter.\tags="@VMNRUPGRX-1745" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-1745
@aml_regression
@aml_regression_set_01
@full_regression

Feature: [VMNRUPGRX-1745] Alert with Closed Suspicious / Non-suspicious status >> Reopen >> In Reason drop-down LOV’s are missing

  Background: Check if Reason drop-down LOV’s are missing for an alert with Closed Suspicious / Non-suspicious status
    Given I open NetReveal Environment

  Scenario Outline:
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                     |
      | Date From       | 01/01/2000                |
      | Active/Inactive | Inactive                  |
      | Type/Sub-Type   | AML - Suspicious Activity |
      | Status          | Closed Suspicious         |
      | Alert Source    | SM                        |
    And I wait here for: "5" seconds
    Then I see at least: "1" rows in All Alerts section
    And I scroll to element with id: "VMEIM_AlertsSearchResults_interactiveListTable"
    When I select the first available alert on All Alerts Page
    And I click button with label: "AML__uReopenAlert(ClosedSusp)_v32"
    And I select value: "Justification Received" from dropdown list with name: "REASON_CODE"
    And I select value: "Other" from dropdown list with name: "REASON_CODE"
    And I select value: "Oversight" from dropdown list with name: "REASON_CODE"
    And I select value: "QA Remedial Action" from dropdown list with name: "REASON_CODE"
    And I select value: "Received Information" from dropdown list with name: "REASON_CODE"
    And I enter value: "testtest" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I assert that Alert status is "Triage"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                     |
      | Date From       | 01/01/2000                |
      | Active/Inactive | Inactive                  |
      | Type/Sub-Type   | AML - Suspicious Activity |
      | Status          | Closed Non Suspicious     |
      | Alert Source    | SM                        |
    And I wait here for: "5" seconds
    Then I see at least: "1" rows in All Alerts section
    And I see section with name: "Matching Alerts"
    When I scroll to element with id: "VMEIM_AlertsSearchResults_interactiveListTable"
    And I select the first available alert on All Alerts Page
    And I click button with label: "AML__uReopenAlert(ClosedNonSusp)_v32"
    And I select value: "Justification Received" from dropdown list with name: "REASON_CODE"
    And I select value: "Other" from dropdown list with name: "REASON_CODE"
    And I select value: "Oversight" from dropdown list with name: "REASON_CODE"
    And I select value: "QA Remedial Action" from dropdown list with name: "REASON_CODE"
    And I select value: "Received Information" from dropdown list with name: "REASON_CODE"
    And I enter value: "testtest" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I assert that Alert status is "Triage"
    And I logout

    Examples:
      | user  |
      | admin |

