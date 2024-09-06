#mvn clean verify -Dcucumber.filter.tags="@02_EditAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Allianz_AML
@Allianz_AmlInsuranceAlerts
@02_Insurance_EditAlert

Feature: AML - 002 - Alert - Edit an AML Insurance Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can edit an Alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Insurance" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field            | value           |
      | Date From        | 01/01/2000      |
      | Active/Inactive  | Active          |
      | Status           | Linked          |
      | Type/Sub-Type    | AML - Insurance |
      | Main Customer Id | AT-*            |
    And I select the first not locked alert on All Alerts Page
    And I navigate to Alert Management tab on Alert Details Page
    And I edit AML Insurance Alert "due date" field on Alert Details Page
    Then I assert that "due date" field contains data entered during edition on AML Insurance Alert Details Page
    When I click on Audit button on Alert Details Page
    And I fill DateFrom Field With Today Date to gather the newest log entry on Alert Audit Log Page
    And I store all entries from Audit Logs tab on AML Alert Details Page
    Then I assert that there is a row in Audit Logs entry that contains following columns values on Alert Details Page:
      | field        | value                                 |
      | Comment      | Update Scenario Manager Alert Details |
      | From Status  | Linked                                |
      | To Status    | Linked                                |
      | Action       | Edit Alert                            |
      | Performed By | System User                           |
      | Reason       | Update Required                       |

    Examples:
      | user  |
      | admin |