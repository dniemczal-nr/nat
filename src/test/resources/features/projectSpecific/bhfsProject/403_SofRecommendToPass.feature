#mvn clean verify -Dcucumber.filter.tags="@385_PartnerRiskDashboard"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#todo

#@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@401_EDDRecommendToAccept
@BHFS-6274
@screenshot

Feature: Project Specific - 403 - SOF/SOW - Recommend to Pass

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value         |
      | Date From       | 02/02/2015    |
      | Active/Inactive | Active        |
      | Type/Sub-Type   | CDD - SOF/SOW |
      | Status          | New           |
    And I select the first not locked alert on All Alerts Page
    When I select key action "Assign" on Alert Details Page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I logout from application
    And I open NetReveal Environment

  Scenario Outline: EDD - 403 - CDD SOF/SOW - Recommend to Pass
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field                | value                         |
      | Created Between/From | 02/02/2015                    |
      | Active/Inactive      | Active                        |
      | Type/Sub-Type        | CDD - SOF/SOW                 |
      | Status               | Under Investigation (SOF/SOW) |
    And I select the first not locked alert on All Alerts Page
    And I wait for end of the processing
    When I select key action "Recommend to Pass" on Alert Details Page
    And I enter the comment on Action Comment Section on Alert Details Page
    Then I assert that Workflow completion success message is visible on Alert Details Page

    Examples:
      | user  |
      | admin |