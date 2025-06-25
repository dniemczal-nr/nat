#mvn clean verify -Dcucumber.filter.tags="@04_EditAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Cdd
@CddCustomers
@04_EditAlert
@EditAlert
@TESTAUTOAI_577
@OOTB_CDD

@VM_cddTests_zn

Feature: CDD - 004 - Customer - Edit alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: CDD - 004 - User can edit the CDD alert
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
    And I select the first not locked CDD Alert on the All Alerts Page
    Then I navigate to Alert Management tab on Alert Details Page
    When I edit Alert "cdd alert due date" field on Alert Details Page
    And I select Audit button on the CDD Alert Details screen
    Then I assert that Audit log contains the following data on the Alert Details Page:
      | Action     | Status Before       | Status After        | Reason          |
      | Edit Alert | Under Investigation | Under Investigation | Update Required |

    Examples:
      | user  |
      | admin |