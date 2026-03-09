#mvn clean verify -Dcucumber.filter.tags="@412_KYB_NewRejectedReasons"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@412_KYB_NewRejectedReasons
@BHFS-7460
@screenshot

Feature: Project Specific - 412 - KYB New 3 Rejected Reasons

  Background:
    Given I open NetReveal Environment

  Scenario Outline: KYB - 412 - KYB New 3 Rejected Reasons
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "Watch List Manager" on All Alerts Page
    And I make sure that supplementary view is set to "ab-collapse collapsed" on All Alerts Page
    And I select value: "CDD - KYB" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    And I click element by text: "Close - Fail"
    And I enter value: "test" to text field with Id: "EIM_ReasonAndCommentEdit__EIM_Comment"
    And I click element by id: "Save"

    Examples:
      | user  |
      | admin |