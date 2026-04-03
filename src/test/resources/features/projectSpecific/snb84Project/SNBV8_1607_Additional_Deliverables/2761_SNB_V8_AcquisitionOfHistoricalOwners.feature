#mvn clean verify -Dcucumber.filter.tags="@2761_SNB_V8_AcquisitionOfHistoricalOwners" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBv8_1607_AdditionalDeliverables
@2761_SNB_V8_AcquisitionOfHistoricalOwners

Feature: SNBV8-2761 - Automated Tests for acquisition of Historical Owners

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Send test messages
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Services Manager->Send Test Message"
    Then I send "1" number of messages with name: "<message>"

    Examples:
      | user  | message                     |
      | admin | SNBV8-2761_CUST_DEFAULT.txt |

  Scenario Outline: Customer details verification in GUI
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page with waits
    Then I see values in customer summary section:
      | VALUE                              | FIELD                  |
      | Emily Brown                        | CUST_NAME              |
      | MIG_SR-OWN-0018EB                  | CUSTOMER_SOURCE_REF_ID |
      | 200 King St, Toronto, Canada    CA | ADDRESS_FULL           |
      | +123 44455588                      | PHONE                  |
      | SR-OWN-0018EB                      | TAX_NUMBER             |
      | 13/11/1989                         | DATE_OF_BIRTH          |
      | 13/06/2024                         | ACQUISITION_DATE       |
      | Canada                             | NATIONALITY            |
    When I click popup field by id: "EIM_CustomerTaxNumbersRO"
    Then I see following values in fields in popup section with name: "SNB_EIM_CustomerTaxNumbersROForm"
      | FIELD NAME                   | VALUE                   |
      | CUSTOMER_TAX_NUMBER          | SR-OWN-0018EB           |
      | TAX_NUMBER_TYPE              | Special Passport        |
      | CUSTOMER_REGISTRATION_NUMBER | SR-OWNER-UNN-4343434343 |
     # | CORP_REP_ID_PLACE_OF_ISSUE   | Toronto                 |
     # | CORP_REP_ID_EXPIRY_DATE      | 08/03/2033              |
    And I click button with label: "Close" in popup section
    When I click on tab with text: "Subjects"
    Then I see value: "SR-OWN-CUS-18" in column: "CIF" in row: "1" in table id: "EIM_CustomerAssociatedCustomers"
    And I see value: "Natsuki Hoshino" in column: "Name" in row: "1" in table id: "EIM_CustomerAssociatedCustomers"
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
      | FIELD_NAME         | VALUE             |
      | SUBJECT_NAME       | Emily Brown       |
      | SUBJECT_SRC_REF_ID | MIG_SR-OWN-0018EB |
      | SUBJECT_TAX_NUMBER | SR-OWN-0018EB     |

    Examples:
      | user  | cust_id           |
      | admin | MIG_SR-OWN-0018EB |

  Scenario Outline: Send test messages
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Services Manager->Send Test Message"
    Then I send "1" number of messages with name: "<message>"

    Examples:
      | user  | message                    |
      | admin | SNBV8-2761_CUST_CHANGE.txt |

  Scenario Outline: Customer details verification in GUI - after change message
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page with waits
    And I wait here for: "2" seconds
    Then I see values in customer summary section:
      | VALUE                              | FIELD                  |
      | Emily Brown                        | CUST_NAME              |
      | MIG_CHG-OWN-0018EB                 | CUSTOMER_SOURCE_REF_ID |
      | 200 King St, Toronto, Canada    CA | ADDRESS_FULL           |
      | +123 44455588                      | PHONE                  |
      | SR-OWN-0018EB                      | TAX_NUMBER             |
      | 13/11/1989                         | DATE_OF_BIRTH          |
      | 13/06/2024                         | ACQUISITION_DATE       |
      | Canada                             | NATIONALITY            |
    When I click popup field by id: "EIM_CustomerTaxNumbersRO"
    Then I see following values in fields in popup section with name: "SNB_EIM_CustomerTaxNumbersROForm"
      | FIELD NAME                   | VALUE                   |
      | CUSTOMER_TAX_NUMBER          | SR-OWN-0018EB           |
      | TAX_NUMBER_TYPE              | Special Passport        |
      | CUSTOMER_REGISTRATION_NUMBER | SR-OWNER-UNN-4343434343 |
   #   | CORP_REP_ID_PLACE_OF_ISSUE   | Toronto                 |
   #   | CORP_REP_ID_EXPIRY_DATE      | 08/03/2033              |
    And I click button with label: "Close" in popup section
    When I click on tab with text: "Subjects"
    Then I see value: "SR-OWN-CUS-18" in column: "CIF" in row: "1" in table id: "EIM_CustomerAssociatedCustomers"
    And I see value: "Natsuki Hoshino" in column: "Name" in row: "1" in table id: "EIM_CustomerAssociatedCustomers"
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
      | FIELD_NAME         | VALUE              |
      | SUBJECT_NAME       | Emily Brown        |
      | SUBJECT_SRC_REF_ID | MIG_CHG-OWN-0018EB |
      | SUBJECT_TAX_NUMBER | SR-OWN-0018EB      |

    Examples:
      | user  | cust_id            |
      | admin | MIG_CHG-OWN-0018EB |
