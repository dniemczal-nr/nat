#mvn clean verify -Dcucumber.filter.tags="@05_Assign" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AmlSa
@OOTB_AML
@AmlSaAlerts
@05_Assign

Feature: AML - 005 - Alert - Assign an Alert using Mass Action Assign on All Alerts Page

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can assign Alert to him using Mass Action Assign on All Alerts Page
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                     |
      | Date From       | 01/01/2000                |
      | Active/Inactive | Active                    |
      | Type/Sub-Type   | AML - Suspicious Activity |
      | Status          | New                       |
    And I select first not locked Alert checkbox on All Alerts Page
    And I am getting Alert ID from first Alert on All Alerts Page
    And I assign alert to "<assignedToUser>" using Mass Action Assign on All Alerts Page
    And I search remembered Alert on All Alerts Page
    And I select the first available alert on All Alerts Page
    Then I assert that Alert status is "Triage" on Alert Details Page
    When I make sure that information about assignment is visible on Alert Details Page
    Then I assert that Alert is assigned to user "<assignedToUser>" on Alert Details Page
    When I click on Audit button on Alert Details Page
    When I fill DateFrom Field With Today Date to gather the newest log entry on Alert Audit Log Page
    Then I assert that following comment: "Comments Entered: Test comment" is present on Alert Audit Log page
    Then I assert that following reason: "Alert Ready For Treatment" is present on Alert Audit Log page

    Examples:
      | user  | assignedToUser |
      | admin | System User    |