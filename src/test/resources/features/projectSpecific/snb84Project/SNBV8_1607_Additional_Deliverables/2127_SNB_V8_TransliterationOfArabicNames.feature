#mvn clean verify -Dcucumber.filter.tags="@SNBV8-2127_TransliterationOfArabicNames" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBv8_1607_AdditionalDeliverables
@SNBV8-2127_TransliterationOfArabicNames

Feature: SNBV8-2127 - Transliteration of all screening fields

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Send test messages
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Services Manager->Send Test Message"
    Then I send "1" number of messages with name: "<message>"

    Examples:
      | user  | message                         |
      | admin | SNBV8-2127_TRANSLIT_MSG_001.txt |
      | admin | SNBV8-2127_TRANSLIT_MSG_002.txt |
      | admin | SNBV8-2127_TRANSLIT_MSG_003.txt |
      | admin | SNBV8-2127_TRANSLIT_MSG_004.txt |
      | admin | SNBV8-2127_TRANSLIT_MSG_005.txt |
      | admin | SNBV8-2127_TRANSLIT_MSG_006.txt |
      | admin | SNBV8-2028_CUST_MSG_001.txt |
      | admin | SNBV8-2028_CUST_MSG_002.txt |
      | admin | SNBV8-2028_CUST_MSG_003.txt |

  Scenario Outline: Hit on Watchlist (Customer Name is on Watchlist, Arabic name is not on Watchlist)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    Then I see value: "<cust_name>" in text field with class: "CUST_NAME"
    When I click element by id: "EIM_SubjectDetAlertsHeadAlertstab"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section id: "EIM_CustomerAlerts_AllAlerts"
    Then I am on WLM Alert Details Page

    Examples:
      | user  | cust_id                   | cust_name    |
      | admin | TRANSLIT-MAIN-CUST-MS-001 | Salma Rami   |

  Scenario Outline: Hit on Watchlist (Customer Name is blank, Arabic name is on Watchlist)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    Then I see value: "<cust_name>" in text field with class: "CUST_NAME"
    When I click element by id: "EIM_SubjectDetAlertsHeadAlertstab"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section id: "EIM_CustomerAlerts_AllAlerts"
    Then I am on WLM Alert Details Page

    Examples:
      | user  | cust_id                   | cust_name    |
      | admin | TRANSLIT-MAIN-CUST-MS-002 | Rania Khalil |

  Scenario Outline: No hit on Watchlist (Customer Name is not on Watchlist, Arabic name is on Watchlist)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    Then I see value: "<cust_name>" in text field with class: "CUST_NAME"
    When I click element by id: "EIM_SubjectDetAlertsHeadAlertstab"
    Then I do not see any value in section id: "EIM_CustomerAlerts_AllAlerts"

    Examples:
      | user  | cust_id                   | cust_name        |
      | admin | TRANSLIT-MAIN-CUST-MS-003 | Henrik Lundqvist |

  Scenario Outline: No hit on Watchlist (Customer Name is blank, Arabic name is not on Watchlist)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    Then I see value: "<cust_name>" in text field with class: "CUST_NAME"
    When I click element by id: "EIM_SubjectDetAlertsHeadAlertstab"
    Then I do not see any value in section id: "EIM_CustomerAlerts_AllAlerts"

    Examples:
      | user  | cust_id                   | cust_name        |
      | admin | TRANSLIT-MAIN-CUST-MS-004 | Test name        |

  Scenario Outline: Connected Party with no hit on Watchlist (Connected party name is not on Watchlist, Arabic name is on Watchlist)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    Then I see value: "<cust_name>" in text field with class: "CUST_NAME"
    When I click element by id: "EIM_SubjectDetAlertsHeadAlertstab"
    Then I do not see any value in section id: "EIM_CustomerAlerts_AllAlerts"

    Examples:
      | user  | cust_id                   | cust_name        |
      | admin | CONNECTED-CUST-MS-001     | CONNECTED-001    |

  Scenario Outline: Connected Party with Wathchlist hit (Connected party name is blank, Arabic name is on Watchlist)
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    Then I see value: "<cust_name>" in text field with class: "CUST_NAME"
    When I click element by id: "EIM_SubjectDetAlertsHeadAlertstab"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section id: "EIM_CustomerAlerts_AllAlerts"
    Then I am on WLM Alert Details Page

    Examples:
      | user  | cust_id               | cust_name   |
      | admin | CONNECTED-CUST-MS-002 | Nour Khalil |
