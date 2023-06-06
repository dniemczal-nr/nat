#mvn clean verify -Dcucumber.filter.tags="@PRO_292_Assign_To_Me_Actions_Available_Performed_New_Status_For_CDDInvestigator" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_292_Assign_To_Me_Actions_Available_Performed_New_Status_For_CDDInvestigator
@BHFSGEP-7566
@screenshot

Feature: Project Specific - 292 - 'Assign to me' actions is available to be performed as "New" status for CDDInvestigator user

  Background:
    Given I open NetReveal Environment

  Scenario Outline: 'Assign to me' actions is available to be performed as "New" status for CDDInvestigator user
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter value: "<id1>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I clear field with title: "Age in days From"
    And I clear field with title: "Age in days To"
    And I am searching for all alerts on All Alerts Page
    And I select the first available link on customer All Alerts Page
    And I click element by id: "EIMBHFS_CustomerAlertsListtab"
    Then I see html attribute: disabledButton in button with label: "Assign to me"
    When I click on link with text: "Alerts"
    Then I see html attribute: disabledButton in button with label: "Assign to me"
    And I am logging out
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "Generic" on All Alerts Page
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click element by id: "EIMBHFS__AllAlerts_SupplementaryAttributes"
    And I select value: "CDD - IDV" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I clear field with title: "Age in days From"
    And I clear field with title: "Age in days To"
    And I am searching for all alerts on All Alerts Page
    And I select the first available link on customer All Alerts Page
    And I click element by id: "EIMBHFS_CustomerAlertsListtab"
    Then I see link with text: "Assign to me"
    When I click on link with text: "Alerts"
    Then I see link with text: "Assign to me"

    Examples:
      | user                 | id           | id1     |
      | test-cddinvestigator | CDDIDV736252 | CDDIDV% |
