@all
@screen
@P2
@CustomerStatusOnAlertSearchScreen
Feature: [EIM SCREENS] Add Customer Status to Search for Customer

  Background:
    Given I open environment
    When I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-6592
  Scenario: GUI verification
    When I select menu option: "Back Office->Subjects->Customers" to call screen
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I enter value: "%0%" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I see following values in dropdown field
      | VALUE       | DROPDOWN FIELD NAME  |
      | Active      | CUSTOMER_STATUS_CODE |
      | Passive     | CUSTOMER_STATUS_CODE |
      | Transferred | CUSTOMER_STATUS_CODE |
    And I select value: "Active" from dropdown list with id: "EIM_SearchCustomer__CUSTOMER_STATUS_CODE"
    And I click button with label: "Search"
    And I add column "Customer Status" to Table
    And I wait here for: "2" seconds
    Then I see following values in table in section with following id
      | VALUE  | FIELD NAME           | ROW NUMBER | SECTION ID                                     |
      | Active | CUSTOMER_STATUS_CODE | 1          | EIM_ListCustomersMatching_interactiveListTable |