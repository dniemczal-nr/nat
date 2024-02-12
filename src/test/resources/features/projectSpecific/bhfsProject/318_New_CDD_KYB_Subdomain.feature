#mvn clean verify -Dcucumber.filter.tags="@PRO_318_New_CDD_KYB_Subdomain"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_318_New_CDD_KYB_Subdomain
@BHFSGEP-3878
@screenshot

Feature: Project Specific - 318 - New 'CDD - KYB' subdomain

  Background:
    Given I open NetReveal Environment

  Scenario Outline: New 'CDD - KYB' subdomain
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authorisation->Domains"
    Then I see link with text: "CDD - Customer Acceptance"
    And I see link with text: "CDD - KYB"
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click element by id: "EIMBHFS__AllAlerts_SupplementaryAttributes"
    And I select value: "CDD - KYB" from dropdown list with name: "DOMAIN_ID"
    And I clear and enter with title: "CDD - KYB"
    And I clear field with title: "Type/Sub-Type"
    When I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I click element by id: "EIM_ChangeAlertType__DOMAIN_ID"
    Then I do not see option value: "CDD - KYB" from dropdown list with name: "DOMAIN_ID"

    Examples:
      | user  | id |
      | admin | c% |