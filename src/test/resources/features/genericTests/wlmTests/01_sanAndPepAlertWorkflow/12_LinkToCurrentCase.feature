#mvn clean verify -Dcucumber.filter.tags="@12_WLMLinkToCurrentCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@OOTB_WLM
@WlmAlerts
@WlmSanAndPep
@WlmSanAndPepAlerts
@12_WlmLinkToCurrentCase

Feature: WLM - S&P - 012 - Alert - Link an Alert to current Case action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can link an Alert to current Case (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Cases:
      | field     | value               |
      | Date From | 01/05/2009          |
      | Status    | Under Investigation |
    And I select the first not locked Case on All Cases Page
    And I get Case Name on Case Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Type/Sub-Type   | Sanctions & PEP |
      | Date From       | 01/01/2000      |
      | Active/Inactive | Active          |
      | Status          | Reopened        |
    And I select the first not locked alert on All Alerts Page
    And I get Alert ID from main content on WLM Alert Details Page
    And I hove over Key Actions button
    And I select key action "Link to Current Case" on Alert Details Page
    And I choose "Stay on this alert" checkbox on Alert Details Page
    And I wait here for: "3" seconds
    And I enter the comment on Action Comment Section and choosing checkbox "On RCA List" on Alert Details Page
    Then I assert that Workflow completion success message is visible on Confirmation page
    And I assert that remembered Alert is linked to the Case on Case Details Page

    Examples:
      | user  |
      | admin |