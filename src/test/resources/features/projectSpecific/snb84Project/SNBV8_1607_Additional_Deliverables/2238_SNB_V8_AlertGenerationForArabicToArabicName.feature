#mvn clean verify -Dcucumber.filter.tags="@SNBV8-2238_AlertGenerationForArabicToArabicName" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBv8_1607_AdditionalDeliverables
@SNBV8-2238_AlertGenerationForArabicToArabicName

Feature: SNBV8-2238 - Generate alert for Arabic to Arabic name screening

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Send test messages
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Services Manager->Send Test Message"
    Then I send "1" number of messages with name: "<message>"

    Examples:
      | user  | message                    |
      | admin | SNBV8-2238_AR_CUST_001.txt |
      | admin | SNBV8-2238_AR_CUST_002.txt |
      | admin | SNBV8-2238_AR_CUST_003.txt |

  Scenario Outline: Hit against AML watchlist - main customer and connected party
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    Then I see value: "<cust_name>" in text field with class: "CUST_NAME"
    When I click on tab with label: "Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section id: "EIM_CustomerAlerts_AllAlerts"
    Then I am on WLM Alert Details Page
    And I see value: "AML Internal List" in column: "Watchlist" in table id: "WLM_BatchMatchResult_ListMatches_Limited_EimInt_v47_listTable"

    Examples:
      | user  | cust_id         | cust_name    |
      | admin | AML_CUST_AR_001 | محسن المهيدب |
      | admin | AML_CONN_AR_001 | محسن المهيدب |

  Scenario Outline: Hit against SAMA watchlist
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    Then I see value: "<cust_name>" in text field with class: "CUST_NAME"
    When I click on tab with label: "Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section id: "EIM_CustomerAlerts_AllAlerts"
    Then I am on WLM Alert Details Page
    And I see value: "SAMA Internal List" in column: "Watchlist" in table id: "WLM_BatchMatchResult_ListMatches_Limited_EimInt_v47_listTable"

    Examples:
      | user  | cust_id          | cust_name           |
      | admin | SAMA_CUST_AR_001 | السيدة جيلان آل رفيع |
      | admin | SAMA_CONN_AR_001 | السيدة جيلان آل رفيع |

  Scenario Outline: Hit against Sanction watchlist
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    Then I see value: "<cust_name>" in text field with class: "CUST_NAME"
    When I click on tab with label: "Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section id: "EIM_CustomerAlerts_AllAlerts"
    Then I am on WLM Alert Details Page
    And I see value: "Sanctions Internal List" in column: "Watchlist" in table id: "WLM_BatchMatchResult_ListMatches_Limited_EimInt_v47_listTable"

    Examples:
      | user  | cust_id           | cust_name   |
      | admin | SANCT_CUST_AR_001 | كاظم المهنا |
      | admin | SANCT_CONN_AR_001 | كاظم المهنا |