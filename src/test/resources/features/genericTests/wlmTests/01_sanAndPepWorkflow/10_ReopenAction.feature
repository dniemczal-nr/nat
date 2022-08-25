#mvn clean verify -Dcucumber.filter.tags="@10_ReopenAction" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@Wlm
@WlmAlerts
@WlmSanAndPep
@10_ReopenAction
@TESTAUTOAI-612

Feature: WLM - S&P - 010 - Alert - Reopen Action from Disproved status

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can perform Reopen action from Disproved status
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Type/Sub-Type   | Sanctions & PEP |
      | Active/Inactive | Inactive        |
      | Status          | Disproved       |
    And I select the first not locked alert on All Alerts Page
    Then I assert that Alert status is "Disproved" on Alert Details Page
    When I select key action "Reopen" on Alert Details Page
    And I continue reopening action "with" removing from Exclusion List & reason "<reason>" on Alert Details Page
    And I continue reopening action selecting "<removeOption>" to remove from Exclusion List on Alert Details Page
    Then I assert that Alert status is "Reopened" on Alert Details Page

    Examples:
      | user  | removeOption | reason                            |
      | admin | all          | Additional Investigation Required |
      | admin | all          | Other                             |
      | admin | none         | Additional Investigation Required |
      | admin | none         | Other                             |
      | admin | select       | Additional Investigation Required |
      | admin | select       | Other                             |