#mvn clean verify -Dcucumber.filter.tags="@385_PartnerRiskDashboard"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@399_EDDRecommendToAccept
@BHFS-5676
@screenshot

Feature: Project Specific - 400 - EDD - EDD Recommend to Reject

  Background:
    Given I open NetReveal Environment

  Scenario Outline: EDD - 398 - Customer - EDD Recommend to Reject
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
    When I select key action "Recommend to Reject" on Alert Details Page
    And I select user "cdd l3" to whom the Case will be assigned on Case Details Page
    And I enter the comment on Action Comment Section on Alert Details Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
#    When I click on Audit button on Case Details Page
#    Then I assert that following keys and values are present in audit log entries on Case Audit Log page:
#      | Action              | Status Before | Status After        | Reason                             |
#      | Recommend to Reject | EDD Complete  | Recommend to Reject | Insufficient Client Identification |
#      | Recommend to Reject | EDD Complete  | Recommend to Reject | Hit on PEP List                    |
#      | Recommend to Reject | EDD Complete  | Recommend to Reject | Hit on Internal List               |
#      | Recommend to Reject | EDD Complete  | Recommend to Reject | Source of Funds Not Identified     |
#      | Recommend to Reject | EDD Complete  | Recommend to Reject | NCCT                               |
#      | Recommend to Reject | EDD Complete  | Recommend to Reject | Suspicion                          |
#      | Recommend to Reject | EDD Complete  | Recommend to Reject | Opaque                             |
#      | Recommend to Reject | EDD Complete  | Recommend to Reject | Terrorism                          |
#      | Recommend to Reject | EDD Complete  | Recommend to Reject | Other                              |

    Examples:
      | user  |
      | cddl3 |
      | admin |