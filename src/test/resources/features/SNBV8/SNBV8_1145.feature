#mvn clean verify -Dcucumber.filter.tags="@SNBV8_1145" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_1145

Feature: SNBV8-1145 - Connected Party does not get screened - Alerting for connected parties is working

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Connected Party does not get screened
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<CustomerId>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I navigate to "Alerts" tab on Customer Details Page
    And I navigate to "All Alerts" tab in Subject tab on Customer Details Page
    Then I see value: "Showing 1 to 1 records" in text field: "EIM_CustomerAlerts_AllAlerts_interactiveListTable_info"
    When I click on link in row: "1" in field "ALERT_IDENTIFIER sorting_1" in section id: "EIM_CustomerAlerts_AllAlerts"
    Then I see value: "Assemble and View Alert Information" in text field: "EIM_AssembleViewAlertInformationtab"

    Examples:
      | users | CustomerId        |
      | admin | AUTO-SNBV8-001145 |