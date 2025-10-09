#mvn clean verify -Dcucumber.filter.tags="@04_Assign" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AIB_WLM_Screens_Regression
@EAUV9-1180

Feature: WLM - 002 - Alert - Admin can see: "Assign", "Disprove", "Match" and "Refer" actions and perform "Assign" action on Alert Page

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Admin can see: "Assign", "Disprove", "Match" and "Refer" actions and perform "Assign" action on Alert Page
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value      |
      | Date From       | 08/10/2022 |
      | Active/Inactive | Active     |
      | Type/Sub-Type   | WLM        |
      | Status          | New        |
    And I select the first not locked alert on All Alerts Page
    Then I assert that Key Action "Disprove" is present on Alert Details Page
    And I assert that Key Action "Match" is present on Alert Details Page
    And I assert that Key Action "Refer" is present on Alert Details Page
    And I assert that Key Action "Assign" is present on Alert Details Page
    When I select key action "Assign" on Alert Details Page
    And I select specific user: "System User" from user result list on the User Search page
    And I enter and remember comment on Action Comment Section on Alert Details Page
    When I click on Audit button on Alert Details Page
    And I fill DateFrom Field With Today Date to gather the newest log entry on Alert Audit Log Page
    And I store all entries from Audit Logs tab on AML Alert Details Page
    And I select the first not locked alert on All Alerts Page
    Then I assert that there is a row in Audit Logs entry that contains following columns values on Alert Details Page:
      | field        | value       |
      | Action       | Assign      |
      | Performed By | System User |

    Examples:
      | user  |
      | admin |