#mvn clean verify -Dcucumber.filter.tags="@PRO_128_CDDSupervisor_Assigntome_actions_not_allalertstatuses"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@Smoke_Tests
@PRO_128_CDDSupervisor_Assigntome_actions_not_allalertstatuses
@BHFSGEP-3570
@screenshot

Feature: Project Specific - 128 - ID&V Investigator 'Assign to me' actions is not available to be performed for non 'Recommend to Fail' and 'Recommend to Pass' statuses

  Background:
    Given I open NetReveal Environment

  Scenario Outline: ID&V Investigator 'Assign to me' actions is not available to be performed for non 'Recommend to Fail' and 'Recommend to Pass' statuses
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click element by id: "EIMBHFS__AllAlerts_SupplementaryAttributes"
    And I select value: "CDD - IDV" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New (IDV)" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I select the first available link on customer All Alerts Page
    And I click on link with text: "Alerts"
    Then I do not see link with text: "Assign to me"
    When I click on link with text: "Open CDD/KYC Alerts"
    Then I do not see link with text: "Assign to me"
    And I click on link with text: "Summary"
    And I click on Alert button on Summary Page
    Then I do not see link with text: "Assign to me"

    Examples:
      | user                 | id |
      | test-cddinvestigator | c% |