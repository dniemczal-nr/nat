#mvn clean verify -Dcucumber.filter.tags="@SNBV8-2370_SNB_V8_HistoricalDataWLMWatchPersonAndCustomerDetails" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBv8_1607_AdditionalDeliverables
@SNBV8_2282_SNB_V8_HistoricalWLMAlerts
@SNBV8-2370_SNB_V8_HistoricalDataWLMWatchPersonAndCustomerDetails

Feature: SNBV8-2282 - Historical WLM Watch Person and Customer Details

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Visual verification of Historical WLM Watch Person and Customer Details screen layout
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click on tab with label: "Historical Data"
    And I click element by id: "ToolTables_SNB_EIM_Cust_HistoricalData_AlertsList_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_EIM_Cust_HistoricalData_AlertsList_interactiveListTable_4"
    And I enter value: "NWLM" to filter field with title: "Type/Sub-Type"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Alerts"
    And I click on link in row: "1" in field "MATCH_DETAILED_LINK" in section id: "SNB_EIM_HistWLMAlertDetails_Matches"
    Then I see section with name: "List Details"
    Then I see following fields in section
      | FIELD LABEL      | SECTION NAME |
      | List Name        | List Details |
      | List Description | List Details |
    And I see section with name: "Watchperson Details"
    Then I see following fields in section
      | FIELD LABEL           | SECTION NAME        |
      | SAMA REFERENCE NUMBER | Watchperson Details |
      | CUSTOMER NAME         | Watchperson Details |
      | ACCOUNT NUMBER        | Watchperson Details |
      | IBAN NUMBER           | Watchperson Details |
      | ID NUMBER             | Watchperson Details |
      | NATIONALITY           | Watchperson Details |
      | COUNTRY               | Watchperson Details |
      | CITY                  | Watchperson Details |
      | CIF NUMBER            | Watchperson Details |
      | PASSPORT NUMBER       | Watchperson Details |
      | TYPE OF BLOCK         | Watchperson Details |
      | AUDIT COMMENT         | Watchperson Details |
      | CORPORATE NAME        | Watchperson Details |
    And I see tab with label: "Customers"
    When I click on tab with label: "Customers"
    Then I see tab with label: "Associated Information"
    When I click on tab with label: "Associated Information"
    Then I see column: "Information Type" in table in section: "SNB_EIM_WLM_AssocInfo"
    When I see column: "Information Summary" in table in section: "SNB_EIM_WLM_AssocInfo"
    And I see tab with label: "Customer Details"
    Then I click on tab with label: "Customer Details"
    Then I see following fields in section
      | FIELD LABEL                     | SECTION NAME     |
      | Customer Name/Name of Corporate | Customer Details |
      | Date of Birth/Incorporation     | Customer Details |
      | Address                         | Customer Details |
      | Nationality                     | Customer Details |
      | Customer ID/CR No               | Customer Details |
      | Country of Birth                | Customer Details |
      | Country of Residence            | Customer Details |
      | Resides Abroad                  | Customer Details |
      | Passport                        | Customer Details |
      | Registered Number               | Customer Details |
      | Type                            | Customer Details |
      | Occupation                      | Customer Details |
      | UNN                             | Customer Details |

    Examples:
      | user  | cust_id       |
      | admin | TEST_JSAML_33 |

  Scenario Outline: Visual verification of Historical WLM Worldcheck and Customer Details screen layout
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click on tab with label: "Historical Data"
    And I click element by id: "ToolTables_SNB_EIM_Cust_HistoricalData_AlertsList_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_EIM_Cust_HistoricalData_AlertsList_interactiveListTable_4"
    And I enter value: "WORLDCHECK" to filter field with title: "Alert Description"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Alerts"
    And I click on link in row: "1" in field "MATCH_DETAILED_LINK" in section id: "SNB_EIM_HistWLMAlertDetails_Matches"
    Then I see section with name: "List Details"
    Then I see following fields in section
      | FIELD LABEL      | SECTION NAME |
      | List Name        | List Details |
      | List Description | List Details |
    And I see section with name: "Worldcheck"
    Then I see following fields in section
      | FIELD LABEL          | SECTION NAME |
      | UID                  | Worldcheck   |
      | Last Name            | Worldcheck   |
      | First Name           | Worldcheck   |
      | Aliases              | Worldcheck   |
      | Alternative Spelling | Worldcheck   |
      | Category             | Worldcheck   |
      | Title                | Worldcheck   |
      | Sub Category         | Worldcheck   |
      | Position             | Worldcheck   |
      | Age                  | Worldcheck   |
      | Dob                  | Worldcheck   |
      | Place of Birth       | Worldcheck   |
      | Deceased             | Worldcheck   |
      | Passports            | Worldcheck   |
      | SSN                  | Worldcheck   |
      | Locations            | Worldcheck   |
      | Countries            | Worldcheck   |
      | Companies            | Worldcheck   |
      | E/I                  | Worldcheck   |
      | Linked To            | Worldcheck   |
      | Further Information  | Worldcheck   |
      | Keywords             | Worldcheck   |
      | External Sources     | Worldcheck   |
      | Entered              | Worldcheck   |
      | Updated              | Worldcheck   |
      | Editor               | Worldcheck   |
      | Age Date(As of Date) | Worldcheck   |
      | Last Changed Date FP | Worldcheck   |
    Then I see tab with label: "Customers"
    When I click on tab with label: "Customers"
    Then I see tab with label: "Associated Information"
    When I click on tab with label: "Associated Information"
    Then I see column: "Information Type" in table in section: "SNB_EIM_WLM_AssocInfo"
    Then I see column: "Information Summary" in table in section: "SNB_EIM_WLM_AssocInfo"
    And I see tab with label: "Customer Details"
    When I click on tab with label: "Customer Details"
    Then I see following fields in section
      | FIELD LABEL                     | SECTION NAME     |
      | Customer Name/Name of Corporate | Customer Details |
      | Date of Birth/Incorporation     | Customer Details |
      | Address                         | Customer Details |
      | Nationality                     | Customer Details |
      | Customer ID/CR No               | Customer Details |
      | Country of Birth                | Customer Details |
      | Country of Residence            | Customer Details |
      | Resides Abroad                  | Customer Details |
      | Passport                        | Customer Details |
      | Registered Number               | Customer Details |
      | Type                            | Customer Details |
      | Occupation                      | Customer Details |
      | UNN                             | Customer Details |

    Examples:
      | user  | cust_id    |
      | admin | 4554214578 |
