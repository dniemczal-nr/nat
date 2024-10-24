#mvn clean verify -Dcucumber.filter.tags="@02_WlmDisproveAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
#@OOTB_WLM
@WlmAlerts
@WlmSanAndPep
@WlmSanAndPepAlerts
@02_WlmDisproveAlert

Feature: WLM - S&P - 002 - Alert - Disprove action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can disprove Alert "<no>"
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Type/Sub-Type   | Sanctions & PEP |
      | Date From       | 01/01/2000      |
      | Active/Inactive | Active          |
      | Status          | New             |
    And I select the first available alert on All Alerts Page
    Then I assert that Alert status is "New" on Alert Details Page
    When I select key action "Disprove" on Alert Details Page
    And I enter the comment on Action Comment Section and choosing checkbox "Stay on this alert" on Alert Details Page
    Then I assert that Alert status is "Disproved" on Alert Details Page

    Examples:
      | user  | no |
      | admin | 1  |
      | admin | 2  |
      | admin | 3  |
      | admin | 4  |
      | admin | 5  |