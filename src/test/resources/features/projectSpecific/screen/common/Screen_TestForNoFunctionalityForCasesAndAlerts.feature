@all
@screen
@P1
@Screen_TestForNoFunctionality

Feature: [SCREEN][P1][DNBPLATMIG-2040][DNBPLATMIG-2038][DNBPLATMIG-2146] Test for no functionality for Cases and Alerts

  Background:
    Given I open environment

  @DNBPLATMIG-2040
  Scenario Outline: Validation of presence elements in <menuOption> for <user>
    When I log into application by login: "<user>" and password: "<password>"
    And I select menu option: "<menuOption>" to call screen
    Then I do not see icon button with hint: "<iconBtn1>"
    And I do not see icon button with hint: "<iconBtn2>"

    Examples:
      | user                      | password  | menuOption                       | iconBtn1                                         | iconBtn2                                |
      | testuser_wlmbatchreadonly | Password1 | Back Office->Subjects->Customers | Link customer(s) to an existing case             | Create Alert on selected customer(s)    |
      | testuser_wlmbatchreadonly | Password1 | Back Office->Accounts            | Link selected Account(s) to an existing case     | Create Alert on selected account(s)     |
      | cdd_readonly              | Password1 | Back Office->Transactions        | Link selected Transaction(s) to an existing case | Create Alert on selected Transaction(s) |
      | cdd_readonly              | Password1 | Back Office->Cards               | Link selected cards(s) to an existing case       | Create Alert on selected cards(s)       |
      | testuser_casereadonly     | Password1 | Back Office->Subjects->Customers | Link customer(s) to an existing case             | Create Alert on selected customer(s)    |
      | testuser_casereadonly     | Password1 | Back Office->Cards               | Link selected cards(s) to an existing case       | Create Alert on selected cards(s)       |