#mvn clean verify -Dcucumber.filter.tags="@07_InfoReceivedAction" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
#@OOTB_WLM
@WlmAlerts
@WlmSanAndPep
@WlmSanAndPepAlerts
@07_InfoReceivedAction
@TESTAUTOAI-609

Feature: WLM - S&P - 007 - Alert - Info Received Action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can perform Info Received action
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                |
      | Type/Sub-Type   | Sanctions & PEP      |
      | Active/Inactive | Active               |
      | Status          | Awaiting Information |
    And I select the first not locked alert on All Alerts Page
    Then I assert that Alert status is "Awaiting Information" on Alert Details Page
    When I hove over Key Actions button
    And I select key action "Info Received" on Alert Details Page
    And I continue last action by clicking Save only on Alert Details Page
    Then I assert that Alert status is "Referred" on Alert Details Page

    Examples:
      | user  |
      | admin |