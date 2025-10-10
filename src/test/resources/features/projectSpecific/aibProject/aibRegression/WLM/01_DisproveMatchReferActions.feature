#mvn clean verify -Dcucumber.filter.tags="@04_Assign" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AIB_WLM_Screens_Regression
@EAUV9-1171

Feature: WLM - 001 - Alert - WLM Investigator can see: "Disprove", "Match" and "Refer" actions on Alert Page

  Background:
    Given I open NetReveal Environment

  Scenario Outline: WLM Investigator can see: "Disprove", "Match" and "Refer" actions on Alert Page
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value      |
      | Date From       | 10/05/2025 |
      | Active/Inactive | Active     |
      | Type/Sub-Type   | WLM        |
      | Status          | New        |
    And I select the first not locked alert on All Alerts Page
    Then I wait here for: "3" seconds
    Then I assert that Key Action "Disprove" is present on Alert Details Page
    And I assert that Key Action "Match" is present on Alert Details Page
    And I assert that Key Action "Refer" is present on Alert Details Page

    Examples:
      | user                      |
      | autotests_wlminvestigator |