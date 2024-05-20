#mvn clean verify -Dcucumber.filter.tags="@22_Unlink" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Allianz_AML
@Allianz_AmlInsuranceAlerts
@22_Insurance_Unlink

Feature: AML - 022 - Alert - Unlink an Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can unlink an Alert (key action)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Date From       | 01/01/2000      |
      | Active/Inactive | Active          |
      | Status          | Linked          |
      | Type/Sub-Type   | AML - Insurance |
    And I select the first not locked alert on All Alerts Page
    And I select key action "Unlink" on AML Alert Details Page
    And I continue unlinking action on Alert Details Page
    Then I assert that Alert status is "Triage" on Alert Details Page
    When I navigate to "Audit Logs" tab on Alert Details screen on Alert Details Page
    And I store all entries from Audit Logs tab on AML Alert Details Page
    Then I assert that there is a row in Audit Logs tab with the following values on Alert Details Page:
      | field        | value            |
      | Status       | False            |
      | Comment      | REMEMBERED       |
      | Action       | Outcome          |
      | Performed By | <userSystemName> |
      | Reason       | False Match      |

    Examples:
      | user  |
      | admin |