#mvn clean verify -Dcucumber.filter.tags="@PRO_150_Realtimemessage_WithnoDoubleQuotes" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_150_Realtimemessage_WithnoDoubleQuotes
@BHFSGEP-3851
@screenshot

Feature: Project Specific - 150 - Real time message with no " in any field

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Real time message with no " in any field
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter double quotes value: "<name>" to text field with Id : "EIMBHFS_SearchCustomer__EIMBHFS_SearchCustomerName_7"
    And I click element by id: "Search"
    Then I see text: "No records found" in : "dataTables_empty"


    Examples:
      | user  | name                  |
      | admin | Sherlock No Quotation |
