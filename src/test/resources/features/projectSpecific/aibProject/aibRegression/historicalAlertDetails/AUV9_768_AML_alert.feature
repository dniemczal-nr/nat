#mvn clean verify -Dcucumber.filter.tags="@04_Assign" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@AIB_HistoricalAlertDetails
@AUV9-768

Feature: Historical Alert Details - AML - AUV9-768 - Check if Historical Data fields are shown properly

  Background:
    Given I get and store in Scenario Container all currently NetReveal Version Details
    And I open NetReveal Environment

  Scenario Outline: Check if there are proper fields in Historical Data Details and Historical Data Audit Log screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value        |
      | Date From       | 01/12/2025   |
      | Active/Inactive | Active       |
      | Type/Sub-Type   | AML          |
      | Status          | <initStatus> |
    And I remember and log in console First Not Locked Alert Id on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I select key action "<action>" on Alert Details Page
    And I select specific user: "<userFullName>" from user result list on the User Search page
    And I enter and remember comment on Action Comment Section on Alert Details Page
    Then I assert that Alert status is "<toStatus>" on Alert Details Page
    When I click on Audit button on Alert Details Page
    And I fill DateFrom Field With Today Date to gather the newest log entry on Alert Audit Log Page
    And I store all entries from Audit Logs tab on WLM Alert Details Page
    Then I assert that there is a row in Historical Data Audit Log entry that contains following columns values on Alert Details Page:
      | field        | value          |
      | Action       | <action>       |
      | Performed By | <userFullName> |
      | From Status  | <initStatus>   |
      | To Status    | <toStatus>     |

    Examples:
      | user  | userFullName | action | initStatus | toStatus |
      | admin | System User  | Assign | New        | New      |