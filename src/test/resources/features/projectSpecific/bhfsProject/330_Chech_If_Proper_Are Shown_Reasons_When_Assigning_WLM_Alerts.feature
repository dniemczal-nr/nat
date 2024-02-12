#mvn clean verify -Dcucumber.filter.tags="@330_Chech_If_Proper_Are_Shown_Reasons_When_Assigning_WLM_Alerts"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@330_Chech_If_Proper_Are_Shown_Reasons_When_Assigning_WLM_Alerts
@BHFS-1528
@screenshot

Feature: Project Specific - 330 - Verifying Reasons When Assigning WML Alerts

  Background:
    Given I open NetReveal Environment

@BHFS-4291
Scenario Outline: Verifying dropdown Reasons when assigning WML Alerts
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that supplementary view is set to "ab-collapse collapsed" on All Alerts Page
    And I select value: "WLM" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    And I click button with label: "Assign"
    And I enter value: "test wlminvestigator" to text field: "USER_NAME"
    And I click element by id: "Search"
    And I click on link with text: "test wlminvestigator"
    And I select option: "Alert Ready For Treatment" from dropdown list with id: "WLMBHFS__ReasonAndCommentEdit__REASON_CODE"
    And I select option: "Other" from dropdown list with id: "WLMBHFS__ReasonAndCommentEdit__REASON_CODE"
    And I select option: "Reassign in Absence" from dropdown list with id: "WLMBHFS__ReasonAndCommentEdit__REASON_CODE"
    And I select option: "Suspected - Alert to be referred for further investigation" from dropdown list with id: "WLMBHFS__ReasonAndCommentEdit__REASON_CODE"
    And I enter value: "test" to text field: "COMMENT"
    And I click element by id: "Save"
    Then I see notification text: "Workflow action completed" in: "ab-notification success"


    Examples:
      | user  |
      | admin |