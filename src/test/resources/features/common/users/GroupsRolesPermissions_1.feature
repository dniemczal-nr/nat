@ignore
@REVIEW_ME
@common
@P3
@GroupsRolesPermissions1
Feature: [BASE][P3] UserPermissions - PaymentGroupUser

  Background:
    Given I open environment

  @DNBPLATMIG-??
  Scenario: Test user creation
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Administration->Authentication->Create User" to call screen
    And I enter value: "at_test1_user" to text field: "LOGIN"
    And I enter value: "Password1" to text field: "PASSWORD"
    And I enter value: "Password1" to text field: "CONFIRM_PASSWORD"
    And I enter value: "tester_AT1" to text field: "FIRST_NAME"
    And I enter value: "DNB_test1" to text field: "LAST_NAME"
    And I click button with label: "Save"
    And I select menu option: "Logout" to call screen

  Scenario Outline: Grant role to user and confirm access to menu and submenu
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Administration->Authentication->Users" to call screen
    And I wait here for: "3" seconds
    And I enter value: "at_test1_" to text field with Id: "DNB_base_userSearchResults_interactiveListTable_DNB_base_Users_Login_RO_filterCell_0"
    And I click on link with text: "at_test1_user"
    And I click on tab with label: "Groups"
    And I clear group list with name: "LIST_TO"
    And I select values: "<GROUP_IN>" from multi-choice list with name: "LIST_FROM"
    And I click button to move from left to right
    And I click button with label: "Save"
    And I select menu option: "Logout" to call screen
    And I open environment
    And I log into application by login: "at_test1_user" and password: "Password1"
    And I follow the path and see screen title according to data table
      | PATH                                         | PAGE_TITLE                |
      | Group Work->All Alerts                       | EIM: Search Alerts        |
      | Group Work->All Cases                        | EIM: Search All Cases     |
      | Group Work->Transaction Worklist             | EIM: Transaction Worklist |
      | Back Office->Accounts                        | EIM: Search Acc           |
      | Back Office->Transactions                    | EIM: Search Trans         |
      | Back Office->Cards                           | EIM: Search C             |
      | My Work->My Tasks->Daily View                | EIM: My Tasks             |
      | Dashboards->Transaction Filtering MIS        | EIM: MIS Report           |
      | Dashboards->Transaction Filtering MIS Alerts | EIM: MIS Alerts           |
    And I select menu option: "Logout" to call screen
    Examples:
      | GROUP_IN                     |
      | Prg-NR_Norway_Payment-DNB    |
      | Prg-NR_UK_Payment-DNB        |
      | Prg-NR_Denmark_Payment-DNB   |
      | Prg-NR_Finland_Payment-DNB   |
      | Prg-NR_Germany_Payment-DNB   |
      | Prg-NR_Singapore_Payment-DNB |
      | Prg-NR_Sweden_Payment-DNB    |
      | Prg-NR_Shanghai_Payment-DNB  |
