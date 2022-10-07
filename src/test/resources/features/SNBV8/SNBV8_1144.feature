#mvn clean verify -Dcucumber.filter.tags="@SNBV8_1144" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_1144

Feature: SNBV8-1144 - LinkType Does not get validated - Customer with Invalid Link Type is rejected and not found in UI search

  Background:
    Given I open NetReveal Environment

  Scenario Outline: LinkType Does not get validated
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<CustomerId>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    Then I see value: "No records found" in field: "dataTables_empty"

    Examples:
      | CustomerId        | users |
      | AUTO-SNBV8-001144 | admin |