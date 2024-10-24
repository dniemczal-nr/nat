#mvn clean verify -Dcucumber.filter.tags="@03_OutcomeAction" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
#@OOTB_WLM
@WlmAlerts
@WlmSanAndPep
@WlmSanAndPepAlerts
@03_OutcomeAction
@TESTAUTOAI-607

Feature: WLM - S&P - 003 - Alert - Set Alert as Disproved by Outcome action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can perform Outcome action from All Matches tab
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Type/Sub-Type   | Sanctions & PEP |
      | Active/Inactive | Active          |
      | Status          | New             |
    And I select the first not locked alert on All Alerts Page
    Then I assert that Alert status is "New" on Alert Details Page
    When I select all checkboxes in All Matches tab on Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    And I choose "Stay on this alert" checkbox on Alert Details Page
    And I click save in Outcome Window on Alert Details Page
    Then I assert that Alert status is "Disproved"

    Examples:
      | user  |
      | admin |

  Scenario Outline: Check if specified user can perform Outcome action from Individual Score Details Section
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Type/Sub-Type   | Sanctions & PEP |
      | Active/Inactive | Active          |
      | Status          | New             |
    And I select the first not locked alert on All Alerts Page
    Then I assert that Alert status is "New" on Alert Details Page
    When I select all checkboxes in Individual Score Details Section on Alert Details Page
    And I perform an Outcome action in Individual Score Details Section and choose "stay on this alert" in Outcome window on Alert Details Page
    Then I assert that Alert status is "Disproved"

    Examples:
      | user  |
      | admin |