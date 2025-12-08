#mvn clean verify -Dcucumber.filter.tags=" @01_RescoreCustomer" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Cdd
@CddCustomers
@01_RescoreCustomer
@TESTAUTOAI-720

Feature: CDD - 001 - Customer - Rescore Customer Action

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Perform Rescore Customer Action and log it on Audit Log
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers on Customers Page
    And I select the first available Customer on Customers Page
    And I navigate to "CDD Risk" tab on Customer Details Page
    And I submit customer for rescore with "<reason>" reason on Customer Details Page
    And I navigate to "Audit Log" tab on Customer Details Page
    Then I assert that remembered comment is present on Audit Log list on Customer Details Page

    Examples:
      | user  | reason                        |
      | admin | Rescore required              |
      | admin | Customer data modified        |
      | admin | Match added to exclusion list |