#mvn clean verify -Dcucumber.filter.tags="@PRO_103_ID&V_newCustomerCategoryCode_IDVReview"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@Smoke
@NetRevealGenericPermissionsCdd
@PRO_103_ID&V_newCustomerCategoryCode_IDVReview
@BHFSGEP-3054
@screenshot

Feature: Project Specific - 103 - ID&V new Customer Category Code - 'IDV-Review'

  Background:
    Given I open NetReveal Environment

  Scenario Outline: ID&V new Customer Category Code - 'IDV-Review'
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I click element by id: "EIMBHFS_OtherCustAttributesPartition"
    And I select value: "IDV-Review" from dropdown list with name: "CUSTOMER_CATEGORY_CODE"
    And I am searching for all customers
    Then I see values: "IDV-Review" in field: " CUSTOMER_CATEGORY"
    When I select the first available Customer on Customers Page
    Then I see link with text: "Biographical Summary"
    And I see link with text: "ID&V"
    And I see value: "IDV-Review" in field: "sectionContent"
    When I click element by id: "back"
    And I select value: "Prospect" from dropdown list with name: "CUSTOMER_CATEGORY_CODE"
    And I am searching for all customers
    And I select the first available Customer on Customers Page
    Then I see link with text: "Summary"
    And I see value: "Prospect" in field: "sectionContent"

    Examples:
      | user  |
      | admin |