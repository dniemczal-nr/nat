#mvn clean verify -Dcucumber.filter.tags="@385_PartnerRiskDashboard"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@401_EDDRecommendToAccept
@BHFS-6274
@screenshot

Feature: Project Specific - 408 - SOF/SOW - Assign to Me

  Background:
    Given I open NetReveal Environment

  Scenario Outline: EDD - 408 - CDD SOF/SOW - Assign to Me
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field                | value         |
      | Created Between/From | 01/01/2020    |
      | Active/Inactive      | Active        |
      | Type/Sub-Type        | CDD - SOF/SOW |
      | Status               | <status>      |
    And I select the first not locked alert on All Alerts Page
    When I select key action "Assign to Me" on Alert Details Page
    And I enter the comment on Action Comment Section on Alert Details Page
    Then I assert that Workflow completion success message is visible on Alert Details Page

    Examples:
      | user  | status            |
      | admin | New               |
      | admin | Recommend to Pass |
      | admin | Recommend to Fail |