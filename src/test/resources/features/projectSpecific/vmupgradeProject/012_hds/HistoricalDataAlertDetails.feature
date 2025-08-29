#mvn clean verify -Dcucumber.filter.tags="@HistoricalDataAlertDetails" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@hds_regression
@release_c2.9.0.0

Feature: Historical Data on Alert Details screen

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Visual verification of Historical Alert Details screen layout
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I wait here for: "5" seconds
    #And I wait for end of the processing
    And I select the first available Customer on Customers Page
    #And I click on tab with label: "Historical Data"
    And I click element by id: "VMRO_EIM_Cust_HistoricalData_Headertab"
    And I enter text: "A191000049032" in column named: "Alert ID" in section name: "All Alerts"
    Then I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "All Alerts"
    Then I see element with id: "VMRO_EIM_Cust_HistoricalData_Header"
    Then I see tab with label: "Alert Details"
    Then I see tab with label: "Historical Alert Audit Log"
    Then I see tab with label: "Related Subjects"
    Then I see tab with label: "Attached Files"
    Then I see tab with label: "Transaction List"
    Then I see tab with label: "Notes"

    Examples:
      | user  | cust_id                       |
      | admin | CBREF-CBCUSTEST-LIST-259-0109 |

  Scenario Outline: Check for Alert Details section on Historical Alert Data screen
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
    And I enter text: "A20150619002471" in column named: "Alert ID" in section name: "All Alerts"
    Then I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "All Alerts"
    And I wait here for: "5" seconds
    #And I wait for end of the processing
    #Then I see value: "A20150619002471" in column: "Alert ID" in row: "0" in section name: "All Alerts"
    #Then I see value: "A20150619002471" in column: "Alert ID" in row: "0" in table id: "VMRO_EIM_Cust_HistoricalData_AlertsList_interactiveListTable"
    Then I see value: "A20150619002471" in text field with class: "pairLeft captionspan_VMRO_EIM_Customer_HistAlertDetails_AlertID"
    #Then I see value: "A20150619002471" in field: "VMRO_EIM_Customer_HistAlertDetails_AlertID" in row: "1" in section id: "VMRO_EIM_Customer_HistoricalAlertDetailstab"
    Then I see value: "09/01/2009 23:59:59" in field: "ALERT_DATE" in row: "1" in section id: "VMRO_EIM_Customer_HistoricalAlertDetailstab"
    Then I see value: "New" in field: "" in row: "1" in section id: "VMRO_EIM_Customer_HistoricalAlertDetailstab"
    #Then I see value: "" in field: "" in row: "1" in section id: "VMRO_EIM_Customer_HistoricalAlertDetailstab"
    Then I see value: "" in field: "" in row: "1" in section id: "VMRO_EIM_Customer_HistoricalAlertDetailstab"
    Then I see value: "" in field: "" in row: "1" in section id: "VMRO_EIM_Customer_HistoricalAlertDetailstab"
    Then I see value: "19/01/2016 14:36:14" in field: "" in row: "1" in section id: "VMRO_EIM_Customer_HistoricalAlertDetailstab"
    Then I see value: "19/06/2015 10:33:23" in field: "" in row: "1" in section id: "VMRO_EIM_Customer_HistoricalAlertDetailstab"
    Then I see value: "" in field: "" in row: "1" in section id: "VMRO_EIM_Customer_HistoricalAlertDetailstab"
    Then I see value: "AML - Suspicious Activity" in field: "" in row: "1" in section id: "VMRO_EIM_Customer_HistoricalAlertDetailstab"
    Then I see value: "" in field: "" in row: "1" in section id: "VMRO_EIM_Customer_HistoricalAlertDetailstab"
    #Then I see following values in field in section with given name
    #Then I see following values in fields in section with name
      #| SECTION NAME | FIELD NAME                | VALUE                                             |
      #|	All Alerts	 | ALERT_IDENTIFIER          | A20150619002471                                   |
      #|	All Alerts	 | ALERT_DATE                | 09/01/2009 23:59:59                               |
      #|	All Alerts	 | ALERT_STATUS              | New                                               |
      #|	All Alerts	 | ALERT_DESC                | DS37 : The total amount of outgoing international payments today is 236650.17 stg and exceeds the threshold 20000 stg and exceeds 200 percentage of the average credit turnover during the previous three months: last month's turnover: 0 euro; month-2: 0 stg; month-3: 0 stg. |
      #|	All Alerts	 | CASE_IDENTIFIER           |                                                   |
      #|	All Alerts	 | PRIMARY_RM                |                                                   |
      #|	All Alerts	 | CREATED_ON                | 19/01/2016 14:36:14                               |
      #|	All Alerts	 | LAST_UPDATED_ON           | 19/06/2015 10:33:23                               |
      #|	All Alerts	 | CLOSED_ON                 |                                                   |
      #|	All Alerts	 | DOMAIN_NAME               | AML - Suspicious Activity                         |
      #|	All Alerts	 | ASSIGNED_TO               |                                                   |

    Examples:
      | user  | cust_id                       |
      | admin | CBREF-CBCUSTEST-LIST-259-0109 |

  Scenario Outline: Check for Related Subjects section on Historical Alert Data screen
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
    And I enter text: "A191000049032" in column named: "Alert ID" in section name: "All Alerts"
    Then I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "All Alerts"
    When I click on tab with label: "Related Subjects"
    When I click link table header with name "Subject ID" in table with id "VMRO_Related_Subjects_Alerts_listTable"
    Then I see value: "CBCUSTEST-LIST-259-0109CB" in field: "cell_VMRO_EIM_AlertingSubjects_ID_2" in row: "1" in section id: "VMRO_Related_Subjects_Alerts_listTable"
    When I click link table header with name "Subject Name" in table with id "VMRO_Related_Subjects_Alerts_listTable"
    Then I see value: "FLORIBERT NGABU" in field: "cell_VMRO_EIM_AlertingSubjects_Name_2" in row: "1" in section id: "VMRO_Related_Subjects_Alerts_listTable"
    When I click link table header with name "Category" in table with id "VMRO_Related_Subjects_Alerts_listTable"
    Then I see value: "RETAIL" in field: "cell_VMRO_EIM_AlertingSubjects_Category_2" in row: "1" in section id: "VMRO_Related_Subjects_Alerts_listTable"
    When I click link table header with name "Type Of Subject" in table with id "VMRO_Related_Subjects_Alerts_listTable"
    Then I see value: "Customer" in field: "cell_VMRO_EIM_SubjectsSummary_SubjectType_2" in row: "1" in section id: "VMRO_Related_Subjects_Alerts_listTable"
    When I click link table header with name "Linked As" in table with id "VMRO_Related_Subjects_Alerts_listTable"
    Then I see value: "Automatic" in field: "cell_VMRO_EIM_CustomerAlerts_LinkMethod_2" in row: "1" in section id: "VMRO_Related_Subjects_Alerts_listTable"

    Examples:
      | user  | cust_id                       |
      | admin | CBREF-CBCUSTEST-LIST-259-0109 |

  Scenario Outline: Check for Attached Files section on Historical Alert Data screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I wait here for: "5" seconds
    #And I wait for end of the processing
    And I select the first available Customer on Customers Page
    #And I click on tab with label: "Historical Data"
    And I click element by id: "VMRO_EIM_Cust_HistoricalData_Headertab"
    And I enter text: "A20150619002691" in column named: "Alert ID" in section name: "All Alerts"
    Then I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "All Alerts"
    #When I click link table header with name "Date" in table with id "VMRO_EIM_Customer_HistoricalAlert_AttachedFiles_listTable"
    Then I see value: "06/02/2018 13:05:46" in field: "cell_VMRO_EIM_Customer_HistAlert_AttachedFiles_Date" in row: "1" in section id: "VMRO_EIM_Customer_HistoricalAlert_AttachedFiles_listTable"
    #When I click link table header with name "Document Name" in table with id "VMRO_EIM_Customer_HistoricalAlert_AttachedFiles_listTable"
    Then I see value: "ThirdDocAttach" in field: "cell_VMRO_EIM_Customer_HistAlert_AttachedFiles_DocName" in row: "1" in section id: "VMRO_EIM_Customer_HistoricalAlert_AttachedFiles_listTable"
    #When I click link table header with name "File Type" in table with id "VMRO_EIM_Customer_HistoricalAlert_AttachedFiles_listTable"
    Then I see value: "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet" in field: "cell_VMRO_EIM_Customer_HistAlert_AttachedFiles_FileType" in row: "1" in section id: "VMRO_EIM_Customer_HistoricalAlert_AttachedFiles_listTable"
    #When I click link table header with name "Attached By" in table with id "VMRO_EIM_Customer_HistoricalAlert_AttachedFiles_listTable"
    Then I see value: "Jurgen Schweiss" in field: "cell_VMRO_EIM_Customer_HistAlert_AttachedFiles_AttachedBy" in row: "1" in section id: "VMRO_EIM_Customer_HistoricalAlert_AttachedFiles_listTable"
    #When I click link table header with name "Comment" in table with id "VMRO_EIM_Customer_HistoricalAlert_AttachedFiles_listTable"
    Then I see value: "test" in field: "cell_VMRO_EIM_Customer_HistAlert_AttachedFiles_Comment" in row: "1" in section id: "VMRO_EIM_Customer_HistoricalAlert_AttachedFiles_listTable"

    Examples:
      | user  | cust_id       |
      | admin | YBCUST-000094 |

  Scenario Outline: Check for Transaction List section on Historical Alert Data screen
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
    And I enter text: "A20150619002471" in column named: "Alert ID" in section name: "All Alerts"
    Then I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "All Alerts"
    When I click on tab with label: "Transaction List"
    When I click link table header with name "Transaction Id" in table with id "VMRO_EIM_Customer_HistoricalAlert_TransactionList_listTable"
    Then I see value: "CBTXN-NUM-179-20090109" in field: "cell_VMRO_EIM_Cust_HistAlert_TransList_TxnID" in row: "1" in section id: "VMRO_EIM_Customer_HistoricalAlert_TransactionList_listTable"
    #When I click link table header with name "Transaction date" in table with id "VMRO_EIM_Customer_HistoricalAlert_TransactionList_listTable"
    #Then I see value: "06/01/2009 00:00:00" in field: "cell_VMRO_EIM_Cust_HistAlert_TransList_PostingDate" in row: "1" in section id: "VMRO_EIM_Customer_HistoricalAlert_TransactionList_listTable"
    #When I click link table header with name "Account Id" in table with id "VMRO_EIM_Customer_HistoricalAlert_TransactionList_listTable"
    Then I see value: "CBREF-ACCTEST-254-20090109" in field: "cell_VMRO_EIM_Cust_HistAlert_TransList_AccountID" in row: "1" in section id: "VMRO_EIM_Customer_HistoricalAlert_TransactionList_listTable"
    #When I click link table header with name "Debit/Credit" in table with id "VMRO_EIM_Customer_HistoricalAlert_TransactionList_listTable"
    Then I see value: "D" in field: "cell_VMRO_EIM_Cust_HistAlert_TransList_CreditDebit" in row: "1" in section id: "VMRO_EIM_Customer_HistoricalAlert_TransactionList_listTable"
    #When I click link table header with name "Original Currency" in table with id "VMRO_EIM_Customer_HistoricalAlert_TransactionList_listTable"
    Then I see value: "RWF" in field: "cell_VMRO_EIM_Cust_HistAlert_TransList_Currency" in row: "1" in section id: "VMRO_EIM_Customer_HistoricalAlert_TransactionList_listTable"
    #When I click link table header with name "Base Currency" in table with id "VMRO_EIM_Customer_HistoricalAlert_TransactionList_listTable"
    Then I see value: "EUR" in field: "cell_VMRO_EIM_Cust_HistAlert_TransList_USDCurrency" in row: "1" in section id: "VMRO_EIM_Customer_HistoricalAlert_TransactionList_listTable"
    #When I click link table header with name "Original Amount" in table with id "VMRO_EIM_Customer_HistoricalAlert_TransactionList_listTable"
    Then I see value: "3,063.17" in field: "cell_VMRO_EIM_Cust_HistAlert_TransList_TxnAmount" in row: "1" in section id: "VMRO_EIM_Customer_HistoricalAlert_TransactionList_listTable"
    #When I click link table header with name "Base Amount" in table with id "VMRO_EIM_Customer_HistoricalAlert_TransactionList_listTable"
    Then I see value: "2,583.09" in field: "cell_VMRO_EIM_Cust_HistAlert_TransList_CCYTxnAmt" in row: "1" in section id: "VMRO_EIM_Customer_HistoricalAlert_TransactionList_listTable"
    #When I click link table header with name "Transaction Type" in table with id "VMRO_EIM_Customer_HistoricalAlert_TransactionList_listTable"
    Then I see value: "Policy" in field: "cell_VMRO_EIM_Cust_HistAlert_TransList_TxnType" in row: "1" in section id: "VMRO_EIM_Customer_HistoricalAlert_TransactionList_listTable"
    #When I click link table header with name "Originating Customer" in table with id "VMRO_EIM_Customer_HistoricalAlert_TransactionList_listTable"
    Then I see value: "ORIGINATOR TEST NAME" in field: "cell_VMRO_EIM_Cust_HistAlert_TransList_OrigCust" in row: "1" in section id: "VMRO_EIM_Customer_HistoricalAlert_TransactionList_listTable"
    #When I click link table header with name "Originating Bank" in table with id "VMRO_EIM_Customer_HistoricalAlert_TransactionList_listTable"
    Then I see value: " " in field: "cell_VMRO_EIM_Cust_HistAlert_TransList_OrigBank" in row: "1" in section id: "VMRO_EIM_Customer_HistoricalAlert_TransactionList_listTable"
    #When I click link table header with name "Beneficiary Customer" in table with id "VMRO_EIM_Customer_HistoricalAlert_TransactionList_listTable"
    Then I see value: "BENEFICIARY TEST NAME" in field: "cell_VMRO_EIM_Cust_HistAlert_TransList_BenefCust" in row: "1" in section id: "VMRO_EIM_Customer_HistoricalAlert_TransactionList_listTable"
    #When I click link table header with name "Beneficiary Bank" in table with id "VMRO_EIM_Customer_HistoricalAlert_TransactionList_listTable"
    Then I see value: " " in field: "cell_VMRO_EIM_Cust_HistAlert_TransList_BenefBank" in row: "1" in section id: "VMRO_EIM_Customer_HistoricalAlert_TransactionList_listTable"
    #When I click link table header with name "Payment Details" in table with id "VMRO_EIM_Customer_HistoricalAlert_TransactionList_listTable"
    Then I see value: "Lorem ipsum dolor sit amet." in field: "cell_VMRO_EIM_Cust_HistAlert_TransList_PaymentDetails" in row: "1" in section id: "VMRO_EIM_Customer_HistoricalAlert_TransactionList_listTable"
    #When I click link table header with name "Customer Name" in table with id "VMRO_EIM_Customer_HistoricalAlert_TransactionList_listTable"
    Then I see value: "FLORIBERT NGABU" in field: "cell_VMRO_EIM_Cust_HistAlert_TransList_CustName" in row: "1" in section id: "VMRO_EIM_Customer_HistoricalAlert_TransactionList_listTable"
    #When I click link table header with name "Customer ID" in table with id "VMRO_EIM_Customer_HistoricalAlert_TransactionList_listTable"
    Then I see value: "CBREF-CUSTEST-LIST-259-0109" in field: "cell_VMRO_EIM_Cust_HistAlert_TransList_CustRefID" in row: "1" in section id: "VMRO_EIM_Customer_HistoricalAlert_TransactionList_listTable"

    Examples:
      | user  | cust_id                       |
      | admin | CBREF-CBCUSTEST-LIST-259-0109 |

  Scenario Outline: Check for Notes section on Historical Alert Data screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I wait here for: "10" seconds
    #And I wait for end of the processing
    And I select the first available Customer on Customers Page
    #And I click on tab with label: "Historical Data"
    #And I click element with label: "Historical Data"
    And I click element by id: "VMRO_EIM_Cust_HistoricalData_Headertab"
    And I enter text: "A20150619002471" in column named: "Alert ID" in section name: "All Alerts"
    Then I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "All Alerts"
    When I click on tab with label: "Notes"
    When I click link table header with name "Author" in table with id "VMRO_EIM_View_AlertContentNotes_1_listTable"
    Then I see value: "admin lastname" in field: "cell_VMRO_EIM_AlertNoteAuthor_1" in row: "1" in section id: "VMRO_EIM_View_AlertContentNotes_1_listTable"
    When I click link table header with name "Date" in table with id "VMRO_EIM_View_AlertContentNotes_1_listTable"
    Then I see value: "14/08/2025" in field: "cell_VMRO_EIM_AlertNoteCreationDate_1" in row: "1" in section id: "VMRO_EIM_View_AlertContentNotes_1_listTable"
    When I click link table header with name "Note" in table with id "VMRO_EIM_View_AlertContentNotes_1_listTable"
    Then I see value: "Test Note Text" in field: "cell_VMRO_EIM_AlertNote_1" in row: "1" in section id: "VMRO_EIM_View_AlertContentNotes_1_listTable"

    Examples:
      | user  | cust_id                       |
      | admin | CBREF-CBCUSTEST-LIST-259-0109 |