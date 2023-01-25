#mvn clean verify -Dcucumber.filter.tags="@PRO_129_Investigator_Assigntome_actions_allalertstatuses" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@Smoke
@NetRevealGenericPermissionsCdd
@PRO_129_Investigator_Assigntome_actions_allalertstatuses
@BHFSGEP-3569
@screenshot

Feature: Project Specific - 129 - ID&V Investigator 'Assign to me' actions can be performed on alerts in 'Recommend to Pass' status

  Background:
    Given I open NetReveal Environment

  Scenario Outline: ID&V Investigator 'Assign to me' actions can be performed on alerts in 'Recommend to Pass' status
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click element by id: "EIMBHFS__AllAlerts_SupplementaryAttributes"
    And I select value: "CDD - IDV" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    #And I select value: "Recommend to Pass" from dropdown list with name: "STATUS_ID"
    And I select option value: "<status id>" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I wait here for: "2" seconds
    And I clear field with title: "Age in days From"
    And I enter value: "0" to text field with title: "Age in days From"
    And I clear field with title: "Age in days To"
    And I enter value: "15" to text field with title: "Age in days To"
    And I select the first available link on customer All Alerts Page
    And I click on link with text: "Alerts"
    And I clear and enter with alertid: "<id>"
    Then I see value: "Assign to me" in field: " ASSIGNED_TO"
    When I click on link with text: "Open CDD/KYC Alerts"
    Then I see value: "Assign to me" in field: " ASSIGNED_TO"
    When I click on link with text: "Summary"
    And I click element by id: "EIMBHFS_CustomerAlertsListtab"
    Then I see value: "Assign to me" in field: " ASSIGNED_TO"

    Examples:
      | user                 | id      | status id |
      | test-cddinvestigator | CDDIDV% | 1143      |