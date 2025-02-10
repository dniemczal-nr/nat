#mvn clean verify -Dcucumber.filter.tags="@385_PartnerRiskDashboard"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@398_EDDRework
@BHFS-5676
@screenshot

Feature: Project Specific - 398 - EDD - EDD Rework

  Background:
    Given I open NetReveal Environment

  Scenario Outline: EDD - 398 - Customer - User can rework EDD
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
    When I select key action "Refer" on Alert Details Page
    And I select user "cdd l3" to whom the Case will be assigned on Case Details Page
    And I enter the comment on Action Comment Section on Alert Details Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
#    When I click on Audit button on Case Details Page
#    Then I assert that following keys and values are present in audit log entries on Case Audit Log page:
#      | Action | Status Before | Status After | Reason                                    |
#      | Refer  | EDD Complete  | EDD Complete | EDD Review Complete - Ready for L4 Review |

    Examples:
      | user  |
      | cddl3 |
      | admin |