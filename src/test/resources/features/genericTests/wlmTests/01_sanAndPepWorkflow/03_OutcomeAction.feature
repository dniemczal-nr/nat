#mvn clean verify -Dcucumber.filter.tags="@09_CloseAsNonSuspicious" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@Wlm
@WlmAlerts
@01_Disprove
@TESTAUTOAI-580
Feature: WLM - 003 - Alert - set Alert as Disproved by Outcome action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can close an Alert as non suspicious (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Type/Sub-Type   | Sanctions & PEP |
      | Active/Inactive | Active          |
      | Status          | New             |
    And I select the first not locked alert on All Alerts Page
    And I select all checkboxes in All Matches tab on Alert Details Page
    And I perform an "Outcome" action in All Matches tab and choose "stay on this alert" in Outcome window on Alert Details Page
    And I assert that Alert status is "Disproved"

    Examples:
      | user  | status   |
      | admin | Assigned |