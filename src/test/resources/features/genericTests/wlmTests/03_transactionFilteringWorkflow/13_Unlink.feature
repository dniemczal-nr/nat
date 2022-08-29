#mvn clean verify -Dcucumber.filter.tags="13_Unlink" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@Wlm
@WlmAlerts
@WlmTf
@13_Unlink
@TESTAUTOAI-629
@JenkinsTest
Feature: WLM - TF - 013 - Alert - Unlink Alert from case action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Specified user can unlink alert to current reopened case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                 |
      | Type/Sub-Type   | Transaction Filtering |
      | Date From       | 01/01/2000            |
      | Active/Inactive | Active                |
      | Status          | Linked                |
    And I select the first not locked alert on All Alerts Page
    Then I assert that Alert status is "Linked" on Alert Details Page
    When I select key action "Unlink" on Alert Details Page
    And I continue unlinking action on Alert Details Page
    Then I assert that Alert status is "Unlinked" on Alert Details Page

    Examples:
      | user  |
      | admin |