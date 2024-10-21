#mvn clean verify -Dcucumber.filter.tags="20_Assign" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@OOTB_WLM
@WlmAlerts
@WlmTf
@WlmTfAlerts
@20_Assign
@TESTAUTOAI-627

Feature: WLM - TF - 020 - Alert - Assign

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Assign Alert to user
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "View: Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                 |
      | Type/Sub-Type   | Transaction Filtering |
      | Active/Inactive | Active                |
      | Status          | New                   |
    And I assign first not locked Alert to me (using hyperlink) on All Alerts Page
    And I make sure that Alert Details information are visible on SL Alert Details Page
    Then I assert that Alert is assigned to user "System User" on SL Alert Details Page

    Examples:
      | user  |
      | admin |
