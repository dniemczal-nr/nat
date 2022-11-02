#mvn clean verify -Dcucumber.filter.tags="@PRO_204_Same_Creditcard_Booked_HighRiskPartners_Negative_Test_For_Condition2" browser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_204_Same_Creditcard_Booked_HighRiskPartners_Negative_Test_For_Condition2
@BHFSGEP-5876
@BHFSGEP-5877
@screenshot

Feature: Project Specific - 204 - Same Credit card booked for High Risk partners - Negative test for condition 2

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Same Credit card booked for High Risk partners - Negative test for condition 2
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<id>" to text field with ValueName: "CUSTOMER_SOURCE_REF_ID"
    And I click element by id: "EIMBHFS_OtherCustAttributesPartition"
    And I select value: "<customerType>" from dropdown list with name: "CUSTOMER_TYPE_CODE"
    And I click element by id: "Search"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    And I click on link with text: "Alerts"
    Then I see link with text: "All Alerts"
    When I click on link with text: "Open AML Alerts"
    Then I see text: "No records found" in: "dataTables_empty"

    Examples:
      | user  | id          | customerType |
      | admin | %3730_5876% | Personal     |
      | admin | %3730_5876% | Corporate    |
      | admin | %5877_02%   | Personal     |
      | admin | %5877_02%   | Corporate    |
