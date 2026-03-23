#mvn clean verify -Dcucumber.filter.tags="@385_PartnerRiskDashboard"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#todo

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@390_RecommendEDD
@BHFS-5676
@screenshot
@dn_tests

Feature: Project Specific - 390 - EDD - Recommend EDD

  Background:
    Given I open NetReveal Environment

  Scenario Outline: CDD - 390 - Customer - Assign to me
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                     |
      | Date From       | 01/01/2020                |
      | Active/Inactive | Active                    |
      | Type/Sub-Type   | CDD - Customer Acceptance |
      | Status          | New                       |
    And I select the first not locked alert on All Alerts Page
    And I wait for end of the processing
    When I select key action "Assign to me" on Alert Details Page
    Then I assert that Workflow completion success message is visible on Alert Details Page

    Examples:
      | user  |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |
      | admin |


  Scenario Outline: CDD - 390 - Customer - Recommend EDD
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field                | value                     |
      | Created Between/From | 01/01/2020                |
      | Active/Inactive      | Active                    |
      | Type/Sub-Type        | CDD - Customer Acceptance |
      | Status               | Under Investigation       |
    And I select the first not locked alert on All Alerts Page
    When I select key action "Recommend EDD" on Alert Details Page
    And I select user "cdd l3" to whom the Case will be assigned on Case Details Page
    And I enter the comment on Action Comment Section on Alert Details Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
#    When I click on Audit button on Case Details Page
#    Then I assert that following keys and values are present in audit log entries on Case Audit Log page:
#      | Action        | Status Before       | Status After    | Reason                                                |
#      | Recommend EDD | Under Investigation | EDD Recommended | Relevant Adverse Media                                |
#      | Recommend EDD | Under Investigation | EDD Recommended | True Match Against Watchlist                          |
#      | Recommend EDD | Under Investigation | EDD Recommended | High Score Contribution ‘Accumulation’                |
#      | Recommend EDD | Under Investigation | EDD Recommended | Relevant Adverse Media & True Match Against Watchlist |
#      | Recommend EDD | Under Investigation | EDD Recommended | Further Information Required                          |

    Examples:
      | user  |
      | admin |
      | admin |
      | admin |
#      | admin |
#      | admin |
#      | admin |
#      | admin |