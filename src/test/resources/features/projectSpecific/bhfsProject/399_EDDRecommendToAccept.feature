#mvn clean verify -Dcucumber.filter.tags="@385_PartnerRiskDashboard"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@399_EDDRecommendToAccept
@BHFS-5676
@screenshot

Feature: Project Specific - 399 - EDD - EDD Recommend to Accept

  Background:
    Given I open NetReveal Environment

  Scenario Outline: EDD - 399 - Customer - EDD Recommend to Accept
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
    When I select key action "Recommend to Accept" on Alert Details Page
    And I select user "cdd l3" to whom the Case will be assigned on Case Details Page
    And I enter the comment on Action Comment Section on Alert Details Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
#    When I click on Audit button on Case Details Page
#    Then I assert that following keys and values are present in audit log entries on Case Audit Log page:
#      | Action              | Status Before | Status After        | Reason                             |
#      | Recommend to Accept | EDD Complete  | Recommend to Accept | Irrelevant Alert                   |
#      | Recommend to Accept | EDD Complete  | Recommend to Accept | Not a True Match Against Watchlist |
#      | Recommend to Accept | EDD Complete  | Recommend to Accept | Source of Funds Identified         |
#      | Recommend to Accept | EDD Complete  | Recommend to Accept | Client Identified                  |
#      | Recommend to Accept | EDD Complete  | Recommend to Accept | Economic Justification             |
#      | Recommend to Accept | EDD Complete  | Recommend to Accept | Other                              |

    Examples:
      | user  |
      | cddl3 |
      | admin |