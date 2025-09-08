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
    #And I open section with text: "Supplementary Attributes" if it is not opened
    #And I click element by id: "EIM_OtherCustAttributesPartition"
    #And I enter value: "<Customer_CIF>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I enter value: "<Customer_Name>" to text field: "CUSTOMER_NAME"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I navigate to "Alerts" tab on Customer Details Page
    And I navigate to "All Alerts" tab in Subject tab on Customer Details Page
    Then I see value: "Showing 1 to 1 records" in field with id: "EIM_CustomerAlerts_AllAlerts_interactiveListTable_info"
    #Then I see value: "Showing 1 to 1 records" in text field: "EIM_CustomerAlerts_AllAlerts_interactiveListTable_info"
    When I click on link in row: "1" in field "ALERT_IDENTIFIER" in section id: "EIM_CustomerAlerts_AllAlerts"
    Then I assert that following keys and values are present in all matches entries on Wlm Alert Audit Log page:
      | Watchlist | <Watchlist1> |
#    And I assert that following keys and values are present in all matches entries on Wlm Alert Audit Log page:
#      | Watchlist | <Watchlist2> |

    Examples:
      | user  | Customer_Name   | Watchlist1                        | Watchlist2              |
      | admin | Ricardo Rangel  | SSU Internal List                 | SSU Internal List       |
      | admin | Sergei SHOIGU   | SSU Internal List                 | SSU Internal List       |
      | admin | Fatimah Al-Badr | SSU Internal List                 | SSU Internal List       |
      | admin | Samir Zayn      | SAMA Internal List                | SAMA Internal List      |
      | admin | Chantal Laporte | AML Internal List                 | AML Internal List       |
      | admin | Kaitlyn Heaphy  | Sanctions Internal List           | Sanctions Internal List |
      | admin | Alexey Vasilyevich GORDEYEV  | WC NON APPLICABLE SANCTIONS GROUP | AML Internal List       |
      | admin | Vladimir Vladimirovich PUTIN | WC NON APPLICABLE SANCTIONS GROUP | Sanctions Internal List |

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
    Then I see value: "Showing 1 to 1 records" in field with id: "EIM_CustomerAlerts_AllAlerts_interactiveListTable_info"
    When I click on link in row: "1" in field "ALERT_IDENTIFIER" in section id: "EIM_CustomerAlerts_AllAlerts"
#    Then I assert that following keys and values are present in all matches entries on Wlm Alert Audit Log page:
#      | Watchlist | <Watchlist1> |
#    And I assert that following keys and values are present in all matches entries on Wlm Alert Audit Log page:
#      | Watchlist | <Watchlist2> |
#    And I assert that following keys and values are present in all matches entries on Wlm Alert Audit Log page:
#      | Watchlist | <Watchlist3> |

    Examples:
      | user  | Customer_CIF        | Watchlist1                        | Watchlist2              | Watchlist3        |
      | admin | CUSTQA-SNBV8-154005 | WC APPLICABLE SANCTIONS GROUP     | Sanctions Internal List | AML Internal List |
      | admin | CUSTQA-SNBV8-154006 | WC NON APPLICABLE SANCTIONS GROUP | Sanctions Internal List | AML Internal List |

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
    Then I see value: "Showing 2 to 2 records" in field with id: "EIM_CustomerAlerts_AllAlerts_interactiveListTable_info"
    When I click on link in row: "1" in field "ALERT_IDENTIFIER" in section id: "EIM_CustomerAlerts_AllAlerts"
#    Then I assert that following keys and values are present in all matches entries on Wlm Alert Audit Log page:
#      | Watchlist | <Watchlist1> |
#    When I click element by id: "back"
#    And I click on link in row: "2" in field "ALERT_IDENTIFIER" in section id: "EIM_CustomerAlerts_AllAlerts"
#    Then I assert that following keys and values are present in all matches entries on Wlm Alert Audit Log page:
#      | Watchlist | <Watchlist2> |

    Examples:
      | user  | Customer_CIF        | Watchlist1                    | Watchlist2         |
      | admin | CUSTQA-SNBV8-154007 | WC APPLICABLE SANCTIONS GROUP | SSU Internal List  |
      | admin | CUSTQA-SNBV8-154008 | WC APPLICABLE SANCTIONS GROUP | SAMA Internal List |
