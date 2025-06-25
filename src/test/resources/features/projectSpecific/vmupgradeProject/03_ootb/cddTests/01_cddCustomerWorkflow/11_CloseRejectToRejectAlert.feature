#mvn clean verify -Dcucumber.filter.tags="11_CloseRejectToReject" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Cdd
@CddCustomers
@11_CloseRejectToReject
@CloseRejectRecommendToReject
@TESTAUTOAI_577
@OOTB_CDD

@VM_cddTests_zn

Feature: CDD - 011 - Customer - Close Reject the CDD Alert with Recommended To Reject status

  Background:
    Given I open NetReveal Environment

  Scenario Outline: CDD - 011 - User can Close Reject the CDD Alert with Recommended To Reject status
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that I am on the "Generic" screen on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field                | value               |
      | Created Between/From | 01/01/2020          |
      | Active/Inactive      | Active              |
      | Type/Sub-Type        | CDD - ODD           |
      | Status               | Recommend to Reject |
    And I select the first not locked alert on All Alerts Page
    When I select key action "Close Reject" on CDD Alert Details Page
    Then I add and save comment on the Reason and Comment page staying on the current Alert
    Then I assert that Workflow completion success message is visible on Alert Details Page
    When I select Audit button on the CDD Alert Details screen
    Then I assert that Audit log contains the following data on the Alert Details Page:
      | Action       | Status Before       | Status After      | Reason          |
      | Close Reject | Recommend to Reject | Closed - Rejected | Hit on PEP list |

    Examples:
      | user  |
      | admin |