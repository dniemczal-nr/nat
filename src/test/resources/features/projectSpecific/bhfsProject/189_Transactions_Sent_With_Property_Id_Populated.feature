#mvn clean verify -Dcucumber.filter.tags="@PRO_189_Transactions_Sent_With_Property_Id_Populated"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_189_Transactions_Sent_With_Property_Id_Populated
@BHFSGEP-5632
@screenshot

Feature: Project Specific - 189 - Transactions sent with property_id populated

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Transactions sent with property_id populated
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<id>" to text field with ValueName: "CUSTOMER_SOURCE_REF_ID"
    And I click element by id: "Search"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    Then I see link with text: "Transaction Summary"
    When I click on link with text: "Transaction"
    And I enter value: "<id>" to text field with ValueName: "SOURCE_TXN_NUM"
    And I enter value: "01/09/2016" to text field with ValueName: "TRANSACTION_DATE_FROM"
    And I click element by id: "Search"
    And I click on link with text: "List View"
    Then I see links with text: "QA3_BHFS_5366_B0001"
    When I click on link with text: "QA3_BHFS_5366_B0001"
    Then I see link with text: "Transaction Summary"
    When I click element by id: "back"
    And I enter value: "<transaction id>" to text field with ValueName: "PROPERTY_ID"
    And I enter value: "01/09/2016" to text field with ValueName: "TRANSACTION_DATE_FROM"
    And I click element by id: "Search"
    And I click on link with text: "List View"
    Then I see links with text: "QA3_BHFS_5366_B0001"
    When I click on link with text: "QA3_BHFS_5366_B0001"
    And I am on Main Menu
    And I open menu item: "Back Office->Transactions"
    And I enter value: "QA3_BHFS_5366_B0001" to text field with ValueName: "SOURCE_TXN_NUM"
    And I enter value: "01/09/2016" to text field: "TRANSACTION_DATE_FROM"
    And I click element by id: "Search"
    And I select the first available Transaction on Transactions Page
    And I am on Main Menu
    And I open menu item: "Back Office->Transactions"
    And I enter value: "<transaction id>" to text field with ValueName: "PROPERTY_ID"
    And I click element by id: "Search"
    And I select the first available Transaction on Transactions Page

    Examples:
      | user  | id             | transaction id     |
      | admin | QA3_BHFS_5366% | QA3_BHFS_5366_0001 |
