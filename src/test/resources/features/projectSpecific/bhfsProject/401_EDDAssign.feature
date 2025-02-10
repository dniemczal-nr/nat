#mvn clean verify -Dcucumber.filter.tags="@385_PartnerRiskDashboard"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@401_EDDRecommendToAccept
@BHFS-5676
@screenshot

Feature: Project Specific - 401 - EDD - EDD Assign

  Background:
    Given I open NetReveal Environment

  Scenario Outline: EDD - 401 - Customer - EDD Assign
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field                | value        |
      | Created Between/From | 01/01/2020   |
      | Active/Inactive      | Active       |
      | Type/Sub-Type        | CDD - ODD    |
      | Status               | EDD Complete |
    And I select the first not locked alert on All Alerts Page
    When I select key action "Assign" on Alert Details Page
    And I select user "cdd l3" to whom the Case will be assigned on Case Details Page
    And I enter the comment on Action Comment Section on Alert Details Page
    Then I assert that Workflow completion success message is visible on Alert Details Page

    Examples:
      | user  |
      | cddl3 |
      | admin |