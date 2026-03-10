#mvn clean verify -Dcucumber.filter.tags="@04_Assign" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@AIB_WLM_Screens_Regression
@EAUV9-1191

Feature: WLM workflow - 1191 - Alert - User can perform "Match" and "Confirm" action on Alert Page

  Background:
    Given I open NetReveal Environment

  Scenario Outline: "<user>" can perform "Match" and "Confirm" action on Alert Page
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value               |
      | Date From       | 01/12/2025          |
      | Active/Inactive | Active              |
      | Type/Sub-Type   | WLM                 |
      | Status          | Under Investigation |
    And I select the first not locked alert on All Alerts Page
    When I select key action "Match" on Alert Details Page
    Then I assert that Alert status is "Suspected" on Alert Details Page
    Then I assert that Key Action "Disprove" is present on Alert Details Page
    And I assert that Key Action "Link to Current Case" is present on Alert Details Page
    And I assert that Key Action "Link to Existing Case" is present on Alert Details Page
    And I assert that Key Action "Link to New Case" is present on Alert Details Page
    And I assert that Key Action "Confirm" is present on Alert Details Page
    And I assert that there are 5 Key Actions on Alert Details Page
    When I click on Audit button on Alert Details Page
    And I fill DateFrom Field With Today Date to gather the newest log entry on Alert Audit Log Page
    And I store all entries from Audit Logs tab on WLM Alert Details Page
    Then I assert that there is a row in Audit Logs entry that contains following columns values on Alert Details Page:
      | field        | value       |
      | Action       | Match       |
      | Performed By | System User |
      | To Status    | Suspected   |
    When I select key action "Confirm" on Alert Details Page
    And I enter the comment on Action Comment Section and choosing checkbox "On PEP List" on Alert Details Page
    Then I assert that Alert status is "Confirmed" on Alert Details Page
    When I click on Audit button on Alert Details Page
    And I fill DateFrom Field With Today Date to gather the newest log entry on Alert Audit Log Page
    And I store all entries from Audit Logs tab on WLM Alert Details Page
    Then I assert that there is a row in Audit Logs entry that contains following columns values on Alert Details Page:
      | field        | value       |
      | Action       | Confirm     |
      | Performed By | System User |
      | To Status    | Confirmed   |

    Examples:
      | user  |
      | admin |