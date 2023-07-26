#mvn clean verify -Dcucumber.filter.tags="@PRO_267_AML_Alert_Roll_Up" browser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_267_AML_Alert_Roll_Up
@BHFSGEP-6999
@screenshot

Feature: Project Specific - 267 - AML Alert roll up

  Background:
    Given I open NetReveal Environment

  Scenario Outline: AML Alert roll up
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<id>" to text field with ValueName: "CUSTOMER_SOURCE_REF_ID"
    And I click element by id: "Search"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    Then I see link with text: "Alerts"
    When I click on link with text: "Alerts"
    And I clear field Alert Identifier
    And I clear and enter with alertid: "A%"
    Then I see text: "AML - Suspicious Activity" in: " DOMAIN_CODE"
    When I click on link with text: "<alert>"

    Examples:
      | user  | id                | alert           |
      | admin | Cust_DS01_02_6871 | A20230221573438 |
      | admin | Cust_DS03_04_6871 | A20230221573437 |
      | admin | Cust_DS06_6871    | A20230221573436 |
      | admin | Cust_DS07_6871    | A20230221573434 |