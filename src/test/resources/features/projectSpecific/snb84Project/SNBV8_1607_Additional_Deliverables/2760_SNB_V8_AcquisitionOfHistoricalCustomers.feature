#mvn clean verify -Dcucumber.filter.tags="@2760_SNB_V8_AcquisitionOfHistoricalCustomers" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBv8_1607_AdditionalDeliverables
@2760_SNB_V8_AcquisitionOfHistoricalCustomers

Feature: SNBV8-2760 - Automated Tests for acquisition of Historical Customers

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Send test messages
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Services Manager->Send Test Message"
    Then I send "1" number of messages with name: "<message>"

    Examples:
      | user  | message                     |
      | admin | SNBV8-2760_CUST_DEFAULT.txt |

  Scenario Outline: Customer details verification in GUI
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page with waits
    Then I see values in customer summary section:
      | VALUE                                      | FIELD                  |
      | Riko Hoshino                               | CUST_NAME              |
      | SR-VP-CUST-203                             | CUSTOMER_SOURCE_REF_ID |
      | 2-8-37 Higashisakura, Nagoya, Japan    UNK | ADDRESS_FULL           |
      | +81-52-932-1098                            | PHONE                  |
      | SR-VP-CUST-203                             | TAX_NUMBER             |
      | 21/10/1998                                 | DATE_OF_BIRTH          |
      | 09/12/2022                                 | ACQUISITION_DATE       |
     # | 16/12/2022                                 | ETL_UPD_DATE           |
      | Japan                                      | NATIONALITY            |
    When I click popup field by id: "EIM_CustomerTaxNumbersRO"
    Then I see following values in fields in popup section with name: "SNB_EIM_CustomerTaxNumbersROForm"
      | FIELD NAME                   | VALUE                   |
      | CUSTOMER_TAX_NUMBER          | SR-VP-CUST-203          |
      | TAX_NUMBER_TYPE              | Special Passport        |
      | CUSTOMER_REGISTRATION_NUMBER | UNN-VP-6034567890123456 |
    And I click button with label: "Close" in popup section
    When I click on tab with text: "Subjects"
    Then I see value: "SR-VP-CONN-03" in column: "CIF" in row: "1" in table id: "EIM_CustomerAssociatedCustomers"
    And I see value: "Faisal Issam" in column: "Name" in row: "1" in table id: "EIM_CustomerAssociatedCustomers"
    And I see value: "CONNECTED_PARTY" in column: "Customer Category" in row: "1" in table id: "EIM_CustomerAssociatedCustomers"
    And I see value: "Parent (Owner of)" in column: "Parent/Child of main Subject" in row: "1" in table id: "EIM_CustomerAssociatedCustomers"
    When I click on tab with text: "Alerts"
    And I wait here for: "2" seconds
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section id: "EIM_CustomerAlerts_AllAlerts"
    And I get Alert ID from main content on WLM Alert Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I search remembered Alert on All Alerts Page
    And I select the first available alert on All Alerts Page
    And I click on tab with label: "Subject Details"
    Then I see following values in Subject Details on Alert Details screen
      | FIELD_NAME         | VALUE          |
      | SUBJECT_NAME       | Riko Hoshino   |
      | SUBJECT_SRC_REF_ID | SR-VP-CUST-203 |
      | SUBJECT_TAX_NUMBER | SR-VP-CUST-203 |

    Examples:
      | user  | cust_id        |
      | admin | SR-VP-CUST-203 |

  Scenario Outline: Send test messages
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Services Manager->Send Test Message"
    Then I send "1" number of messages with name: "<message>"

    Examples:
      | user  | message                    |
      | admin | SNBV8-2760_CUST_CHANGE.txt |

  Scenario Outline: Customer details verification in GUI - after change message
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page with waits
    And I wait here for: "2" seconds
    Then I see values in customer summary section:
      | VALUE                                      | FIELD                  |
      | Riko Hoshino                               | CUST_NAME              |
      | CHG-VP-CUST-203                            | CUSTOMER_SOURCE_REF_ID |
      | 2-8-37 Higashisakura, Nagoya, Japan    UNK | ADDRESS_FULL           |
      | +81-52-932-1098                            | PHONE                  |
      | SR-VP-CUST-203                             | TAX_NUMBER             |
      | 21/10/1998                                 | DATE_OF_BIRTH          |
      | 09/12/2022                                 | ACQUISITION_DATE       |
     # | 16/12/2022                                 | ETL_UPD_DATE           |
      | Japan                                      | NATIONALITY            |
    When I click popup field by id: "EIM_CustomerTaxNumbersRO"
    Then I see following values in fields in popup section with name: "SNB_EIM_CustomerTaxNumbersROForm"
      | FIELD NAME                   | VALUE                   |
      | CUSTOMER_TAX_NUMBER          | SR-VP-CUST-203          |
      | TAX_NUMBER_TYPE              | Special Passport        |
      | CUSTOMER_REGISTRATION_NUMBER | UNN-VP-6034567890123456 |
    And I click button with label: "Close" in popup section
    When I click on tab with text: "Subjects"
    Then I see value: "SR-VP-CONN-03" in column: "CIF" in row: "1" in table id: "EIM_CustomerAssociatedCustomers"
    And I see value: "Faisal Issam" in column: "Name" in row: "1" in table id: "EIM_CustomerAssociatedCustomers"
    And I see value: "CONNECTED_PARTY" in column: "Customer Category" in row: "1" in table id: "EIM_CustomerAssociatedCustomers"
    And I see value: "Parent (Owner of)" in column: "Parent/Child of main Subject" in row: "1" in table id: "EIM_CustomerAssociatedCustomers"
    When I click on tab with text: "Alerts"
    And I wait here for: "2" seconds
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section id: "EIM_CustomerAlerts_AllAlerts"
    And I get Alert ID from main content on WLM Alert Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I search remembered Alert on All Alerts Page
    And I select the first available alert on All Alerts Page
    And I click on tab with label: "Subject Details"
    And I refresh the screen
    Then I see following values in Subject Details on Alert Details screen
      | FIELD_NAME         | VALUE           |
      | SUBJECT_NAME       | Riko Hoshino    |
      | SUBJECT_SRC_REF_ID | CHG-VP-CUST-203 |
      | SUBJECT_TAX_NUMBER | SR-VP-CUST-203  |

    Examples:
      | user  | cust_id         |
      | admin | CHG-VP-CUST-203 |
