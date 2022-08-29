#mvn clean verify -Dcucumber.filter.tags="18_AddNote" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@Wlm
@WlmAlerts
@WlmSanAndPep
@18_AddNote
@TESTAUTOAI-623
@JenkinsTest
Feature: WLM - S&P - 018 - Alert - Add Note

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Add Note to WLM Alert action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Type/Sub-Type   | Sanctions & PEP |
      | Active/Inactive | Active          |
    And I select the first not locked alert on All Alerts Page
    And I navigate to "Notes" tab on WLM Batch Alert Details Page
    And I add a note on WLM Batch Alert Details Page
    Then I assert that new Note is created on Alert Details Page

    Examples:
      | user  |
      | admin |