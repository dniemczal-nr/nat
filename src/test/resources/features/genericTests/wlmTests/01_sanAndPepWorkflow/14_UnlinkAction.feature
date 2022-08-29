#mvn clean verify -Dcucumber.filter.tags="@14_UnlinkAction" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@Wlm
@WlmAlerts
@WlmSanAndPep
@14_UnlinkAction
@TESTAUTOAI-616
@JenkinsTest
Feature: WLM - S&P - 014 - Alert - Unlink Action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can perform Outcome action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Type/Sub-Type   | Sanctions & PEP |
      | Active/Inactive | Active          |
      | Status          | Linked          |
    And I select the first not locked alert on All Alerts Page
    Then I assert that Alert status is "Linked" on Alert Details Page
    When  I select key action "Unlink" on Alert Details Page
    And I continue last action by clicking Save only on Alert Details Page
    Then I assert that Alert status is "Suspected" on Alert Details Page

    Examples:
      | user  |
      | admin |