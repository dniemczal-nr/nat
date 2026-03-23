#mvn clean verify -Dcucumber.filter.tags="@385_PartnerRiskDashboard"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#todo

#@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@401_EDDRecommendToAccept
@BHFS-6274
@screenshot

Feature: Project Specific - 406 - SOF/SOW - Refer

  Background:
    Given I open NetReveal Environment

  Scenario Outline: EDD - 406 - CDD SOF/SOW - Refer
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value         |
      | Date From       | 01/03/2016    |
      | Active/Inactive | Active        |
      | Type/Sub-Type   | CDD - SOF/SOW |
      | Status          | <status>      |
    And I select the first not locked alert on All Alerts Page
    When I select key action "Refer" on Alert Details Page
    And I select user "cdd l4" to whom the Case will be assigned on Case Details Page
    And I enter the comment on Action Comment Section on Alert Details Page
    Then I assert that Workflow completion success message is visible on Alert Details Page

    Examples:
      | user  | status                      |
      | admin | Recommend to Fail (SOF/SOW) |
      | admin | Referred                    |