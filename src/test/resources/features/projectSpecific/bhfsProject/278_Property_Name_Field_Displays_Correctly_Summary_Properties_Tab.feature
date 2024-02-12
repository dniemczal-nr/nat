#mvn clean verify -Dcucumber.filter.tags="@PRO_278_Property_Name_Field_Displays_Correctly_Summary_Properties_Tab"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_278_Property_Name_Field_Displays_Correctly_Summary_Properties_Tab
@BHFSGEP-7196
@screenshot

Feature: Project Specific - 278 - Property Name field displays correctly in Summary > Properties tab

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Property Name field displays correctly in Summary > Properties tab
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<id>" to text field with ValueName: "CUSTOMER_SOURCE_REF_ID"
    And I click element by id: "Search"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    Then I see text: "Connected Party" in: "pairRight fieldspan_EIMBHFS_CustomerCategoryDesc "
    And I see link with text: "Properties"
    And I see link with text: "Property ID"
    And I see link with text: "Property Name"
    And I see link with text: "BHFSGEP-4884_RT_1_CPUB4"
    When I click on link with text: "BHFSGEP-4884_RT_1_CPUB4"
    Then I see link with text: "Account Holders"
    And I see link with text: "Customer ID"
    And I see link with text: "Account Holder Name"
    And I see link with text: "BHFSGEP-4884_RT_1_CPUB1"

    Examples:
      | user  | id                      |
      | admin | BHFSGEP-4884_RT_1_CPUB1 |