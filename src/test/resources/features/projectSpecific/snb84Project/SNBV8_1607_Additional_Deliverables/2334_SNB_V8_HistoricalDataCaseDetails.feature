#mvn clean verify -Dcucumber.filter.tags="@SNBV8-2334_SNB_V8_HistoricalDataCaseDetails" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBv8_1607_AdditionalDeliverables
@SNBV8_2282_SNB_V8_HistoricalWLMAlerts
@SNBV8-2334_SNB_V8_HistoricalDataCaseDetails

Feature: SNBV8-2282 - Historical Data on Case Details screen

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Visual verification of Historical Case Details screen layout
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click on tab with label: "Historical Data"
    And I click on link in row: "1" in field "CASE_IDENTIFIER" in section name: "Cases"
    Then I see element with id: "SNB_EIM_Cust_HistoricalData_Header"
    Then I see tab with label: "Case Details"
    Then I see tab with label: "Historical Case Audit Log"
    Then I see tab with label: "Related Subjects"
    Then I see tab with label: "Attached Files"
    Then I see tab with label: "Narrative"
    Then I see tab with label: "Notes"
    Then I see tab with label: "Current Alerts List"

    Examples:
      | user  | cust_id    |
      | admin | 4554214578 |

  Scenario Outline: Check for Historical Data section on Historical Case Details screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click on tab with label: "Historical Data"
    And I click on link in row: "1" in field "CASE_IDENTIFIER" in section name: "Cases"
    Then I see value: "Personal Customer: Brian Sexton: 4554214578" in text field with class: "pairRight fieldspan_SNB_EIM_Cust_HistData_Header_DataFor"
    Then I see value: "RETAIL" in text field with class: "pairRight fieldspan_SNB_EIM_Cust_HistData_Header_CustCategory"

    Examples:
      | user  | cust_id    |
      | admin | 4554214578 |

  Scenario Outline: Check for Case Details section on Historical Case Details screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click on tab with label: "Historical Data"
    And I click on link in row: "1" in field "CASE_IDENTIFIER" in section name: "Cases"
    Then I see following values in fields in section with name
      | SECTION NAME | FIELD NAME        | VALUE                          |
      | Case Details | CASE_IDENTIFIER   | C171201124                     |
      | Case Details | DOMAIN_NAME       | NCB AML                        |
      | Case Details | CREATED_ON        | 11/12/2017                     |
      | Case Details | LAST_CHANGED_DATE | 11/12/2017                     |
      | Case Details | ASSIGNED_TO       | aml manager2                   |
      | Case Details | CASE_STATUS       | Linked Reported                |
      | Case Details | CASE_REASON       | Further Investigation Required |

    Examples:
      | user  | cust_id    |
      | admin | 4554214578 |

  Scenario Outline: Check for Audit Log section on Historical Case Details screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click on tab with label: "Historical Data"
    And I click on link in row: "1" in field "CASE_IDENTIFIER" in section name: "Cases"
    Then I click on tab with label: "Historical Case Audit Log"
    When I click link table header with name "Date" in table with id "SNB_EIM_HistoricalCaseDetails_AuditLog"
    Then I see value: "11/12/2017 10:17:59" in column: "Date" in row: "1" in table id: "SNB_EIM_HistoricalCaseDetails_AuditLog"
    When I click link table header with name "Action" in table with id "SNB_EIM_HistoricalCaseDetails_AuditLog"
    Then I see value: "Create Case" in column: "Action" in row: "1" in table id: "SNB_EIM_HistoricalCaseDetails_AuditLog"
    When I click link table header with name "Comment" in table with id "SNB_EIM_HistoricalCaseDetails_AuditLog"
    Then I see value: "Creating Case" in column: "Comment" in row: "1" in table id: "SNB_EIM_HistoricalCaseDetails_AuditLog"
    When I click link table header with name "Performed By" in table with id "SNB_EIM_HistoricalCaseDetails_AuditLog"
    Then I see value: "admin lastname" in column: "Performed By" in row: "1" in table id: "SNB_EIM_HistoricalCaseDetails_AuditLog"
    When I click link table header with name "From Status" in table with id "SNB_EIM_HistoricalCaseDetails_AuditLog"
    Then I see value: "Recommended to Report" in column: "From Status" in row: "1" in table id: "SNB_EIM_HistoricalCaseDetails_AuditLog"
    When I click link table header with name "To Status" in table with id "SNB_EIM_HistoricalCaseDetails_AuditLog"
    Then I see value: "Linked Reported" in column: "To Status" in row: "1" in table id: "SNB_EIM_HistoricalCaseDetails_AuditLog"
    When I click link table header with name "Reason" in table with id "SNB_EIM_HistoricalCaseDetails_AuditLog"
    Then I see value: "Prepare Report" in column: "Reason" in row: "1" in table id: "SNB_EIM_HistoricalCaseDetails_AuditLog"

    Examples:
      | user  | cust_id    |
      | admin | 4554214578 |

  Scenario Outline: Check for Related Subjects section on Historical Case Details screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click on tab with label: "Historical Data"
    And I click on link in row: "1" in field "CASE_IDENTIFIER" in section name: "Cases"
    Then I click on tab with label: "Related Subjects"
    When I click link table header with name "Subject CIF" in table with id "SNB_EIM_HistoricalCaseDetails_RelatedSubjects"
    Then I see value: "4554214578" in column: "Subject CIF" in row: "1" in table id: "SNB_EIM_HistoricalCaseDetails_RelatedSubjects"
    When I click link table header with name "Subject Name" in table with id "SNB_EIM_HistoricalCaseDetails_RelatedSubjects"
    Then I see value: "Brian Sexton" in column: "Subject Name" in row: "1" in table id: "SNB_EIM_HistoricalCaseDetails_RelatedSubjects"
    When I click link table header with name "Category" in table with id "SNB_EIM_HistoricalCaseDetails_RelatedSubjects"
    Then I see value: "Bank" in column: "Category" in row: "1" in table id: "SNB_EIM_HistoricalCaseDetails_RelatedSubjects"
    When I click link table header with name "Subject Type" in table with id "SNB_EIM_HistoricalCaseDetails_RelatedSubjects"
    Then I see value: "Customer" in column: "Subject Type" in row: "1" in table id: "SNB_EIM_HistoricalCaseDetails_RelatedSubjects"
    When I click link table header with name "Linked As" in table with id "SNB_EIM_HistoricalCaseDetails_RelatedSubjects"
    Then I see value: "DEFAULT" in column: "Linked As" in row: "1" in table id: "SNB_EIM_HistoricalCaseDetails_RelatedSubjects"

    Examples:
      | user  | cust_id    |
      | admin | 4554214578 |

  Scenario Outline: Check for Attached Files section on Historical Case Details screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click on tab with label: "Historical Data"
    And I enter text: "C160701068" in column named: "Case ID" in section name: "Cases"
    And I click on link in row: "1" in field "CASE_IDENTIFIER" in section name: "Cases"
    Then I click on tab with label: "Attached Files"
    When I click link table header with name "Date" in table with id "SNB_EIM_HistoricalCaseDetails_AttachedFiles"
    Then I see value: "30/12/2016" in column: "Date" in row: "1" in table id: "SNB_EIM_HistoricalCaseDetails_AttachedFiles"
    When I click link table header with name "Document Name" in table with id "SNB_EIM_HistoricalCaseDetails_AttachedFiles"
    Then I see value: "1.txt" in column: "Document Name" in row: "1" in table id: "SNB_EIM_HistoricalCaseDetails_AttachedFiles"
    When I click link table header with name "File Type" in table with id "SNB_EIM_HistoricalCaseDetails_AttachedFiles"
    Then I see value: "text/plain" in column: "File Type" in row: "1" in table id: "SNB_EIM_HistoricalCaseDetails_AttachedFiles"
    When I click link table header with name "Attached By" in table with id "SNB_EIM_HistoricalCaseDetails_AttachedFiles"
    Then I see value: "admin lastname" in column: "Attached By" in row: "1" in table id: "SNB_EIM_HistoricalCaseDetails_AttachedFiles"
    When I click link table header with name "Comment" in table with id "SNB_EIM_HistoricalCaseDetails_AttachedFiles"
    Then I see value: "" in column: "Comment" in row: "1" in table id: "SNB_EIM_HistoricalCaseDetails_AttachedFiles"

    Examples:
      | user  | cust_id    |
      | admin | CUSTA10246 |

  Scenario Outline: Check for Narrative section on Historical Case Details screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click on tab with label: "Historical Data"
    And I click element by id: "ToolTables_SNB_EIM_Cust_HistoricalData_CasesList_interactiveListTable_1"
    And I click element by id: "ToolTables_SNB_EIM_Cust_HistoricalData_CasesList_interactiveListTable_4"
    And I click on link in row: "1" in field "CASE_IDENTIFIER" in section name: "Cases"
    Then I click on tab with label: "Narrative"
    Then I see value: "Narrative" in text field: "Narrative"
    Then I see value: "A Test Narrative" in text field with class: "pairRight fieldspan_SNB_EIM_HistCaseDetails_Narrative "

    Examples:
      | user  | cust_id    |
      | admin | 4554214578 |

  Scenario Outline: Check for Notes section on Historical Case Details screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click on tab with label: "Historical Data"
    And I enter text: "C160701068" in column named: "Case ID" in section name: "Cases"
    And I click on link in row: "1" in field "CASE_IDENTIFIER" in section name: "Cases"
    Then I click on tab with label: "Notes"
    When I click link table header with name "Date" in table with id "SNB_EIM_HistoricalCaseDetails_Notes"
    Then I see value: "30/12/2016" in column: "Date" in row: "1" in table id: "SNB_EIM_HistoricalCaseDetails_Notes"
    When I click link table header with name "Author" in table with id "SNB_EIM_HistoricalCaseDetails_Notes"
    Then I see value: "admin lastname" in column: "Author" in row: "1" in table id: "SNB_EIM_HistoricalCaseDetails_Notes"
    When I click link table header with name "Note" in table with id "SNB_EIM_HistoricalCaseDetails_Notes"
    Then I see value: "test note" in column: "Note" in row: "1" in table id: "SNB_EIM_HistoricalCaseDetails_Notes"

    Examples:
      | user  | cust_id    |
      | admin | CUSTA10246 |

  Scenario Outline: Check for Current Alerts List section on Historical Case Details screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click on tab with label: "Historical Data"
    And I enter text: "C160701072" in column named: "Case ID" in section name: "Cases"
    And I click on link in row: "1" in field "CASE_IDENTIFIER" in section name: "Cases"
    Then I click on tab with label: "Current Alerts List"
    When I click table header with name "Alert ID" in table with id "SNB_EIM_HistoricalCaseDetails_CurrentAlertsList_interactiveListTable"
    Then I see value: "CDD20160309120800" in column: "Alert ID" in row: "1" in table id: "SNB_EIM_HistoricalCaseDetails_CurrentAlertsList_interactiveListTable"
    When I click table header with name "Type/Sub-Type" in table with id "SNB_EIM_HistoricalCaseDetails_CurrentAlertsList_interactiveListTable"
    Then I see value: "NCB ODD" in column: "Type/Sub-Type" in row: "1" in table id: "SNB_EIM_HistoricalCaseDetails_CurrentAlertsList_interactiveListTable"
    When I click table header with name "Alert Description" in table with id "SNB_EIM_HistoricalCaseDetails_CurrentAlertsList_interactiveListTable"
    Then I see value: "Score: 28.0 Risk Level: High Previous Risk Level: High" in column: "Alert Description" in row: "1" in table id: "SNB_EIM_HistoricalCaseDetails_CurrentAlertsList_interactiveListTable"
    When I click table header with name "Age in Days" in table with id "SNB_EIM_HistoricalCaseDetails_CurrentAlertsList_interactiveListTable"
    Then I see any value in field: "AGE_IN_DAYS" in row: "1" in section: "SNB_EIM_HistoricalCaseDetails_CurrentAlertsList_interactiveListTable"
    When I click table header with name "Assigned To" in table with id "SNB_EIM_HistoricalCaseDetails_CurrentAlertsList_interactiveListTable"
    Then I see value: "" in column: "Assigned To" in row: "1" in table id: "SNB_EIM_HistoricalCaseDetails_CurrentAlertsList_interactiveListTable"
    When I click table header with name "Priority" in table with id "SNB_EIM_HistoricalCaseDetails_CurrentAlertsList_interactiveListTable"
    Then I see value: "High" in column: "Priority" in row: "1" in table id: "SNB_EIM_HistoricalCaseDetails_CurrentAlertsList_interactiveListTable"
    When I click table header with name "Alert Status" in table with id "SNB_EIM_HistoricalCaseDetails_CurrentAlertsList_interactiveListTable"
    Then I see value: "New" in column: "Alert Status" in row: "1" in table id: "SNB_EIM_HistoricalCaseDetails_CurrentAlertsList_interactiveListTable"
    When I click table header with name "Score" in table with id "SNB_EIM_HistoricalCaseDetails_CurrentAlertsList_interactiveListTable"
    Then I see value: "28" in column: "Score" in row: "1" in table id: "SNB_EIM_HistoricalCaseDetails_CurrentAlertsList_interactiveListTable"
    When I click table header with name "Organization Unit" in table with id "SNB_EIM_HistoricalCaseDetails_CurrentAlertsList_interactiveListTable"
    Then I see value: "NCB" in column: "Organization Unit" in row: "1" in table id: "SNB_EIM_HistoricalCaseDetails_CurrentAlertsList_interactiveListTable"

    Examples:
      | user  | cust_id    |
      | admin | CUSTA10246 |