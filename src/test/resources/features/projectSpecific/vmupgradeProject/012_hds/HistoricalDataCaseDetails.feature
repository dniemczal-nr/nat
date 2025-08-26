#mvn clean verify -Dcucumber.filter.tags="@HistoricalDataCaseDetails" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@hds_regression
@release_c2.9.0.0

Feature: Historical Data on Case Details screen

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Visual verification of Historical Case Details screen layout
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I wait here for: "10" seconds
    And I select the first available Customer on Customers Page
    #And I click on tab with label: "Historical Data"
    And I click element by id: "VMRO_EIM_Cust_HistoricalData_Headertab"
    And I click on link in row: "1" in field "CASE_IDENTIFIER" in section name: "Cases"
    Then I see element with id: "VMRO_EIM_Cust_HistoricalData_Header"
    Then I see tab with label: "Case Details"
    Then I see tab with label: "Historical Case Audit Log"
    Then I see tab with label: "Related Subjects"
    Then I see tab with label: "Attachments"
    Then I see tab with label: "Narrative"
    Then I see tab with label: "Notes"
    Then I see tab with label: "Current Alerts List"
    Then I see tab with label: "Disclosures"
    Then I see tab with label: "Disclosure Audit Log"

    Examples:
      | user  | cust_id       |
      | admin | YBCUST-000094 |

  Scenario Outline: Check for Historical Data section on Historical Case Details screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I wait here for: "10" seconds
    And I select the first available Customer on Customers Page
    #And I click on tab with label: "Historical Data"
    And I click element by id: "VMRO_EIM_Cust_HistoricalData_Headertab"
    And I click on link in row: "1" in field "CASE_IDENTIFIER" in section name: "Cases"
    Then I see value: "Personal Customer: VEDA KINDRED: YBCUST-000094" in text field with class: "pairLeft captionspan_VMRO_EIM_Cust_HistData_Header_DataFor"
    Then I see value: "RETAIL" in text field with class: "pairLeft captionspan_VMRO_EIM_Cust_HistData_Header_CustCategory"

    Examples:
      | user  | cust_id       |
      | admin | YBCUST-000094 |

  Scenario Outline: Check for Case Details section on Historical Case Details screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I wait here for: "10" seconds
    And I select the first available Customer on Customers Page
    #And I click on tab with label: "Historical Data"
    And I click element by id: "VMRO_EIM_Cust_HistoricalData_Headertab"
    And I enter text: "C160801033" in column named: "Case ID" in section name: "Cases"
    And I click on link in row: "1" in field "CASE_IDENTIFIER" in section name: "Cases"
    #Then I see following values in fields in section with name
    #Then I see value: "C160801033" in field: "Case ID" in row: "1" in section id: "VMRO_EIM_Customer_HistoricalCaseDetailstab"
    Then I see value: "C160801033" in text field with class: "pairLeft captionspan_VMRO_EIM_Cust_HistCaseDetails_CaseID"
      #| SECTION NAME | FIELD NAME           | VALUE                          |
      #| Case Details | CASE_IDENTIFIER      | C160801033                     |
      #| Case Details | CASE_NAME            | CYBG1Case15                    |
      #| Case Details | CASE_DESCRIPTION     | test                           |
      #| Case Details | CASE_STATUS          | Under Investigation            |
      #| Case Details | CLOSED_ON            |                                |
      #| Case Details | CASE_REASON          | Further Investigation on Case  |
      #| Case Details | CREATED_ON           | 09/08/2016 07:37:35            |
      #| Case Details | CASE_CLOSURE_REASON  | Further Investigation Required |
      #| Case Details | LAST_CHANGED_DATE    | 02/11/2017 14:07:37            |
      #| Case Details | DOMAIN_NAME          | AML - Suspicious Activity      |

    Examples:
      | user  | cust_id       |
      | admin | YBCUST-000094 |

  Scenario Outline: Check for Audit Log section on Historical Case Details screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I wait here for: "10" seconds
    And I select the first available Customer on Customers Page
    #And I click on tab with label: "Historical Data"
    And I click element by id: "VMRO_EIM_Cust_HistoricalData_Headertab"
    And I enter text: "C160801033" in column named: "Case ID" in section name: "Cases"
    And I click on link in row: "1" in field "CASE_IDENTIFIER" in section name: "Cases"
    Then I click on tab with label: "Historical Case Audit Log"
    #When I click link table header with name "Date" in table with id "VMRO_EIM_Customer_HistoricalCase_AuditLog_listTable"
    Then I see value: "06/09/2016 14:01:14" in column: "Date" in row: "13" in table id: "VMRO_EIM_Customer_HistoricalCase_AuditLog_listTable"
    #When I click link table header with name "Performed By" in table with id "VMRO_EIM_Customer_HistoricalCase_AuditLog_listTable"
    Then I see value: "admin lastname" in column: "Performed By" in row: "13" in table id: "VMRO_EIM_Customer_HistoricalCase_AuditLog_listTable"
    #When I click link table header with name "Action" in table with id "VMRO_EIM_Customer_HistoricalCase_AuditLog_listTable"
    Then I see value: "Change Case Type/Sub-Type" in column: "Action" in row: "13" in table id: "VMRO_EIM_Customer_HistoricalCase_AuditLog_listTable"
    #When I click link table header with name "From Status" in table with id "VMRO_EIM_Customer_HistoricalCase_AuditLog_listTable"
    Then I see value: "Under Investigation" in column: "From Status" in row: "3" in table id: "VMRO_EIM_Customer_HistoricalCase_AuditLog_listTable"
    #When I click link table header with name "To Status" in table with id "VMRO_EIM_Customer_HistoricalCase_AuditLog_listTable"
    Then I see value: "Under Investigation" in column: "To Status" in row: "13" in table id: "VMRO_EIM_Customer_HistoricalCase_AuditLog_listTable"
    #When I click link table header with name "Reason" in table with id "VMRO_EIM_Customer_HistoricalCase_AuditLog_listTable"
    Then I see value: "Change in Case Type" in column: "Reason" in row: "13" in table id: "VMRO_EIM_Customer_HistoricalCase_AuditLog_listTable"
    #When I click link table header with name "Comment" in table with id "VMRO_EIM_Customer_HistoricalCase_AuditLog_listTable"
    Then I see value: "Change Case Type" in column: "Comment" in row: "13" in table id: "VMRO_EIM_Customer_HistoricalCase_AuditLog_listTable"

    Examples:
      | user  | cust_id       |
      | admin | YBCUST-000094 |

  Scenario Outline: Check for Related Subjects section on Historical Case Details screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I wait here for: "5" seconds
    And I select the first available Customer on Customers Page
    #And I click on tab with label: "Historical Data"
    And I click element by id: "VMRO_EIM_Cust_HistoricalData_Headertab"
    And I enter text: "C160801033" in column named: "Case ID" in section name: "Cases"
    And I click on link in row: "1" in field "CASE_IDENTIFIER" in section name: "Cases"
    Then I click on tab with label: "Related Subjects"
    When I click link table header with name "Subject ID" in table with id "VMRO_Related_Subjects_Cases_listTable"
    Then I see value: "BOREF-CUSTEST-LIST-203-0106" in column: "Subject ID" in row: "1" in table id: "VMRO_Related_Subjects_Cases_listTable"
    When I click link table header with name "Subject Name" in table with id "VMRO_Related_Subjects_Cases_listTable"
    Then I see value: "BIN MARWAN, BILAL" in column: "Subject Name" in row: "1" in table id: "VMRO_Related_Subjects_Cases_listTable"
    When I click link table header with name "Category" in table with id "VMRO_Related_Subjects_Cases_listTable"
    Then I see value: "CONNECTED_PARTY" in column: "Category" in row: "1" in table id: "VMRO_Related_Subjects_Cases_listTable"
    When I click link table header with name "Type Of Subject" in table with id "VMRO_Related_Subjects_Cases_listTable"
    Then I see value: "Customer" in column: "Type Of Subject" in row: "1" in table id: "VMRO_Related_Subjects_Cases_listTable"
    When I click link table header with name "Linked As" in table with id "VMRO_Related_Subjects_Cases_listTable"
    Then I see value: "Unknown" in column: "Linked As" in row: "1" in table id: "VMRO_Related_Subjects_Cases_listTable"

    Examples:
      | user  | cust_id       |
      | admin | YBCUST-000094 |

  Scenario Outline: Check for Attached Files section on Historical Case Details screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I wait here for: "10" seconds
    And I select the first available Customer on Customers Page
    #And I click on tab with label: "Historical Data"
    And I click element by id: "VMRO_EIM_Cust_HistoricalData_Headertab"
    And I enter text: "C160801033" in column named: "Case ID" in section name: "Cases"
    And I click on link in row: "1" in field "CASE_IDENTIFIER" in section name: "Cases"
    Then I click on tab with label: "Attachments"
    When I click link table header with name "Date" in table with id "VMRO_EIM_Customer_HistoricalCase_AttachedFiles_listTable"
    Then I see value: "06/02/2018" in column: "Date" in row: "1" in table id: "VMRO_EIM_Customer_HistoricalCase_AttachedFiles_listTable"
    When I click link table header with name "Document Name" in table with id "VMRO_EIM_Customer_HistoricalCase_AttachedFiles_listTable"
    Then I see value: "DiscAttached" in column: "Document Name" in row: "1" in table id: "VMRO_EIM_Customer_HistoricalCase_AttachedFiles_listTable"
    When I click link table header with name "File Type" in table with id "VMRO_EIM_Customer_HistoricalCase_AttachedFiles_listTable"
    Then I see value: "text/plain" in column: "File Type" in row: "1" in table id: "VMRO_EIM_Customer_HistoricalCase_AttachedFiles_listTable"
    When I click link table header with name "Attached By" in table with id "VMRO_EIM_Customer_HistoricalCase_AttachedFiles_listTable"
    Then I see value: "Jurgen Schweiss" in column: "Attached By" in row: "1" in table id: "VMRO_EIM_Customer_HistoricalCase_AttachedFiles_listTable"
    When I click link table header with name "Comment" in table with id "VMRO_EIM_Customer_HistoricalCase_AttachedFiles_listTable"
    Then I see value: "test" in column: "Comment" in row: "1" in table id: "VMRO_EIM_Customer_HistoricalCase_AttachedFiles_listTable"

    Examples:
      | user  | cust_id       |
      | admin | YBCUST-000094 |

  Scenario Outline: Check for Narrative section on Historical Case Details screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I wait here for: "10" seconds
    And I select the first available Customer on Customers Page
    #And I click on tab with label: "Historical Data"
    And I click element by id: "VMRO_EIM_Cust_HistoricalData_Headertab"
    And I click element by id: "ToolTables_VMRO_EIM_Cust_HistoricalData_CasesList_interactiveListTable_1"
    And I click element by id: "ToolTables_VMRO_EIM_Cust_HistoricalData_CasesList_interactiveListTable_4"
    And I click on link in row: "1" in field "CASE_IDENTIFIER" in section name: "Cases"
    Then I click on tab with label: "Narrative"
    Then I see value: "Narrative" in text field: "Narrative"
    Then I see value: "A Test Narrative." in text field with class: "pairRight fieldspan_VMRO_EIM_Cust_HistCase_AuditLog_Narrative "

    Examples:
      | user  | cust_id       |
      | admin | YBCUST-000094 |

  Scenario Outline: Check for Notes section on Historical Case Details screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I wait here for: "10" seconds
    And I select the first available Customer on Customers Page
    #And I click on tab with label: "Historical Data"
    And I click element by id: "VMRO_EIM_Cust_HistoricalData_Headertab"
    And I enter text: "C160801033" in column named: "Case ID" in section name: "Cases"
    And I click on link in row: "1" in field "CASE_IDENTIFIER" in section name: "Cases"
    Then I click on tab with label: "Notes"
    When I click link table header with name "Date" in table with id "VMRO_EIM_View_CaseContentNotes_1_listTable"
    Then I see value: "07/08/2025" in column: "Date" in row: "1" in table id: "VMRO_EIM_View_CaseContentNotes_1_listTable"
    When I click link table header with name "Author" in table with id "VMRO_EIM_View_CaseContentNotes_1_listTable"
    Then I see value: "Jurgen Schweiss" in column: "Author" in row: "1" in table id: "VMRO_EIM_View_CaseContentNotes_1_listTable"
    When I click link table header with name "Note" in table with id "VMRO_EIM_View_CaseContentNotes_1_listTable"
    Then I see value: "Test Note Text" in column: "Note" in row: "1" in table id: "VMRO_EIM_View_CaseContentNotes_1_listTable"

    Examples:
      | user  | cust_id       |
      | admin | YBCUST-000094 |

  Scenario Outline: Check for Current Alerts List section on Historical Case Details screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I wait here for: "10" seconds
    And I select the first available Customer on Customers Page
    #And I click on tab with label: "Historical Data"
    And I click element by id: "VMRO_EIM_Cust_HistoricalData_Headertab"
    And I enter text: "C160801033" in column named: "Case ID" in section name: "Cases"
    And I click on link in row: "1" in field "CASE_IDENTIFIER" in section name: "Cases"
    Then I click on tab with label: "Current Alerts List"
    When I click table header with name "Alert ID" in table with id "VMRO_EIM_Customer_HistoricalCase_CurrentAlertsList_interactiveListTable"
    Then I see value: "A20150618001365" in column: "Alert ID" in row: "1" in table id: "VMRO_EIM_Customer_HistoricalCase_CurrentAlertsList_interactiveListTable"
    When I click table header with name "Type/Sub Type" in table with id "VMRO_EIM_Customer_HistoricalCase_CurrentAlertsList_interactiveListTable"
    Then I see value: "AML - Suspicious Activity" in column: "Type/Sub Type" in row: "1" in table id: "VMRO_EIM_Customer_HistoricalCase_CurrentAlertsList_interactiveListTable"
    When I click table header with name "Alert Description" in table with id "VMRO_EIM_Customer_HistoricalCase_CurrentAlertsList_interactiveListTable"
    #Then I see value: "DS03 : Client cash deposit of 20197.76 stg exceeds the threshold 15000 stg. This is the 1 calendar month the client is known in the system. His maximum cash deposit amounts during the previous 3 months are: Last month: - stg, month-2: -stg and month-3: - stg.core: 28.0 Risk Level: High Previous Risk Level: High" in column: "Alert Description" in row: "1" in table id: "VMRO_EIM_Customer_HistoricalCase_CurrentAlertsList_interactiveListTable"
    When I click table header with name "Age in Days" in table with id "VMRO_EIM_Customer_HistoricalCase_CurrentAlertsList_interactiveListTable"
    Then I see any value in field: "AGE_IN_DAYS" in row: "1" in section: "VMRO_EIM_Customer_HistoricalCase_CurrentAlertsList_interactiveListTable"
    When I click table header with name "Assigned To" in table with id "VMRO_EIM_Customer_HistoricalCase_CurrentAlertsList_interactiveListTable"
    Then I see value: "Jurgen Schweiss" in column: "Assigned To" in row: "1" in table id: "VMRO_EIM_Customer_HistoricalCase_CurrentAlertsList_interactiveListTable"
    When I click table header with name "Main Customer" in table with id "VMRO_EIM_Customer_HistoricalCase_CurrentAlertsList_interactiveListTable"
    Then I see value: "WILMET ROTHROCK" in column: "Main Customer" in row: "1" in table id: "VMRO_EIM_Customer_HistoricalCase_CurrentAlertsList_interactiveListTable"
    When I click table header with name "Priority" in table with id "VMRO_EIM_Customer_HistoricalCase_CurrentAlertsList_interactiveListTable"
    Then I see value: "High" in column: "Priority" in row: "1" in table id: "VMRO_EIM_Customer_HistoricalCase_CurrentAlertsList_interactiveListTable"
    When I click table header with name "Alert Status" in table with id "VMRO_EIM_Customer_HistoricalCase_CurrentAlertsList_interactiveListTable"
    Then I see value: "Linked-Consent Declined" in column: "Alert Status" in row: "1" in table id: "VMRO_EIM_Customer_HistoricalCase_CurrentAlertsList_interactiveListTable"
    When I click table header with name "Score" in table with id "VMRO_EIM_Customer_HistoricalCase_CurrentAlertsList_interactiveListTable"
    Then I see value: "63.07692307692308" in column: "Score" in row: "1" in table id: "VMRO_EIM_Customer_HistoricalCase_CurrentAlertsList_interactiveListTable"
    When I click table header with name "Organisation Unit" in table with id "VMRO_EIM_Customer_HistoricalCase_CurrentAlertsList_interactiveListTable"
    Then I see value: "Clydesdale Bank" in column: "Organisation Unit" in row: "1" in table id: "VMRO_EIM_Customer_HistoricalCase_CurrentAlertsList_interactiveListTable"

    Examples:
      | user  | cust_id       |
      | admin | YBCUST-000094 |