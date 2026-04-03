#mvn clean verify -Dcucumber.filter.tags="@2762_SNB_V8_AcquisitionOfHistoricalSpecialCases" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBv8_1607_AdditionalDeliverables
@2762_SNB_V8_AcquisitionOfHistoricalSpecialCases

Feature: SNBV8-2762 - Automated Tests for acquisition of Historical Special Cases

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Send test messages
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Services Manager->Send Test Message"
    Then I send "1" number of messages with name: "<message>"

    Examples:
      | user  | message                     |
      | admin | SNBV8-2762_CUST_DEFAULT.txt |

  Scenario Outline: Customer details verification in GUI
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page with waits
    Then I see values in customer summary section:
      | VALUE                                       | FIELD                  |
      | Mikko Nieminen                              | CUST_NAME              |
      | MIG_SR-SP-00013                             | CUSTOMER_SOURCE_REF_ID |
      | 5 Mannerheimintie, Helsinki, Finland    UNK | ADDRESS_FULL           |
      | +358 91234567                               | PHONE                  |
      | SR-SP-00013                                 | TAX_NUMBER             |
      | 04/05/1987                                  | DATE_OF_BIRTH          |
      | 19/07/2024                                  | ACQUISITION_DATE       |
     # | 03/06/2024                                  | ETL_UPD_DATE           |
      | Finland                                     | NATIONALITY            |
    When I click popup field by id: "EIM_CustomerTaxNumbersRO"
    Then I see following values in fields in popup section with name: "SNB_EIM_CustomerTaxNumbersROForm"
      | FIELD NAME                     | VALUE           |
      | CUSTOMER_TAX_NUMBER            | SR-SP-00013     |
      | TAX_NUMBER_TYPE                | Driver License  |
      | CUSTOMER_REGISTRATION_NUMBER   | SR-SP-UNN-00013 |
    #  | SPECIAL_CASE_ID_PLACE_OF_ISSUE | Helsinki        |
    #  | SPECIAL_CASE_ID_EXPIRY_DATE    | 15/11/2025      |
    And I click button with label: "Close" in popup section
    When I click element by id: "SNB_EIM_AssocInfo_TreeViewtab"
    #Then I see customer information: "+358 401234567(Special Case)" in Associated Information section
    When I click on tab with text: "Subjects"
    Then I see value: "SR-SP-CUST-15O" in column: "CIF" in row: "1" in table id: "EIM_CustomerAssociatedCustomers"
    And I see value: "Hiroki Yamada" in column: "Name" in row: "1" in table id: "EIM_CustomerAssociatedCustomers"
    And I see value: "Growth" in column: "Segment" in row: "1" in table id: "EIM_CustomerAssociatedCustomers"
    And I see value: "RETAIL" in column: "Customer Category" in row: "1" in table id: "EIM_CustomerAssociatedCustomers"
    And I see value: "Child Corporation" in column: "Parent/Child of main Subject" in row: "1" in table id: "EIM_CustomerAssociatedCustomers"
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
      | FIELD_NAME         | VALUE           |
      | SUBJECT_NAME       | Mikko Nieminen  |
      | SUBJECT_SRC_REF_ID | MIG_SR-SP-00013 |
      | SUBJECT_TAX_NUMBER | SR-SP-00013     |

    Examples:
      | user  | cust_id         |
      | admin | MIG_SR-SP-00013 |

  Scenario Outline: Send test messages
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Services Manager->Send Test Message"
    Then I send "1" number of messages with name: "<message>"

    Examples:
      | user  | message                    |
      | admin | SNBV8-2762_CUST_CHANGE.txt |

  Scenario Outline: Customer details verification in GUI - after change message
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page with waits
    Then I see values in customer summary section:
      | VALUE                                       | FIELD                  |
      | Mikko Nieminen                              | CUST_NAME              |
      | CHG_MIG-SP-00013                            | CUSTOMER_SOURCE_REF_ID |
      | 5 Mannerheimintie, Helsinki, Finland    UNK | ADDRESS_FULL           |
      | +358 91234567                               | PHONE                  |
      | SR-SP-00013                                 | TAX_NUMBER             |
      | 04/05/1987                                  | DATE_OF_BIRTH          |
      | 19/07/2024                                  | ACQUISITION_DATE       |
      | Finland                                     | NATIONALITY            |
    When I click popup field by id: "EIM_CustomerTaxNumbersRO"
    Then I see following values in fields in popup section with name: "SNB_EIM_CustomerTaxNumbersROForm"
      | FIELD NAME                   | VALUE           |
      | CUSTOMER_TAX_NUMBER          | SR-SP-00013     |
      | TAX_NUMBER_TYPE              | Driver License  |
      | CUSTOMER_REGISTRATION_NUMBER | SR-SP-UNN-00013 |
    And I click button with label: "Close" in popup section
    When I click on tab with text: "Subjects"
    Then I see value: "SR-SP-CUST-15O" in column: "CIF" in row: "1" in table id: "EIM_CustomerAssociatedCustomers"
    And I see value: "Hiroki Yamada" in column: "Name" in row: "1" in table id: "EIM_CustomerAssociatedCustomers"
    And I see value: "Growth" in column: "Segment" in row: "1" in table id: "EIM_CustomerAssociatedCustomers"
    And I see value: "RETAIL" in column: "Customer Category" in row: "1" in table id: "EIM_CustomerAssociatedCustomers"
    And I see value: "Child Corporation" in column: "Parent/Child of main Subject" in row: "1" in table id: "EIM_CustomerAssociatedCustomers"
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
      | FIELD_NAME         | VALUE            |
      | SUBJECT_NAME       | Mikko Nieminen   |
      | SUBJECT_SRC_REF_ID | CHG_MIG-SP-00013 |
      | SUBJECT_TAX_NUMBER | SR-SP-00013      |

    Examples:
      | user  | cust_id          |
      | admin | CHG_MIG-SP-00013 |
