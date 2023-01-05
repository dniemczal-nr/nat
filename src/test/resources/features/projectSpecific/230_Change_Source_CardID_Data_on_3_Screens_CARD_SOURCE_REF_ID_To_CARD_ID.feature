#mvn clean verify -Dcucumber.filter.tags="@PRO_230_Change_Source_CardID_Data_on_3_Screens_CARD_SOURCE_REF_ID_To_CARD_ID" browser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_230_Change_Source_CardID_Data_on_3_Screens_CARD_SOURCE_REF_ID_To_CARD_ID
@BHFSGEP-6501
@screenshot

Feature: Project Specific - 230 - TRANSACTIONS.CARD_ID field is populated on the Search for Transaction\List View Transactions\Summary Transaction screens

  Background:
    Given I open NetReveal Environment

  Scenario Outline: TRANSACTIONS.CARD_ID field is populated on the Search for Transaction\List View Transactions\Summary Transaction screens
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Transactions"
    And I enter value: "<id>" to text field with ValueName: "SOURCE_TXN_NUM"
    And I click element by id: "Search"
    And I see value: "Card ID" in field: "DataTables_sort_wrapper"
    And I see value: "3.75528E+14" in cell: "10" in row: "1" in section id: "EIMBHFS_TransactionsSearchResult_interactiveListTable_wrapper"
    And I select the first available Transaction on Transactions Page
    Then I see text: "Card ID" in: "pairLeft captionspan_EIMBHFS_CustTxnsSummary_CardId"
    And I see text: "3.75528E+14" in: "pairRight fieldspan_EIMBHFS_CustTxnsSummary_CardId "
    When I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<customer id>" to text field with ValueName: "CUSTOMER_SOURCE_REF_ID"
    And I click element by id: "Search"
    And I get first Customer Name on Customers Page
    And I select the first available Customer on Customers Page
    Then I see link with text: "Transactions"
    When I click on link with text: "Transactions"
    And I click on link with text: "List View"
    Then I see value: "Card ID" in field: "DataTables_sort_wrapper"

    Examples:
      | user  | id                   | customer id |
      | admin | ACN-TXN-TM_V02-00198 | %3725%      |
