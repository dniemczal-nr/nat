#mvn clean verify -Dcucumber.filter.tags="@09_CloseAcceptDpa" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Dpa_closing
@09_CloseAcceptDpa
@CloseAcceptRecommendToAcceptDpa

Feature: CDD - 009 - Customer - Close Accept the CDD Alert with Recommended To Accept status

  Background:
    Given I open NetReveal Environment

  Scenario Outline: CDD - 009 - User can Close Accept the CDD Alert with Recommended To Accept status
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
    And I get Alert ID from main content on Alert Details Page
    And I select key action "Close Accept" on CDD Alert Details Page
    Then I add and save comment on the Reason and Comment page staying on the current Alert
    Then I assert that Workflow completion success message is visible on Alert Details Page
    When I select Audit button on the CDD Alert Details screen
    Then I assert that Audit log contains the following data on the Alert Details Page:
      | Action       | Status Before       | Status After      | Reason            |
      | Close Accept | Recommend to Accept | Closed - Accepted | Client identified |
    When I change ww_latest_action_timestamp for closed alert for dpa purposes and set year <year>

    Examples:
      | user  | year |
      | admin | 2010 |
      #| admin | 2023 | TO DO