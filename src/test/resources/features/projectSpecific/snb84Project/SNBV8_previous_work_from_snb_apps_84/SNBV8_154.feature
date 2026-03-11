#mvn clean verify -Dcucumber.filter.tags="@SNBV8_154" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBV8
@SNBV8_154

Feature: SNBV8-154 - Alert distribution - Alert Rollup validation when matches found in WLM Watchlists

  Background:
    Given I open NetReveal Environment

  @SNBV8_154a
  Scenario Outline: Alert distribution - Alert Rollup - One Alert Two Matches - SSU - SAMA - AML - Sanction
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<Customer_Name>" to text field: "CUSTOMER_NAME"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I navigate to "Alerts" tab on Customer Details Page
    And I navigate to "All Alerts" tab in Subject tab on Customer Details Page
    And I wait here for: "2" seconds
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section id: "EIM_CustomerAlerts_AllAlerts"
    Then I see value: "<Watchlist1>" in column: "Watchlist" in table id: "WLM_BatchMatchResult_ListMatches_Limited_EimInt_v47_listTable"
    And I see value: "<Watchlist2>" in column: "Watchlist" in table id: "WLM_BatchMatchResult_ListMatches_Limited_EimInt_v47_listTable"

    Examples:
      | user  | Customer_Name             | Watchlist1                        | Watchlist2              |
      | admin | Ricardo Rangel            | SSU Internal List                 | SSU Internal List       |
      | admin | Samir Zayn                | SAMA Internal List                | SAMA Internal List      |
      | admin | Chantal Laporte           | AML Internal List                 | AML Internal List       |
      | admin | Kaitlyn Heaphy            | Sanctions Internal List           | Sanctions Internal List |


  @SNBV8_154a
  Scenario Outline: Alert distribution - Alert Rollup - One Alert Two Matches - SSU - SAMA - AML - Sanction
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<Customer_Name>" to text field: "CUSTOMER_NAME"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I navigate to "Alerts" tab on Customer Details Page
    And I navigate to "All Alerts" tab in Subject tab on Customer Details Page
    And I wait here for: "2" seconds
    And I reset results to default view
    And I enter value: "wc" to filter field with title: "Description" 
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section id: "EIM_CustomerAlerts_AllAlerts"
    Then I see value: "<Watchlist1>" in column: "Watchlist" in table id: "WLM_BatchMatchResult_ListMatches_Limited_EimInt_v47_listTable"
    And I see value: "<Watchlist2>" in column: "Watchlist" in table id: "WLM_BatchMatchResult_ListMatches_Limited_EimInt_v47_listTable"

    Examples:
      | user  | Customer_Name             | Watchlist1                        | Watchlist2              |
      | admin | Sergey Viktorovich LAVROV | WC NON APPLICABLE SANCTIONS GROUP | AML Internal List       |
      | admin | Ioan MURESAN              | WC NON APPLICABLE SANCTIONS GROUP | Sanctions Internal List |

  @SNBV8_154b_msg
  Scenario Outline:
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Services Manager->Send Test Message"
    Then I send "1" number of messages with name: "<message>"

    Examples:
      | user  | message                   |
      | admin | SNBV8-154_CUSTOMER_01.txt |
      | admin | SNBV8-154_CUSTOMER_02.txt |

  @SNBV8_154b
  Scenario Outline: Alert distribution - Alert Rollup - One Alert Three Matches - WC Applicable, AML and Sanctions - WC Non Applicable, AML and Sanctions
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I click element by id: "EIM_OtherCustAttributesPartition"
    And I enter value: "<Customer_CIF>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I navigate to "Alerts" tab on Customer Details Page
    And I navigate to "All Alerts" tab in Subject tab on Customer Details Page
    And I reset results to default view
    And I enter value: "wc" to filter field with title: "Description"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section id: "EIM_CustomerAlerts_AllAlerts"
    Then I see value: "<Watchlist1>" in column: "Watchlist" in table id: "WLM_BatchMatchResult_ListMatches_Limited_EimInt_v47_listTable"
    And I see value: "<Watchlist2>" in column: "Watchlist" in table id: "WLM_BatchMatchResult_ListMatches_Limited_EimInt_v47_listTable"
    And I see value: "<Watchlist3>" in column: "Watchlist" in table id: "WLM_BatchMatchResult_ListMatches_Limited_EimInt_v47_listTable"

    Examples:
      | user  | Customer_CIF        | Watchlist1                        | Watchlist2        | Watchlist3              |
      | admin | SKT_CUST_ID_154_001 | WC APPLICABLE SANCTIONS GROUP     | AML Internal List | Sanctions Internal List |
      | admin | SKT_CUST_ID_154_002 | WC NON APPLICABLE SANCTIONS GROUP | AML Internal List | Sanctions Internal List |

  @SNBV8_154c_msg
  Scenario Outline:
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Services Manager->Send Test Message"
    Then I send "1" number of messages with name: "<message>"

    Examples:
      | user  | message                   |
      | admin | SNBV8-154_CUSTOMER_03.txt |
      | admin | SNBV8-154_CUSTOMER_04.txt |

    @SNBV8_154c
  Scenario Outline: Alert distribution - Alert Rollup - Two Alert One Match - WC Applicable, SSU - WC Applicable, SAMA
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I click element by id: "EIM_OtherCustAttributesPartition"
    And I enter value: "<Customer_CIF>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I navigate to "Alerts" tab on Customer Details Page
    And I navigate to "All Alerts" tab in Subject tab on Customer Details Page
    And I reset results to default view
    And I filter results by "Type/Sub-Type" column with "<Type1>" value
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section id: "EIM_CustomerAlerts_AllAlerts"
    Then I see value: "<Watchlist1>" in column: "Watchlist" in table id: "WLM_BatchMatchResult_ListMatches_Limited_EimInt_v47_listTable"
    When I click element by id: "back"
    And I reset results to default view
    And I enter value: "wc" to filter field with title: "Description"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section id: "EIM_CustomerAlerts_AllAlerts"
    Then I see value: "<Watchlist2>" in column: "Watchlist" in table id: "WLM_BatchMatchResult_ListMatches_Limited_EimInt_v47_listTable"

    Examples:
      | user  | Customer_CIF        | Watchlist1         | Watchlist2                    | Type1    |
      | admin | SKT_CUST_ID_154_003 | SAMA Internal List | WC APPLICABLE SANCTIONS GROUP | SAMA WLM |
      | admin | SKT_CUST_ID_154_004 | SSU Internal List  | WC APPLICABLE SANCTIONS GROUP | SSU WLM  |