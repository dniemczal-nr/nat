#mvn clean verify -Dcucumber.filter.tags=@SNBv8_2039_SNB_V8_PhoneNumberFormatOnCustomerDetailsScreen -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=

@SNBv8_1607_AdditionalDeliverables
@SNBv8_2039_SNB_V8_PhoneNumberFormatOnCustomerDetailsScreen

Feature: SNBV8-2039 - Phone number in Customer details screen has -- in prefix

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Send test messages
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Services Manager->Send Test Message"
    Then I send "1" number of messages with name: "<message>"

    Examples:
      | user  | message                |
      | admin | SNBV8-2039_MSG_001.txt |
      | admin | SNBV8-2039_MSG_002.txt |
      | admin | SNBV8-2039_MSG_003.txt |
      | admin | SNBV8-2039_MSG_004.txt |
  @MStag
  Scenario Outline: Customer with empty country code and empty area code
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    Then I see value: "<full_phone_number>" in text field with class: "PHONE"
    When I click element by id: "SNB_EIM_AssocInfo_TreeViewtab"
    And I click popup field by id: "popup_SNB_EIM_AssocInfo_PhoneNodebranch0__SNB_EIM_NODETITLE__SNB_EIM_EditAssociatedInformationCustomerPhones"
    Then I see value: "<phone_number>" in text field with class: "PHONENUMBER"
    And I do not see any value in text field with class: "COUNTRYCODE"
    And I do not see any value in text field with class: "AREACODE"

    Examples:
      | user  | cust_id   | full_phone_number | phone_number |
      | admin | SKTID_001 | 1113113113        | 1113113113   |
  @MStag
  Scenario Outline: Customer with filled country code and empty area code
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    Then I see value: "<full_phone_number>" in text field with class: "PHONE"
    When I click element by id: "SNB_EIM_AssocInfo_TreeViewtab"
    And I click popup field by id: "popup_SNB_EIM_AssocInfo_PhoneNodebranch0__SNB_EIM_NODETITLE__SNB_EIM_EditAssociatedInformationCustomerPhones"
    Then I see value: "<phone_number>" in text field with class: "PHONENUMBER"
    Then I see value: "<country_code>" in text field with class: "COUNTRYCODE"
    And I do not see any value in text field with class: "AREACODE"

    Examples:
      | user  | cust_id   | full_phone_number | country_code | phone_number |
      | admin | SKTID_002 | SE-1113113113     | SE           | 1113113113   |
  @MStag
  Scenario Outline: Customer with filled country code and filled area code
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    Then I see value: "<full_phone_number>" in text field with class: "PHONE"
    When I click element by id: "SNB_EIM_AssocInfo_TreeViewtab"
    And I click popup field by id: "popup_SNB_EIM_AssocInfo_PhoneNodebranch0__SNB_EIM_NODETITLE__SNB_EIM_EditAssociatedInformationCustomerPhones"
    Then I see value: "<phone_number>" in text field with class: "PHONENUMBER"
    Then I see value: "<country_code>" in text field with class: "COUNTRYCODE"
    Then I see value: "<area_code>" in text field with class: "AREACODE"

    Examples:
      | user  | cust_id   | full_phone_number | country_code | area_code | phone_number |
      | admin | SKTID_003 | SE-13-1113113113  | SE           | 13        | 1113113113   |
  @MStag
  Scenario Outline: Customer with empty country code and filled area code
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    Then I see value: "<full_phone_number>" in text field with class: "PHONE"
    When I click element by id: "SNB_EIM_AssocInfo_TreeViewtab"
    And I click popup field by id: "popup_SNB_EIM_AssocInfo_PhoneNodebranch0__SNB_EIM_NODETITLE__SNB_EIM_EditAssociatedInformationCustomerPhones"
    Then I see value: "<phone_number>" in text field with class: "PHONENUMBER"
    Then I see value: "<area_code>" in text field with class: "AREACODE"
    And I do not see any value in text field with class: "COUNTRYCODE"

    Examples:
      | user  | cust_id   | full_phone_number | area_code | phone_number |
      | admin | SKTID_004 | 13-1113113113     | 13        | 1113113113   |
