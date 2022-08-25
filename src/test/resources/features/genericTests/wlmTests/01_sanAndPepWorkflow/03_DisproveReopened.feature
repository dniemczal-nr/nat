#mvn clean verify -Dcucumber.filter.tags="@03_WLMDisproveReopened" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@WlmSa
@WlmSaAlerts
@03_WlmDisproveReopenedAlert

Feature: WLM - S&P - 003 - Alert - Disprove Reopened Alert by outcome action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Specified user can disprove alert with single or multiple Alert matches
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
    When I disprove the WLM Alert by Outcome selection on Alert Details Page
    Then I assert that Workflow completion success message is visible on Confirmation page

    Examples:
      | user  |
      | admin |