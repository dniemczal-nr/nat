#mvn clean verify -Dcucumber.filter.tags="@SNBV8-2237_AlertGenerationOnConnectedParties" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBv8_1607_AdditionalDeliverables
@SNBV8-2237_AlertGenerationOnConnectedParties

Feature: SNBV8-2237 - Generate alert on Connected Parties

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Send test messages
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Services Manager->Send Test Message"
    Then I send "1" number of messages with name: "<message>"

    Examples:
      | user  | message                 |
      | admin | SNBV8-2237_CUST_001.txt |
      | admin | SNBV8-2237_CUST_002.txt |
      | admin | SNBV8-2237_CUST_003.txt |
      | admin | SNBV8-2237_CUST_004.txt |
      | admin | SNBV8-2237_CUST_005.txt |
      | admin | SNBV8-2237_CUST_006.txt |

  Scenario Outline: Hit against AML watchlist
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
      | admin | AML_CONN-MS-001 | Faisal Issam |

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
      | user  | cust_id          | cust_name          |
      | admin | SAMA_CONN-MS-001 | Mohammad Al-Otaibi |

  Scenario Outline: Hit against SSU watchlist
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
    And I see value: "SSU Internal List" in column: "Watchlist" in table id: "WLM_BatchMatchResult_ListMatches_Limited_EimInt_v47_listTable"

    Examples:
      | user  | cust_id         | cust_name        |
      | admin | SSU_CONN-MS-001 | Eric Kambs-Tröst |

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
      | user  | cust_id           | cust_name    |
      | admin | SANCT_CONN-MS-001 | Ali Al-Saleh |

  Scenario Outline: Hit against World Check watchlist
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
    And I see value: "WC APPLICABLE SANCTIONS GROUP" in column: "Watchlist" in table id: "WLM_BatchMatchResult_ListMatches_Limited_EimInt_v47_listTable"

    Examples:
      | user  | cust_id         | cust_name               |
      | admin | WCA_CONN-MS-001 | Jonathan Nathaniel MOYO |

  Scenario Outline: Hit against World Check watchlist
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
    And I see value: "WC NON APPLICABLE SANCTIONS GROUP" in column: "Watchlist" in table id: "WLM_BatchMatchResult_ListMatches_Limited_EimInt_v47_listTable"

    Examples:
      | user  | cust_id          | cust_name                          |
      | admin | WCNA_CONN-MS-001 | Augusto Jose Ramon PINOCHET UGARTE |