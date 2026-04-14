#mvn clean verify -Dcucumber.filter.tags="@385_PartnerRiskDashboard"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@393_RequestEDD
@BHFS-5676
@screenshot

Feature: Project Specific - 393 - EDD - Request EDD

  Background:
    Given I open NetReveal Environment

  Scenario Outline: CDD - 393 - Customer - User can request EDD
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value        |
      | Date From       | 01/01/2020   |
      | Active/Inactive | Active       |
      | Type/Sub-Type   | CDD - ODD    |
      | Status          | EDD Required |
    And I select the first not locked alert on All Alerts Page
    And I wait here for: "1" seconds
    And I navigate to "EDD Management" tab on Customer Details Page
    And I click element by text: "Request EDD Documentation"
    And I select first Customer checkbox on Customers Page
    When I select key action "Request EDD" on Alert Details Page
    And I select user "cdd l3" to whom the Case will be assigned on Case Details Page
    And I enter the comment on Action Comment Section on Alert Details Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
#    When I click on Audit button on Case Details Page
#    Then I assert that following keys and values are present in audit log entries on Case Audit Log page:
#      | Action      | Status Before | Status After  | Reason        |
#      | Request EDD | EDD Required  | EDD Requested | EDD Requested |

    Examples:
      | user  |
      | cddl3 |
      | admin |