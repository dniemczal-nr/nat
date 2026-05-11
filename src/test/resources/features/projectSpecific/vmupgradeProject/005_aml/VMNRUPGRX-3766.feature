#mvn clean verify -Dcucumber.filter.\tags="@VMNRUPGRX-3766" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3766
@aml_regression
@aml_regression_set_03
@full_regression

Feature: [VMNRUPGRX-3766] Refer to Senior Colleague

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Refer to Senior Colleague
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I am providing and submitting a search criteria on Create Alert:
      | field             | value                     |
      | Assignment        | <user>                    |
      | Type/Sub-Type     | AML - Suspicious Activity |
      | Description       | VMNRUPGRX-3766                      |
      | Organization Unit | Virgin Money UK                    |
      | Score             | 55                        |
      | Due Date          | default                   |
    And I click element by id: "AML__uAssingAlert(Triage)"
    And I enter value: "*" to text field: "USER_NAME"
    And I click element by text: "Search"
    And I click element by text: "VM LPE Investigator Test"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click element by text: "Save"
    And I click element by id: "AML__PeopleAndDates_RO_v32"
    And I assert that Alert is assigned to user "VM LPE Investigator Test" on Alert Details Page
    And I assert that I can see any element with text "VM LPE Supervisor Test"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I am providing and submitting a search criteria on Create Alert:
      | field             | value                     |
      | Assignment        | <user>                    |
      | Type/Sub-Type     | AML - Suspicious Activity |
      | Description       | VMNRUPGRX-3766            |
      | Organization Unit | Virgin Money UK           |
      | Score             | 65                        |
      | Due Date          | default                   |
    And I assert that Alert is assigned to user "VM LPE Supervisor Test" on Alert Details Page
    And I assert that Alert is assigned by user "VM LPE Supervisor Test" on Alert Details Page
    #And I assert that I can see any element with text "VM LPE Supervisor Test"
    And I select key action "Refer to Senior Colleague" on AML Alert Details Page
    And I assert that Alert is assigned to user "VM LPE Supervisor Test" on Alert Details Page
    And I assert that Alert is assigned by user "VM LPE Supervisor Test" on Alert Details Page

    Examples:
      | user  |
      | test_lpe_supr |
