#mvn clean verify -Dcucumber.filter.tags="@04_Assign" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AIB_WLM_Screens_Regression
@EAUV9-1180a

Feature: WLM workflow - 1180a - Alert - "Disprove", "Link to Current Case", "Link to Existing Case", "Link to New Case", "Confirm" actions visibility on "Suspected" Alert Page

  Background:
    Given I open NetReveal Environment

  Scenario Outline: "<user>" can see "Disprove", "Link to Current Case", "Link to Existing Case", "Link to New Case", "Confirm" actions on "Suspected" Alert Page
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value        |
      | Date From       | 01/12/2025   |
      | Active/Inactive | Active       |
      | Type/Sub-Type   | WLM          |
      | Status          | <initStatus> |
    And I remember and log in console First Not Locked Alert Id on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    When I select key action "Match" on Alert Details Page
    Then I assert that Alert status is "Suspected" on Alert Details Page
    Then I assert that Key Action "Disprove" is present on Alert Details Page
    And I assert that Key Action "Confirm" is present on Alert Details Page
    And I assert that Key Action "Assign" is present on Alert Details Page
    And I assert that Key Action "Link to Current Case" is present on Alert Details Page
    And I assert that Key Action "Link to Existing Case" is present on Alert Details Page
    And I assert that Key Action "Link to New Case" is present on Alert Details Page
    And I assert that there are 6 Key Actions on Alert Details Page

    Examples:
      | user                    | initStatus |
      | admin                   | New        |
#      | autotests_wlmsupervisor | New        |

#  Scenario Outline: "<user>" can see "Disprove", "Link to Current Case", "Link to Existing Case", "Link to New Case", "Confirm" actions on "Suspected" Alert Page
#    When I log into NetReveal as "<user>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I change search view to "Watch List Manager" on All Alerts Page
#    And I am providing and submitting a search criteria on All Alerts:
#      | field           | value        |
#      | Date From       | 01/12/2025   |
#      | Active/Inactive | Active       |
#      | Type/Sub-Type   | WLM          |
#      | Status          | <initStatus> |
#    And I remember and log in console First Not Locked Alert Id on All Alerts Page
#    And I select the first not locked alert on All Alerts Page
#    When I select key action "Match" on Alert Details Page
#    Then I assert that Alert status is "Suspected" on Alert Details Page
#    Then I assert that Key Action "Disprove" is present on Alert Details Page
#    And I assert that Key Action "Link to Current Case" is present on Alert Details Page
#    And I assert that Key Action "Link to Existing Case" is present on Alert Details Page
#    And I assert that Key Action "Link to New Case" is present on Alert Details Page
#    And I assert that Key Action "Confirm" is present on Alert Details Page
#    And I assert that there are 5 Key Actions on Alert Details Page
#
#    Examples:
#      | user                      | initStatus |
#      | autotests_wlminvestigator | New        |