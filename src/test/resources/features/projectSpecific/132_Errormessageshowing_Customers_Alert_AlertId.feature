#mvn clean verify -Dcucumber.filter.tags="@PRO_132_Errormessageshowing_Customers_Alert_AlertId" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_132_Errormessageshowing_Customers_Alert_AlertId
@BHFSGEP-3412
@screenshot

Feature: Project Specific - 132 - QA2-8.3: "CFG-81002 unable to determine the route to take..." error message showing for Customers > Alerts > Alert Id

  Background:
    Given I open NetReveal Environment

  Scenario Outline: error message showing for Customers > Alerts > Alert Id
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<id>" to text field with Id: "EIMBHFS_SearchCustomer__EIMBHFS_SearchCustomerSourceRefId"
    And I click element by id: "Search"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    And I click on link with text: "<screen>"
    And I clear and enter with alertid: "R"
    Then I see links with title: "Alert Identifier"
    When I click on link with text: "Open CDD/KYC Alerts"
    And I see text: "CDD - Customer Acceptance" in : " DOMAIN_CODE"
    Then I see links with title: "Alert Identifier"
    When I click on link with text: "Open WLM Alerts"
    Then I see links with title: "Alert Identifier"
    And I see text: "Sanctions & PEP" in : " DOMAIN_CODE"

    Examples:
      | user  | screen | id        |
      | admin | Alerts | RT_1240_% |