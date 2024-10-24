#mvn clean verify -Dcucumber.filter.tags="@13_LinkAlertToNewCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
#@OOTB_WLM
@WlmAlerts
@WlmSanAndPep
@WlmSanAndPepAlerts
@13_WlmLinkAlertToNewCase

Feature: WLM - S&P - 013 - Alert - Link Alert to a New case action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Specified user can link alert to current reopened case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Type/Sub-Type   | Sanctions & PEP |
      | Date From       | 01/01/2000      |
      | Active/Inactive | Active          |
      | Status          | Reopened        |
    And I select the first not locked alert on All Alerts Page
    Then I assert that Alert status is "Reopened" on Alert Details Page
    When I select key action "Link to New Case" on Alert Details Page
    And I enter the comment on Action Comment Section and choosing checkbox "On RCA List" on Alert Details Page
    And I create a new WLM case with following data and save
      | field             | value              |
      | Name              | NewCaseName        |
      | Description       | NewCaseDescription |
      | Type/Sub-Type     | WLM                |
      | Organization Unit | Group              |
    Then I assert that Workflow completion success message is visible on Confirmation page

    Examples:
      | user  |
      | admin |