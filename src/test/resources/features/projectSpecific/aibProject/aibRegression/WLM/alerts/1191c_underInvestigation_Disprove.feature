#mvn clean verify -Dcucumber.filter.tags="@04_Assign" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@AIB_WLM_Screens_Regression
@EAUV9-1191c

Feature: WLM workflow - 1191c - Alert - "Disprove" action on "Under Investigation" Alert Alert Page

  Background:
    Given I open NetReveal Environment

  Scenario Outline: "<user>" can perform "<action>" action on <initStatus> Alert Page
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
    And I reset result view on All Alerts Page
    And I apply the following filters in WLM result view on All Alerts:
      | field                      | value |
      | NumberOfMatchesFrom Filter | 1     |
      | NumberOfMatchesTo Filter   | 1     |
    And I remember and log in console First Not Locked Alert Id on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    When I select key action "<action>" on Alert Details Page
    And I enter the comment on Action Comment Section and stay on this alert on Alert Details Page
    Then I assert that Alert status is "<toStatus>" on Alert Details Page
    When I click on Audit button on Alert Details Page
    And I fill DateFrom Field With Today Date to gather the newest log entry on Alert Audit Log Page
    And I store all entries from Audit Logs tab on WLM Alert Details Page
    Then I assert that there is a row in Audit Logs entry that contains following columns values on Alert Details Page:
      | field        | value          |
      | Action       | <action>       |
      | Performed By | <userFullName> |
      | From Status  | <initStatus>   |
      | To Status    | <toStatus>     |

    Examples:
      | user                      | userFullName              | action   | initStatus          | toStatus  |
#      | autotests_wlminvestigator | autotest wlm investigator | Disprove | Under Investigation | Disproved |
      | admin                     | System User               | Disprove | Under Investigation | Disproved |