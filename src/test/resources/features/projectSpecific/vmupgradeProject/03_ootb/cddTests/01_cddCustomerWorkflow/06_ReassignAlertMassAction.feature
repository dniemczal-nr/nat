#mvn clean verify -Dcucumber.filter.tags="@06_ReassignAlertMassAction" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Cdd
@CddCustomers
@06_ReassignAlertMassAction
@ReassignAlertMassAction
@TESTAUTOAI_577
@OOTB_CDD


@VM_cddTests_zn

Feature: CDD - 006 - Customer - Reassign alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: CDD - 006 - User can Reassign the CDD Alert (Mass Action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that I am on the "Generic" screen on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field                | value               |
      | Created Between/From | 01/01/2020          |
      | Active/Inactive      | Active              |
      | Type/Sub-Type        | CDD - ODD           |
      | Status               | Under Investigation |
    Then I select first not locked Alert checkbox on All Alerts Page
    Then I assign alert to "Cdd Supervisor*" using Mass Action Assign on the CDD All Alerts Page
    And I add and save comment on the Reason and Comment page
    And I select the first not locked CDD Alert on the All Alerts Page
    When I select Audit button on the CDD Alert Details screen
    Then I assert that Audit log contains the following data on the Alert Details Page:
      | Action               | Status Before       | Status After        | Reason                    |
      | Assign (Mass Action) | Under Investigation | Under Investigation | Alert Ready For Treatment |

    Examples:
      | user  |
      | admin |