#mvn clean verify -Dcucumber.filter.tags="@11_LinkToExistingCaseAction" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@OOTB_WLM
@WlmAlerts
@WlmSanAndPep
@WlmSanAndPepAlerts
@11_LinkToExistingCaseAction
@TESTAUTOAI-613

Feature: WLM - S&P - 011 - Alert - Link To Existing Case action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can perform Link To Existing Case action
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
    And I select key action "Link to Existing Casee" on Alert Details Page
    And I continue linking to existing Case with "<reason>" reason and "stay on this alert" on Alert Details Page
    Then I assert that Alert status is "Linked" on Alert Details Page

    Examples:
      | user  | status    | reason               |
      | admin | Suspected | Regrouping of Alerts |
#      | admin | Suspected | Doubt Present        |
#      | admin | Reopened  | Regrouping of Alerts |
#      | admin | Reopened  | Doubt Present        |