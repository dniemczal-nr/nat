#mvn clean verify -Dcucumber.filter.tags="@02_Release" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@OOTB_WLM
@WlmAlerts
@WlmTf
@WlmTfAlerts
@WlmTfAlerts
@02_Release

Feature: WLM - TF - 002 - Alert - Release key action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can perform Release action (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                 |
      | Type/Sub-Type   | Transaction Filtering |
      | Date From       | 01/01/2000            |
      | Active/Inactive | Active                |
      | Status          | New                   |
    And I select the first not locked alert on All Alerts Page
    And I select key action "Release" on WLM Alert Details Page
    And I enter the comment on Action Comment Section and choosing checkbox "Stay on this alert" on Alert Details Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert status is exactly "Released" on Alert Details Page

    Examples:
      | user  |
      | admin |