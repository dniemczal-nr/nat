#mvn clean verify -Dcucumber.filter.tags="@2762_SNB_V8_AcquisitionOfHistoricalSpecialCases" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBv8_1607_AdditionalDeliverables
@2762_SNB_V8_AcquisitionOfHistoricalSpecialCases

Feature: SNBV8-2762 Automated Tests for acquisition of Historical Special Cases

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
    And I select the first available Customer on Customers Page
    Then I see values in customer summary section:
      | VALUE                                       | FIELD            |
      | Mikko Nieminen                              | CUST_NAME        |
      | 5 Mannerheimintie, Helsinki, Finland    UNK | ADDRESS_FULL     |
      | +358 91234567                               | PHONE            |
      | SR-SP-00013                                 | TAX_NUMBER       |
      | 04/05/1987                                  | DATE_OF_BIRTH    |
      | 19/07/2024                                  | ACQUISITION_DATE |
      | 03/06/2024                                  | ETL_UPD_DATE     |
    When I click popup field by id: "EIM_CustomerTaxNumbersRO"
    Then I see following values in fields in popup section with name: "SNB_EIM_CustomerTaxNumbersROForm"
      | FIELD NAME                     | VALUE           |
      | CUSTOMER_TAX_NUMBER            | SR-SP-00013     |
      | TAX_NUMBER_TYPE                | Driver License  |
      | CUSTOMER_REGISTRATION_NUMBER   | SR-SP-UNN-00013 |
      | SPECIAL_CASE_ID_PLACE_OF_ISSUE | Helsinki        |
      | SPECIAL_CASE_ID_EXPIRY_DATE    | 15/11/2025      |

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
    And I select the first available Customer on Customers Page
    Then I see values in customer summary section:
      | VALUE                                   | FIELD            |
      | Mikko Nieminen                          | CUST_NAME        |
      | 13 Teststreet, Helsinki, Finland    UNK | ADDRESS_FULL     |
      | +358 791234467                          | PHONE            |
      | SR-SP-00013                             | TAX_NUMBER       |
      | 11/11/1987                              | DATE_OF_BIRTH    |
      | 19/07/2024                              | ACQUISITION_DATE |
      | 03/06/2024                              | ETL_UPD_DATE     |
    When I click popup field by id: "EIM_CustomerTaxNumbersRO"
    Then I see following values in fields in popup section with name: "SNB_EIM_CustomerTaxNumbersROForm"
      | FIELD NAME                     | VALUE             |
      | CUSTOMER_TAX_NUMBER            | SR-SP-00013       |
      | TAX_NUMBER_TYPE                | Passport          |
      | CUSTOMER_REGISTRATION_NUMBER   | CHANGED-UNN-00013 |
      | SPECIAL_CASE_ID_PLACE_OF_ISSUE | Helsinki          |
      | SPECIAL_CASE_ID_EXPIRY_DATE    | 15/11/2025        |

    Examples:
      | user  | cust_id         |
      | admin | MIG_SR-SP-00013 |