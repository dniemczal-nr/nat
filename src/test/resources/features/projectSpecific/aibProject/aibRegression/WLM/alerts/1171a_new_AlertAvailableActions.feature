#mvn clean verify -Dcucumber.filter.tags="@04_Assign" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AIB_WLM_Screens_Regression
@EAUV9-1171a
#@temporaryTag_aib

Feature: WLM - 1171a - Alert - "Disprove", "Match", "Refer", "Assign" actions visibility on "New" Alert Page

  Background:
    Given I open NetReveal Environment

  Scenario Outline: "<user>" can see: "Disprove", "Match" and "Refer" actions except "Assign" action on "New" Alert Page
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value      |
      | Date From       | 01/12/2025 |
      | Active/Inactive | Active     |
      | Type/Sub-Type   | WLM        |
      | Status          | New        |
    And I remember and log in console First Not Locked Alert Id on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    Then I assert that Key Action "Disprove" is present on Alert Details Page
    And I assert that Key Action "Match" is present on Alert Details Page
    And I assert that Key Action "Refer" is present on Alert Details Page
    And I assert that Key Action "Assign" is not present on Alert Details Page
    And I assert that there are 3 Key Actions on Alert Details Page

    Examples:
      | user                      |
      | autotests_wlminvestigator |

  Scenario Outline: "<user>" can see: only "Assign" action on "New" Alert Page
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value      |
      | Date From       | 01/12/2025 |
      | Active/Inactive | Active     |
      | Type/Sub-Type   | WLM        |
      | Status          | New        |
    And I remember and log in console First Not Locked Alert Id on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    Then I assert that Key Action "Disprove" is present on Alert Details Page
    And I assert that Key Action "Match" is present on Alert Details Page
    And I assert that Key Action "Refer" is present on Alert Details Page
    And I assert that Key Action "Assign" is present on Alert Details Page
    And I assert that there are 4 Key Actions on Alert Details Page

    Examples:
      | user                    |
      | autotests_wlmsupervisor |

  Scenario Outline: "<user>" can see: "Disprove", "Match", "Refer" and "Assign" actions on "New" Alert Page
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value      |
      | Date From       | 01/12/2025 |
      | Active/Inactive | Active     |
      | Type/Sub-Type   | WLM        |
      | Status          | New        |
    And I remember and log in console First Not Locked Alert Id on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    Then I assert that Key Action "Disprove" is present on Alert Details Page
    And I assert that Key Action "Match" is present on Alert Details Page
    And I assert that Key Action "Refer" is present on Alert Details Page
    And I assert that Key Action "Assign" is present on Alert Details Page
    And I assert that there are 4 Key Actions on Alert Details Page

    Examples:
      | user  |
      | admin |