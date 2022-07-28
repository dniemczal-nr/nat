#mvn clean verify -Dcucumber.filter.tags="@PRO_149_Realtimemessage_WiththeDoubleQuotes" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_149_Realtimemessage_WiththeDoubleQuotes
@BHFSGEP-3850
@screenshot

Feature: Project Specific - 149 - Real time message having one field( e.g.: CustomerName) with the double quotes (") in the value

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Real time message having one field( e.g.: CustomerName) with the double quotes (") in the value
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter double quotes value: "<name>" to text field with Id : "EIMBHFS_SearchCustomer__EIMBHFS_SearchCustomerName_7"
    And I click element by id: "Search"
    And I get first Customer Name on Customers Page
    Then I see link with text: "<name>"
    When I select the first available Customer on Customers Page

    Examples:
      | user  | name      |
      | admin | Sam Smith |
