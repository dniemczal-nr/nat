#mvn clean verify -Dcucumber.filter.tags="@PRO_176_RemovingNotnull_AccountID_TransactionsTable"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_176_RemovingNotnull_AccountID_TransactionsTable
@BHFSGEP-5280
@screenshot

Feature: Project Specific - 176 - Removing Not-null constraint for Account ID in the Transactions Table

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Removing Not-null constraint for Account ID in the Transactions Table
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<id>" to text field with ValueName: "CUSTOMER_SOURCE_REF_ID"
    And I click element by id: "Search"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    Then I see link with text: "Transaction Summary"
    When I click on link with text: "Transactions"
    And I enter value: "<transaction id>" to text field with ValueName: "SOURCE_TXN_NUM"
    And I enter value: "01/09/2012" to text field with ValueName: "TRANSACTION_DATE_FROM"
    And I click element by id: "Search"
    And I click on link with text: "List View"
    Then I see links with text: "Trx of Customer 5253"
    And I see links with text: "Customer 5253"
    When I click first link on table with id: "Trx of Customer 5253"
    Then I see value: "Account ID" in field: "Account ID"
    When I click element by id: "back"
    And I click on link with text: "Cross Filter View"
    Then I see links with text: "Trx of Customer 5253"
    And I see links with text: "Customer 5253"
    When I click first link on table with id: "dcDataTable"
    Then I see value: "Account ID" in field: "Account ID"

    Examples:
      | user  | id                   | transaction id |
      | admin | Customer 5253_00003% | %5253%         |
