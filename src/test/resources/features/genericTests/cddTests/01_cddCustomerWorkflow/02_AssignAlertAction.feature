#mvn clean verify -Dcucumber.filter.tags="@02_AssignAlertAction" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Cdd
@CddCustomers
@02_AssignAlertAction
@AssignAlertAction
@TESTAUTOAI_577
@OOTB_CDD

Feature: CDD - 002 - Customer - Assign alert to user

  Background:
    Given I open NetReveal Environment

  Scenario Outline: CDD - 002 - User can assign the CDD Alert to another user
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that I am on the "Generic" screen on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field                | value               |
      | Created Between/From | 01/01/2020          |
      | Type/Sub-Type        | CDD - ODD           |
    And I enter value: "Under Investigation" to text field with title: "Status"
    And I select the first not locked not assigned alert on All Alert Page
    And I select key action "Assign" on CDD Alert Details Page
    Then I assert that the title of the page contains: "Search EIM User"
    When I search and select for "Cdd investigator*" user in group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert is assigned to user "Cdd Investigator Cdd Investigator" on Alert Details Page
    When I select Audit button on the CDD Alert Details screen
    Then I assert that Audit log contains the following data on the Alert Details Page:
      | Action | Status Before        | Status After        | Reason                    |
      | Assign | Under Investigation  | Under Investigation | Case Officer Absent       |

    Examples:
      | user  |
      | admin |