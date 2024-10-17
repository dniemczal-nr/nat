#mvn clean verify -Dcucumber.filter.tags="@08_ConfirmAction" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
#@OOTB_WLM
@WlmAlerts
@WlmSanAndPep
@WlmSanAndPepAlerts
@08_ConfirmAction
@TESTAUTOAI-610

Feature: WLM - S&P - 008 - Alert - Confirm Action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can perform Confirm action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Type/Sub-Type   | Sanctions & PEP |
      | Active/Inactive | Active          |
      | Status          | <status>        |
    And I select the first not locked alert on All Alerts Page
    Then I assert that Alert status is "<status>" on Alert Details Page
    When I hove over Key Actions button
    And I select key action "Confirm" on Alert Details Page
    And I continue Confirm action with action on save "stay on this alert" on Alert Details Page
    Then I assert that Alert status is "Confirmed" on Alert Details Page

    Examples:
      | user  | status               |
      | admin | Awaiting Information |
      | admin | Referred             |
      | admin | Suspected            |
      | admin | Reopened             |