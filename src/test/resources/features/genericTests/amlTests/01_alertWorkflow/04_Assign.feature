#mvn clean verify -Dcucumber.filter.tags="@04_Assign" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

  #todo

@AmlSa
@AmlSaAlerts
@04_Assign

Feature: AML - 004 - Alert - Assign an Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can assign Alert to him using hyperlink
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value                     |
      | Date From       | 01/01/2000                |
      | Active/Inactive | Active                    |
      | Status          | New                       |
      | Type/Sub-Type   | AML - Suspicious Activity |
    And I assign first not locked Alert to me (using hyperlink) on Alert Details Page
    Then I assert that Alert status is "Triage" on Alert Details Page
    When I make sure that information about assignment is visible on Alert Details Page
    Then I assert that Alert is assigned to user "<assignedToUser>" on Alert Details Page
    When I click on Audit button on Alert Details Page
    When I sort by date to gather the newest log entry on Alert Audit Log Page
    Then I assert that following comment: "Assigned to user "<assignedToUser>" as this user previously looked at the alerting Customer" is present on Alert Audit Log page
    Then I assert that following reason: ""Re-assign in absence" || "Alert Ready for Treatment" || "Other"" is present on Alert Audit Log page

    Examples:
      | user  | assignedToUser |
      | admin | System User    |