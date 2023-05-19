#mvn clean verify -Dcucumber.filter.tags="@03_AssignAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Cdd
@CddCustomers
@03_AssignAlert
@AssignAlert
@TESTAUTOAI-577
@OOTB_CDD

Feature: CDD - 003 - Customer - Assign alert to user

  Background:
    Given I open NetReveal Environment

  Scenario Outline: CDD - 003 - User can assign alert to himself
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that I am on the Watch List Manager screen on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2020 |
      | Active/Inactive      | Active     |
      | Status               | New        |
      | Type/Subtype         | CDD        |
    And I click on Assign To Me link on the All Alerts Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    When I select Audit button on the CDD Alert Details screen
    Then I assert that Audit log contains the following data on the Alert Details Page:
      | Action | Status Before | Status After        | Reason                    |
      | Assign | New           | Under Investigation | Alert Ready For Treatment |
    And I logout from application

    Examples:
      | user  |
      | admin |

  @AssignAlert-01
    @003-01
  Scenario Outline: CDD - 003-1 - User can assign alert to another user

    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that I am on the Watch List Manager screen on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2020 |
      | Active/Inactive      | Active     |
      | Status               | New        |
      | Type/Subtype         | CDD        |
    And I select the first not assigned alert on All Alert Page
    And I select key action "Assign" on Alert Details Page
    Then I assert that the title of the page contains: "Search EIM User"
    When I search and select for "wlm investigator" user in group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    When I select Audit button on the CDD Alert Details screen
    Then I assert that Audit log contains the following data on the Alert Details Page:
      | Action | Status Before | Status After        | Reason                    |
      | Assign | New           | Under Investigation | Alert Ready For Treatment |
    And I logout from application

    Examples:
      | user  |
      | admin |


  @AssignAlert-02
    @003-02
  Scenario Outline: CDD - 003-2 - User can assign alert using Assign (Mass Action)

    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that I am on the Watch List Manager screen on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2020 |
      | Active/Inactive      | Active     |
      | Status               | New        |
      | Type/Subtype         | CDD        |
    When I select first alert checkbox on All Alerts Page
    And I assign alert to "wlm investigator" using Mass Action Assign on All Alerts Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I select the first not locked alert on All Alerts Page
    When I select Audit button on the CDD Alert Details screen
    Then I assert that Audit log contains the following data on the Alert Details Page:
      | Action | Status Before | Status After        | Reason                    |
      | Assign | New           | Under Investigation | Alert Ready For Treatment |
    And I logout from application

    Examples:
      | user  |
      | admin |