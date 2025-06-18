#mvn clean verify -Dcucumber.filter.tags="@13_ReworkToAcceptAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Cdd
@CddCustomers
@13_ReworkToAcceptAlert
@ReworkRecommendToAccept
@TESTAUTOAI_577
@OOTB_CDD

@VM_cddTests_zn

Feature: CDD - 013 - Customer - Re-work the CDD Alert with Recommended To Accept status

  Background:
    Given I open NetReveal Environment

  Scenario Outline: CDD - 013 - Customer - User can rework the CDD Alert with Recommended To Accept status
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that I am on the "Generic" screen on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field                | value               |
      | Created Between/From | 01/01/2020          |
      | Active/Inactive      | Active              |
      | Type/Sub-Type        | CDD - ODD           |
      | Status               | Recommend to Accept |
    And I select the first not locked alert on All Alerts Page
    When I select key action "Rework" on CDD Alert Details Page
    And I add and save comment on the Reason and Comment page
    When I select Audit button on the CDD Alert Details screen
    Then I assert that Audit log contains the following data on the Alert Details Page:
      | Action | Status Before       | Status After        | Reason                            |
      | Rework | Recommend to Accept | Under Investigation | Additional investigation required |

    Examples:
      | user  |
      | admin |