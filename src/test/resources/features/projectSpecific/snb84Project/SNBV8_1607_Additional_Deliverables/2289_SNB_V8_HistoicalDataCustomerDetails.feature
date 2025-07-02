#mvn clean verify -Dcucumber.filter.tags="@SNBV8-2289_SNB_V8_HistoicalDataCustomerDetails" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBv8_1607_AdditionalDeliverables
@SNBV8-2289_SNB_V8_HistoicalDataCustomerDetails

Feature: SNBV8-2282 - Historical Data on Customer Details screen

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Visual verification of Historical Data screen layout
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click on tab with label: "Historical Data"
    Then I see element with id: "SNB_EIM_Cust_HistoricalData_Header"
    Then I see section with name: "Alerts"
    Then I see section with name: "Cases"
    Then I see section with name: "Notes"
    Then I see section with name: "Attached Files"

    Examples:
      | user  | cust_id       |
      | admin | TEST_JSAML_33 |

  Scenario Outline: Check for Alerts section on Historical Data screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click on tab with label: "Historical Data"
    Then I see column: "Alert ID" in section: "Alerts"
    Then I see column: "Type/Sub-Type" in section: "Alerts"
    Then I see column: "Alert Description" in section: "Alerts"
    Then I see column: "Case Name" in section: "Alerts"
    Then I see column: "Alert Status" in section: "Alerts"
    Then I see column: "Last Action Date" in section: "Alerts"
    Then I see column: "Last Action By" in section: "Alerts"
    Then I see column: "Customer ID" in section: "Alerts"
    When I click element by id: "ToolTables_SNB_EIM_Cust_HistoricalData_AlertsList_interactiveListTable_1"
    Then I click element by id: "ToolTables_SNB_EIM_Cust_HistoricalData_AlertsList_interactiveListTable_4"
    And I wait here for: "2" seconds
    When I click table header with name "Alert ID" in section "Alerts"
    And I wait here for: "2" seconds
    Then I see value: "CDD20150903006020" in field: "ALERT_IDENTIFIER" in row: "1" in section id: "SNB_EIM_Cust_HistoricalData_AlertsList"
    When I click table header with name "Type/Sub-Type" in section "Alerts"
    Then I see value: "NODD" in field: "DOMAIN_CODE" in row: "1" in section id: "SNB_EIM_Cust_HistoricalData_AlertsList"
    When I click table header with name "Alert Description" in section "Alerts"
    Then I see value: "In NCB Internal List: customer_name = Brian Sexton Fuzzy Match >= 80% Brian Sexton" in field: "ALERT_SHORT_DESC" in row: "1" in section id: "SNB_EIM_Cust_HistoricalData_AlertsList"
    When I click table header with name "Case Name" in section "Alerts"
    Then I see value: "" in field: "CASE_NAME" in row: "1" in section id: "SNB_EIM_Cust_HistoricalData_AlertsList"
    When I click table header with name "Alert Status" in section "Alerts"
    Then I see value: "Assigned" in field: "ALERT_STATUS" in row: "1" in section id: "SNB_EIM_Cust_HistoricalData_AlertsList"
    When I click table header with name "Last Action Date" in section "Alerts"
    Then I see value: "03/09/2015" in field: "LAST_UPDATED_ON" in row: "1" in section id: "SNB_EIM_Cust_HistoricalData_AlertsList"
    When I click table header with name "Last Action By" in section "Alerts"
    Then I see value: "admin lastname" in field: "LAST_UPDATED_BY" in row: "1" in section id: "SNB_EIM_Cust_HistoricalData_AlertsList"
    When I click table header with name "Customer ID" in section "Alerts"
    Then I see value: "CUSTA10239" in field: "CUSTOMER_ID_1" in row: "1" in section id: "SNB_EIM_Cust_HistoricalData_AlertsList"

    Examples:
      | user  | cust_id    |
      | admin | 4554214578 |

  Scenario Outline: Check for Cases section on Historical Data screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click on tab with label: "Historical Data"
    Then I see column: "Case Name" in section: "Cases"
    Then I see column: "Case ID" in section: "Cases"
    Then I see column: "Created On" in section: "Cases"
    Then I see column: "Status" in section: "Cases"
    Then I see column: "Number of Alerts" in section: "Cases"
    Then I see column: "Last Action Date" in section: "Cases"
    Then I see column: "Last Action By" in section: "Cases"
    Then I see column: "Customer ID" in section: "Cases"
    When I click element by id: "ToolTables_SNB_EIM_Cust_HistoricalData_CasesList_interactiveListTable_1"
    Then I click element by id: "ToolTables_SNB_EIM_Cust_HistoricalData_CasesList_interactiveListTable_4"
    And I wait here for: "2" seconds
    When I click table header with name "Case Name" in section "Cases"
    Then I see value: "CUSTA1023911122017" in field: "CASE_NAME" in row: "1" in section id: "SNB_EIM_Cust_HistoricalData_CasesList"
    When I click table header with name "Case ID" in section "Cases"
    Then I see value: "C171201124" in field: "CASE_IDENTIFIER" in row: "1" in section id: "SNB_EIM_Cust_HistoricalData_CasesList"
    When I click table header with name "Created On" in section "Cases"
    Then I see value: "11/12/2017" in field: "CREATED_ON" in row: "1" in section id: "SNB_EIM_Cust_HistoricalData_CasesList"
    When I click table header with name "Status" in section "Cases"
    Then I see value: "Linked Reported" in field: "CASE_STATUS" in row: "1" in section id: "SNB_EIM_Cust_HistoricalData_CasesList"
    When I click table header with name "Number of Alerts" in section "Cases"
    Then I see value: "1" in field: "NUM_OF_ALERTS" in row: "1" in section id: "SNB_EIM_Cust_HistoricalData_CasesList"
    When I click table header with name "Last Action Date" in section "Cases"
    Then I see value: "11/12/2017" in field: "LAST_CHANGED_DATE" in row: "1" in section id: "SNB_EIM_Cust_HistoricalData_CasesList"
    When I click table header with name "Last Action By" in section "Cases"
    Then I see value: "admin lastname" in field: "LAST_CHANGED_BY" in row: "1" in section id: "SNB_EIM_Cust_HistoricalData_CasesList"
    When I click table header with name "Customer ID" in section "Cases"
    Then I see value: "CUSTA10239" in field: "CUSTOMER_ID" in row: "1" in section id: "SNB_EIM_Cust_HistoricalData_CasesList"

    Examples:
      | user  | cust_id    |
      | admin | 4554214578 |

  Scenario Outline: Check for Notes section on Historical Data screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click on tab with label: "Historical Data"
    Then I see column: "Customer ID" in section: "Notes"
    Then I see column: "Author" in section: "Notes"
    Then I see column: "Date" in section: "Notes"
    Then I see column: "Note" in section: "Notes"
    When I click table header with name "Customer ID" in section "Notes"
    Then I see value: "TEST_JSAML_33" in field: "cell_SNB_EIM_Cust_HistoricalData_NoteList_CustomerID" in section name: "Notes"
    When I click table header with name "Author" in section "Notes"
    Then I see value: "admin lastname" in field: "cell_SNB_EIM_Cust_HistoricalData_NoteList_Author" in section name: "Notes"
    When I click table header with name "Date" in section "Notes"
    Then I see value: "09/06/2025" in field: "cell_SNB_EIM_Cust_HistoricalData_NoteList_CreationDate" in section name: "Notes"
    When I click table header with name "Note" in section "Notes"
    Then I see value: "This is a test note no 5, for the purposes of the ticket SNBV8-2283" in field: "cell_SNB_EIM_Cust_HistoricalData_NoteList_Note" in section name: "Notes"

    Examples:
      | user  | cust_id       |
      | admin | TEST_JSAML_33 |

  Scenario Outline: Check for Attached Files section on Historical Data screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click on tab with label: "Historical Data"
    And I see column: "Customer ID" in section: "Attached Files"
    And I see column: "Date" in section: "Attached Files"
    And I see column: "Document Name" in section: "Attached Files"
    And I see column: "File Type" in section: "Attached Files"
    And I see column: "Attached By" in section: "Attached Files"
    And I see column: "Comment" in section: "Attached Files"
    When I click table header with name "Customer ID" in section "Attached Files"
    Then I see value: "TEST_JSAML_33" in field: "cell_SNB_EIM_Cust_HistoricalData_Attachments_CustomerID" in section name: "Attached Files"
    When I click table header with name "Date" in section "Attached Files"
    Then I see value: "06/06/2025" in field: "cell_SNB_EIM_Cust_HistoricalData_Attachments_Date" in section name: "Attached Files"
    When I click table header with name "Document Name" in section "Attached Files"
    Then I see value: "SNBV8-2283 TECHNICAL - Create a copy of the v6 DB schema.pdf" in field: "cell_SNB_EIM_Cust_HistoricalData_Attachments_DocName" in section name: "Attached Files"
    When I click table header with name "File Type" in section "Attached Files"
    Then I see value: "application/pdf" in field: "cell_SNB_EIM_Cust_HistoricalData_Attachments_FileType" in section name: "Attached Files"
    When I click table header with name "Attached By" in section "Attached Files"
    Then I see value: "admin lastname" in field: "cell_SNB_EIM_Cust_HistoricalData_Attachments_AttachedBy" in section name: "Attached Files"
    When I click table header with name "Comment" in section "Attached Files"
    Then I see value: "TESTTESTTEST" in field: "cell_SNB_EIM_Cust_HistoricalData_Attachments_Comment" in section name: "Attached Files"
    Then I click on link in row: "1" in field "cell_SNB_EIM_Cust_HistoricalData_Attachments_DocName" in section id: "SNB_EIM_Cust_HistoricalData_Attachments"

    Examples:
      | user  | cust_id       |
      | admin | TEST_JSAML_33 |
