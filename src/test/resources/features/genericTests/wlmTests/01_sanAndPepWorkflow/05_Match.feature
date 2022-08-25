#mvn clean verify -Dcucumber.filter.tags="@05_Match" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@Wlm
@WlmAlerts
@WlmSanAndPep
@05_Match
@TESTAUTOAI-608

Feature: WLM - S&P - 005 - Alert - Match Action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can match Alert using action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Date From       | 01/01/2000      |
      | Active/Inactive | Active          |
      | Status          | New             |
      | Type/Sub-Type   | Sanctions & PEP |
    And I select the first not locked alert on All Alerts Page
    Then I assert that Alert status is "New" on Alert Details Page
    When I select key action "Match" on WLM Alert Details Page
    Then I assert that Alert status is "Suspected" on Alert Details Page

    Examples:
      | user  |
      | admin |