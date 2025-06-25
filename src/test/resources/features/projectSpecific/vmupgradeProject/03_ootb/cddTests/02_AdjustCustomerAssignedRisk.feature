#mvn clean verify -Dcucumber.filter.tags=" @02_AdjustCustomerAssignedRisk" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Cdd
@CddCustomers
@02_AdjustCustomerAssignedRisk
@TESTAUTOAI-721

Feature: CDD - 002 - Customer - Adjust Customer Assigned Risk Action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Perform Adjust Customer Assigned Risk Action and log it on Audit Log
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers on Customers Page
    And I select the first available Customer on Customers Page
    And I navigate to "CDD Risk" tab on Customer Details Page
    And I adjust the CDD Risk level for Customer with "Other" reason on Customer Details Page
    And I navigate to "Audit Log" tab on Customer Details Page
    Then I assert that remembered comment is present on Audit Log list on Customer Details Page

    Examples:
      | user  |
      | admin |