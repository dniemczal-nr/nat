#mvn clean verify -Dcucumber.filter.tags="@02_EditAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AmlSa
@OOTB_AML
@AmlSaAlerts
@02_EditAlert

Feature: AML - 002 - Alert - Edit an Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can edit an Alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                     |
      | Date From       | 01/01/2000                |
      | Active/Inactive | Active                    |
      | Status          | Linked                    |
      | Type/Sub-Type   | AML - Suspicious Activity |
      | Alert Source    | MANUAL                    |
    And I select the first not locked alert on All Alerts Page
    And I edit Alert "description" field on Alert Details Page
    And I edit Alert "due date" field on Alert Details Page
    Then I assert that "description" field contains data entered during edition on Alert Details Page
    Then I assert that "due date" field contains data entered during edition on Alert Details Page
    When I click on Audit button on Alert Details Page
    When I fill DateFrom Field With Today Date to gather the newest log entry on Alert Audit Log Page
    And I wait for end of the processing
    And I make sure that value is set to descending
    Then I assert that following comment: "Update AML Alert Details" is present on Alert Audit Log page
    Then I assert that following reason: "Update Required" is present on Alert Audit Log page

    Examples:
      | user  |
      | admin |