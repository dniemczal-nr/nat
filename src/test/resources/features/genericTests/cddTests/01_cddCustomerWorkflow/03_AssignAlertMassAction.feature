#mvn clean verify -Dcucumber.filter.tags="@03_AssignAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Cdd
@CddCustomers
@03_AssignAlert
@AssignAlertMassAction
@TESTAUTOAI_577
@OOTB_CDD

Feature: CDD - 003 - Customer - Assign alert to user

  Background:
    Given I open NetReveal Environment

  Scenario Outline: CDD - 003 - User can assign the CDD Alert using Assign (Mass Action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that I am on the Watch List Manager screen on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2020 |
      | Active/Inactive      | Active     |
      | Status               | New        |
      | Type/Sub-Type        | CDD - ODD  |
    When I will remember First Available Alert Id on All Alerts Page
    And I select first checkbox on CDD All Alerts Page
    And I assign alert to "Cdd Investigator*" using Mass Action Assign on the CDD All Alerts Page
    And I add and save comment on the Reason and Comment page
    When I am providing and submitting a search criteria on All Alerts:
      | field                | value               |
      | Created Between/From | 01/01/2020          |
      | Active/Inactive      |                     |
      | Status               |                     |
      | Type/Sub-Type        | CDD - ODD           |
    And I search remembered Alert on All Alerts Page
    And I select the first available alert on All Alerts Page
    When I select Audit button on the CDD Alert Details screen
    Then I assert that Audit log contains the following data on the Alert Details Page:
      | Action               | Status Before | Status After        | Reason                    |
      | Assign (Mass Action) | New           | Under Investigation | Alert Ready For Treatment |

    Examples:
      | user  |
      | admin |