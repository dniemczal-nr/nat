#mvn clean verify -Dcucumber.filter.\tags="@VMNRUPGRX-2416" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-2416
@aml_regression
@aml_regression_set_01
@full_regression

Feature: [VMNRUPGRX-2416] Alert Type changes from an automated scenario manager alert to a manual alert after performing the Refer action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if Alert Type changes from an automated scenario manager alert to a manual alert after performing the Refer action - Automated Alerts
    When I log into NetReveal as "<user>"
    And I wait here for: "2" seconds
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field                | value                     |
      | Created Between/From | 01/01/2015                |
      | Active/Inactive      | Active                    |
      | Status               | Triage                    |
      | Type/Sub-Type        | AML - Suspicious Activity |
      | Alert Source         | SM                        |
    And I will remember First Available Alert Id on All Alerts Page
    And I scroll to element with id: "VMEIM_AlertsSearchResults_interactiveListTable"
    And I select the first available alert on All Alerts Page
    And I hove over Key Actions button
    And I click button with label: "VM_AML__uReferred"
    And I select a random value from the dropdown with id "EIM_ReasonAndCommentEdit__REASON_CODE"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter the remembered alertId into the field with xpath "//*[@id='VMEIM_AlertsSearch__VMEIM_SearchAlertId']"
    And I enter value: "01/01/2015" to text field with Id: "VMEIM_AlertsSearch__VMEIM_SearchAlertCreatedBetween__FROM"
    And I click button with label: "Search"
    Then I see at least: "1" rows in All Alerts section
    When I select the first available alert on All Alerts Page
    And I hove over Key Actions button
    And I click button with label: "VM_AML__uTriageReferred"
    And I select a random value from the dropdown with id "EIM_ReasonAndCommentEdit__REASON_CODE"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I logout
    And I wait here for: "3" seconds

    Examples:
      | user          |
      | test_lpe_supr |

  Scenario Outline: Check if Alert Type changes from an automated scenario manager alert to a manual alert after performing the Refer action - Manual Alerts
    When I wait here for: "3" seconds
    And I log into NetReveal as "<user>"
    And I wait here for: "3" seconds
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field                | value                     |
      | Created Between/From | 01/01/2015                |
      | Active/Inactive      | Active                    |
      | Status               | Triage                    |
      | Type/Sub-Type        | AML - Suspicious Activity |
      | Alert Source         | MANUAL                    |
    And I will remember First Available Alert Id on All Alerts Page
    And I scroll to element with id: "VMEIM_AlertsSearchResults_interactiveListTable"
    And I select the first available alert on All Alerts Page
    And I hove over Key Actions button
    And I click button with label: "VM_AML__uReferred"
    And I select a random value from the dropdown with id "EIM_ReasonAndCommentEdit__REASON_CODE"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I assert that I can see any element with the following texts
      | Manual Alert Details |
    When I hove over Key Actions button
    And I click button with label: "VM_AML__uTriageReferred"
    And I select a random value from the dropdown with id "EIM_ReasonAndCommentEdit__REASON_CODE"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click button with label: "Save"
    Then I should see message: "CFG-20009 - Workflow action completed."
    And I logout

    Examples:
      | user          |
      | test_lpe_supr |
