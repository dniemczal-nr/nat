#mvn clean verify -Dcucumber.filter.tags="@07_AssignToMe" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Allianz_AML
@Allianz_AmlInsuranceAlerts
@07_Insurance_AssignToMe

Feature: AML - 007 - Alert - Assign an Alert using 'Assign to me' hyperlink on Open AML Alerts Tab

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if user can assign Alert to him using 'Assign to me' hyperlink on Open AML Alerts Tab
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Insurance" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field            | value           |
      | Date From        | 01/01/2000      |
      | Active/Inactive  | Active          |
      | Type/Sub-Type    | AML - Insurance |
      | Status           | New             |
      | Main Customer Id | AT-*            |
    And I select the first not locked alert on All Alerts Page
    And I open AML Alerts Tab on Alert Details Page
    And I assign Alert to me (using hyperlink) on Alert Details Page
    Then I assert that Alert status is "Triage" on Alert Details Page
    When I make sure that information about assignment is visible on Alert Details Page
    Then I assert that Alert is assigned to user "<assignedToUser>" on Alert Details Page
    When I click on Audit button on Alert Details Page
    And I fill DateFrom Field With Today Date to gather the newest log entry on Alert Audit Log Page
    And I store all entries from Audit Logs tab on AML Alert Details Page
    Then I assert that there is a row in Audit Logs entry that contains following columns values on Alert Details Page:
      | field        | value                             |
      | Comment      | Assigned to user <assignedToUser> |
      | From Status  | New                               |
      | To Status    | Triage                            |
      | Action       | Assign to me                      |
      | Performed By | <assignedToUser>                  |
      | Reason       | Alert Ready For Treatment         |

    Examples:
      | user  | assignedToUser |
      | admin | System User    |