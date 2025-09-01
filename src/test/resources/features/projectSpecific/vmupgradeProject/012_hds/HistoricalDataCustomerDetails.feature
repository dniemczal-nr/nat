#mvn clean verify -Dcucumber.filter.tags="@HistoricalDataCustomerDetails" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@hds_regression
@release_c2.9.0.0

Feature: Historical Data on Customer Details screen

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Visual verification of Historical Data screen layout
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I wait here for: "10" seconds
    #And I wait for end of the processing
    And I select the first available Customer on Customers Page
    #And I click on tab with label: "Historical Data"
    And I click element by id: "VMRO_EIM_Cust_HistoricalData_Headertab"
    Then I see element with id: "VMRO_EIM_Cust_HistoricalData_Header"
    Then I see section with name: "All Alerts"
    Then I see section with name: "Cases"
    #Then I see section with name: "Notes"
    Then I see element with id: "VMRO_EIM_Cust_HistoricalData_NoteListtab"
    #Then I see section with name: "Attached Files"
    Then I see element with id: "VMRO_EIM_Cust_HistoricalData_Attachmentstab"

    Examples:
      | user  | cust_id       |
      | admin | YBCUST-000094 |

  Scenario Outline: Check for Alerts section on Historical Data screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I wait here for: "10" seconds
    And I select the first available Customer on Customers Page
    #And I click on tab with label: "Historical Data"
    And I click element by id: "VMRO_EIM_Cust_HistoricalData_Headertab"
    Then I see column: "Alert ID" in section: "All Alerts"
    Then I see column: "Alert Type/Sub-Type" in section: "All Alerts"
    Then I see column: "Alert Description" in section: "All Alerts"
    Then I see column: "Case Name" in section: "All Alerts"
    Then I see column: "Alert Status" in section: "All Alerts"
    Then I see column: "Last Action Date" in section: "All Alerts"
    Then I see column: "Last Change By" in section: "All Alerts"
    Then I see column: "Customer ID" in section: "All Alerts"
    When I click element by id: "ToolTables_VMRO_EIM_Cust_HistoricalData_AlertsList_interactiveListTable_1"
    And I click element by id: "ToolTables_VMRO_EIM_Cust_HistoricalData_AlertsList_interactiveListTable_4"
    And I wait here for: "5" seconds
    And I enter text: "A20150618001412" in column named: "Alert ID" in section name: "All Alerts"
    ##And I click table header with name "Alert ID" in section "All Alerts"
    Then I see value: "A20150618001412" in field: "ALERT_IDENTIFIER" in row: "1" in section id: "VMRO_EIM_Cust_HistoricalData_AlertsList"
    #When I click table header with name "Alert Type/Sub-Type" in section "All Alerts"
    Then I see value: "AML - Suspicious Activity" in field: "DOMAIN_CODE" in row: "1" in section id: "VMRO_EIM_Cust_HistoricalData_AlertsList"
    #When I click table header with name "Alert Description" in section "All Alerts"
    Then I see value: "DS30 : Credit FPS transaction of 18766.19 stg exceeds the threshold 5000  stg." in field: "ALERT_SHORT_DESC" in row: "1" in section id: "VMRO_EIM_Cust_HistoricalData_AlertsList"
    #When I click table header with name "Case Name" in section "All Alerts"
    Then I see value: "" in field: "CASE_NAME" in row: "1" in section id: "VMRO_EIM_Cust_HistoricalData_AlertsList"
    #When I click table header with name "Alert Status" in section "All Alerts"
    Then I see value: "New" in field: "ALERT_STATUS" in row: "1" in section id: "VMRO_EIM_Cust_HistoricalData_AlertsList"
    #When I click table header with name "Last Action Date" in section "All Alerts"
    Then I see value: "18/06/2015 17:30:08" in field: "LAST_UPDATED_ON" in row: "1" in section id: "VMRO_EIM_Cust_HistoricalData_AlertsList"
    #When I click table header with name "Last Change By" in section "All Alerts"
    Then I see value: "admin lastname" in field: "LAST_UPDATED_BY" in row: "1" in section id: "VMRO_EIM_Cust_HistoricalData_AlertsList"
    #When I click table header with name "Customer ID" in section "All Alerts"
    Then I see value: "CBCUST-000049" in field: "CUSTOMER_SOURCE_REF_ID" in row: "1" in section id: "VMRO_EIM_Cust_HistoricalData_AlertsList"

    Examples:
      | user  | cust_id       |
      | admin | YBCUST-000094 |

  Scenario Outline: Check for Cases section on Historical Data screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I wait here for: "10" seconds
    And I select the first available Customer on Customers Page
    #And I click on tab with label: "Historical Data"
    And I click element by id: "VMRO_EIM_Cust_HistoricalData_Headertab"
    Then I see column: "Case Name" in section: "Cases"
    Then I see column: "Case ID" in section: "Cases"
    Then I see column: "Case Date" in section: "Cases"
    Then I see column: "Status" in section: "Cases"
    Then I see column: "Number of Alerts" in section: "Cases"
    Then I see column: "Last Change Date" in section: "Cases"
    Then I see column: "Last Change By" in section: "Cases"
    Then I see column: "Customer ID" in section: "Cases"
    When I click element by id: "ToolTables_VMRO_EIM_Cust_HistoricalData_CasesList_interactiveListTable_1"
    And I wait here for: "2" seconds
    Then I click element by id: "ToolTables_VMRO_EIM_Cust_HistoricalData_CasesList_interactiveListTable_4"
    And I wait here for: "2" seconds
    Then I see value: "CYBG1Case15" in field: "CASE_NAME" in row: "1" in section id: "VMRO_EIM_Cust_HistoricalData_CasesList"
    #When I click table header with name "Case ID" in section "Cases"
    Then I see value: "C160801033" in field: "CASE_IDENTIFIER" in row: "1" in section id: "VMRO_EIM_Cust_HistoricalData_CasesList"
    #When I click table header with name "Case Date" in section "Cases"
    Then I see value: "09/08/2016 07:37:35" in field: "CREATED_ON" in row: "1" in section id: "VMRO_EIM_Cust_HistoricalData_CasesList"
    #When I click table header with name "Status" in section "Cases"
    Then I see value: "Under Investigation" in field: "CASE_STATUS" in row: "1" in section id: "VMRO_EIM_Cust_HistoricalData_CasesList"
    #When I click table header with name "Number of Alerts" in section "Cases"
    Then I see value: "1" in field: "NUM_OF_ALERTS" in row: "1" in section id: "VMRO_EIM_Cust_HistoricalData_CasesList"
    #When I click table header with name "Last Change Date" in section "Cases"
    Then I see value: "02/11/2017 14:07:37" in field: "LAST_CHANGED_DATE" in row: "1" in section id: "VMRO_EIM_Cust_HistoricalData_CasesList"
    #When I click table header with name "Last Change By" in section "Cases"
    Then I see value: "admin lastname" in field: "LAST_CHANGED_BY" in row: "1" in section id: "VMRO_EIM_Cust_HistoricalData_CasesList"
    #When I click table header with name "Customer ID" in section "Cases"
    Then I see value: "CBCUST-000049" in field: "CUSTOMER_SOURCE_REF_ID" in row: "1" in section id: "VMRO_EIM_Cust_HistoricalData_CasesList"

    Examples:
      | user  | cust_id        |
      | admin | YBCUST-000094  |

  Scenario Outline: Check for Notes section on Historical Data screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I wait here for: "10" seconds
    #And I wait for end of the processing
    And I select the first available Customer on Customers Page
    #And I click on tab with label: "Historical Data"
    And I click element by id: "VMRO_EIM_Cust_HistoricalData_Headertab"
    And I click element by id: "VMRO_EIM_Cust_HistoricalData_NoteListtab"
    #Then I click table header with name "Customer ID" in table with id "VMRO_EIM_Cust_HistoricalData_NoteList_listTable"
    #Then I see column: "Customer ID" in section: "Notes"
    #Then I see column: "Author" in section: "Notes"
    #Then I see column: "Date" in section: "Notes"
    #Then I see column: "Note" in section: "Notes"
    #When I click table header with name "Customer ID" in section "Notes"
    Then I see value: "YBCUST-000094" in text field with class: "cell_VMRO_EIM_Cust_HistoricalData_NoteList_CustomerID"
    Then I see value: "admin lastname" in text field with class: "cell_VMRO_EIM_Cust_HistoricalData_NoteList_Author"
    Then I see value: "07/08/2025 14:12:32" in text field with class: "cell_VMRO_EIM_Cust_HistoricalData_CustNotes_Date"
    Then I see value: "Test Note Text" in text field with class: "cell_VMRO_EIM_Cust_HistoricalData_CustNotes_NoteText"
    #Then I see value: "YBCUST-000094" in field: "cell_VMRO_EIM_Cust_HistoricalData_NoteList_CustomerID" in row: "1" in section id: "VMRO_EIM_Cust_HistoricalData_NoteListtab"
    #Then I see value: "YBCUST-000094" in field: "cell_VMRO_EIM_Cust_HistoricalData_NoteList_CustomerID" in section name: "Customer Notes"
    #When I click table header with name "Author" in section "Notes"
    #Then I see value: "admin lastname" in field: "cell_VMRO_EIM_Cust_HistoricalData_NoteList_Author" in section name: "Customer Notes"
    #When I click table header with name "Date" in section "Notes"
    #Then I see value: "07/08/2025 14:12:32" in field: "cell_VMRO_EIM_Cust_HistoricalData_CustNotes_Date" in section name: "Customer Notes"
    #When I click table header with name "Note" in section "Notes"
    #Then I see value: "Test Note Text" in field: "cell_VMRO_EIM_Cust_HistoricalData_CustNotes_NoteText" in section name: "Customer Notes"

    Examples:
      | user  | cust_id       |
      | admin | YBCUST-000094 |

  Scenario Outline: Check for Attached Files section on Historical Data screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I wait here for: "5" seconds
    And I select the first available Customer on Customers Page
    #And I click on tab with label: "Historical Data"
    And I click element by id: "VMRO_EIM_Cust_HistoricalData_Headertab"
    And I wait here for: "10" seconds
    #And I see column: "Customer ID" in section: "Attached Files"
    When I click on tab with label: "Customer Attachments"
    Then I see value: "YBCUST-000094" in text field with class: "cell_VMRO_EIM_Cust_HistoricalData_CustDoc_CustomerID"
    Then I see value: "12/05/2024" in text field with class: "cell_VMRO_EIM_Cust_HistoricalData_CustDoc_Date"
    Then I see value: "Closed Tickets CYBG.xlsx" in text field with class: "cell_VMRO_EIM_Cust_HistoricalData_CustDoc_Name"
    Then I see value: "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet" in text field with class: "cell_VMRO_EIM_Cust_HistoricalData_CustDoc_FileType"
    Then I see value: "admin lastname" in text field with class: "cell_VMRO_EIM_Cust_HistoricalData_CustDoc_AttachedBy"
    Then I see value: "plain text document" in text field with class: "cell_VMRO_EIM_Cust_HistoricalData_CustDoc_Comment"
    #And I see column: "Date" in section: "Attached Files"
    #Then I see element with id: "cell_VMRO_EIM_Cust_HistoricalData_CustDoc_Date"
    #And I see column: "Document Name" in section: "Attached Files"
    #Then I see element with id: "cell_VMRO_EIM_Cust_HistoricalData_CustDoc_Name"
    #And I see column: "File Type" in section: "Attached Files"
    #Then I see element with id: "cell_VMRO_EIM_Cust_HistoricalData_CustDoc_FileType"
    #And I see column: "Attached By" in section: "Attached Files"
    #Then I see element with id: "cell_VMRO_EIM_Cust_HistoricalData_CustDoc_AttachedBy"
    #And I see column: "Comment" in section: "Attached Files"
    #Then I see element with id: "cell_VMRO_EIM_Cust_HistoricalData_CustDoc_Comment"
    #When I click table header with name "Customer ID" in section "Attached Files"
    #Then I see value: "<cust_id>" in field: "cell_VMRO_EIM_Cust_HistoricalData_CustDoc_CustomerID" in section name: "Attached Files"
    #Then I see value: "<cust_id>" in field: "cell_VMRO_EIM_Cust_HistoricalData_CustDoc_CustomerID" in row: "1" in section id: "VMRO_EIM_Cust_HistoricalData_Attachments"
    #When I click table header with name "Date" in section "Attached Files"
    #Then I see value: "12/05/2024" in field: "cell_VMRO_EIM_Cust_HistoricalData_CustDoc_Date" in section name: "Attached Files"
    #Then I see value: "12/05/2024" in field: "cell_VMRO_EIM_Cust_HistoricalData_CustDoc_Date" in row: "1" in section id: "VMRO_EIM_Cust_HistoricalData_Attachments"
    #When I click table header with name "Document Name" in section "Attached Files"
    #Then I see value: "Closed Tickets CYBG.xlsx" in field: "cell_VMRO_EIM_Cust_HistoricalData_CustDoc_Name" in section name: "Attached Files"
    #Then I see value: "Closed Tickets CYBG.xlsx" in field: "cell_VMRO_EIM_Cust_HistoricalData_CustDoc_Name" in row: "1" in section id: "VMRO_EIM_Cust_HistoricalData_Attachments"
    #When I click table header with name "File Type" in section "Attached Files"
    #Then I see value: "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet" in field: "cell_VMRO_EIM_Cust_HistoricalData_CustDoc_FileType" in section name: "Attached Files"
    #Then I see value: "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet" in field: "cell_VMRO_EIM_Cust_HistoricalData_CustDoc_FileType" in row: "1" in section id: "VMRO_EIM_Cust_HistoricalData_Attachments"
    #When I click table header with name "Attached By" in section "Attached Files"
    #Then I see value: "admin lastname" in field: "cell_VMRO_EIM_Cust_HistoricalData_CustDoc_AttachedBy" in section name: "Attached Files"
    #Then I see value: "admin lastname" in field: "cell_VMRO_EIM_Cust_HistoricalData_CustDoc_AttachedBy" in row: "1" in section id: "VMRO_EIM_Cust_HistoricalData_Attachments"
    #When I click table header with name "Comment" in section "Attached Files"
    #Then I see value: "plain text document" in field: "cell_VMRO_EIM_Cust_HistoricalData_CustDoc_Comment" in section name: "Attached Files"
    #Then I see value: "plain text document" in field: "cell_VMRO_EIM_Cust_HistoricalData_CustDoc_Comment" in row: "1" in section id: "VMRO_EIM_Cust_HistoricalData_Attachments"
    Then I click on link in row: "1" in field "cell_VMRO_EIM_Cust_HistoricalData_CustDoc_Name" in section id: "VMRO_EIM_Cust_HistoricalData_Attachments"

    Examples:
      | user  | cust_id       |
      | admin | YBCUST-000094 |