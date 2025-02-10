#mvn clean verify -Dcucumber.filter.tags="@385_PartnerRiskDashboard"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@392_EDDRequired
@BHFS-5676
@screenshot

Feature: Project Specific - 392 - EDD - EDD Required

  Background:
    Given I open NetReveal Environment

  Scenario Outline: EDD - 392 - Customer - EDD Required
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field                | value           |
      | Created Between/From | 01/01/2020      |
      | Active/Inactive      | Active          |
      | Type/Sub-Type        | CDD - ODD       |
      | Status               | EDD Recommended |
    And I select the first not locked alert on All Alerts Page
    When I select key action "EDD Required" on Alert Details Page
    And I select user "cdd l3" to whom the Case will be assigned on Case Details Page
    And I enter the comment on Action Comment Section on Alert Details Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
#    When I click on Audit button on Case Details Page
#    Then I assert that following keys and values are present in audit log entries on Case Audit Log page:
#      | Action       | Status Before   | Status After | Reason                                                |
#      | EDD Required | EDD Recommended | EDD Required | Relevant Adverse Media                                |
#      | EDD Required | EDD Recommended | EDD Required | True Match Against Watchlist                          |
#      | EDD Required | EDD Recommended | EDD Required | High Score Contribution ‘Accumulation’                |
#      | EDD Required | EDD Recommended | EDD Required | Relevant Adverse Media & True Match Against Watchlist |
#      | EDD Required | EDD Recommended | EDD Required | Further Information Required                          |

    Examples:
      | user  |
      | cddl3 |
      | admin |