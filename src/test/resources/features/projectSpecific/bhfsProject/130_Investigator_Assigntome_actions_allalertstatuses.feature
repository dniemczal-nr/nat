#mvn clean verify -Dcucumber.filter.tags="@PRO_130_Investigator_Assigntome_actions_allalertstatuses"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#todo

#@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_130_Investigator_Assigntome_actions_allalertstatuses
@BHFSGEP-3568
@screenshot

Feature: Project Specific - 130 - ID&V Investigator 'Assign to me' actions can be performed on alerts in 'Recommend to Fail' status

  Background:
    Given I open NetReveal Environment

  Scenario Outline: ID&V Investigator 'Assign to me' actions can be performed on alerts in 'Recommend to Fail' status
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click element by id: "EIMBHFS__AllAlerts_SupplementaryAttributes"
    And I select value: "CDD - IDV" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Recommend to Fail" from dropdown list with name: "STATUS_ID"
    #And I select option value: "<status id>" from dropdown list with name: "STATUS_ID"
    And I clear field with title: "Age in days From"
    And I clear field with title: "Age in days To"
    And I select today date for field: "CREATION_TIMESTAMP_FROM"
    And I click element by id: "Search"
    #And I am searching for all alerts on All Alerts Page
    And I select the first available link on customer All Alerts Page
    And I click on link with text: "Alerts"
    And I clear and enter with alertid: "<id>"
    Then I see value: "Assign to me" in field: " ASSIGNED_TO"
    And I see link with text: "Assign to me"
    When I click on link with text: "Open CDD/KYC Alerts"
    Then I see value: "Assign to me" in field: " ASSIGNED_TO"
    And I see link with text: "Assign to me"
    When I click on link with text: "Summary"
    And I click on Alert button on Summary Page
    Then I see value: "Assign to me" in field: " ASSIGNED_TO"
    And I see link with text: "Assign to me"

    Examples:
      | user                 | id      | status id |
      | test-cddinvestigator | CDDIDV% | 1142      |