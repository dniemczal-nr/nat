#mvn clean verify -Dcucumber.filter.tags="@SNBV8-2298_SNB_V8_HistoricalDataAlertDetails" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBv8_1607_AdditionalDeliverables
@SNBV8_2282_SNB_V8_HistoricalWLMAlerts
@SNBV8-2298_SNB_V8_HistoricalDataAlertDetails

Feature: SNBV8-2282 - Historical Data on Alert Details screen

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Visual verification of Historical Alert Details screen layout
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click on tab with label: "Historical Data"
    And I enter text: "CDD20150903006020" in column named: "Alert ID" in section name: "Alerts"
    Then I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Alerts"
    Then I see element with id: "SNB_EIM_Cust_HistoricalData_Header"
    Then I see tab with label: "Alert Details"
    Then I see tab with label: "Historical Alert Audit Log"
    Then I see tab with label: "Related Subjects"
    Then I see tab with label: "Attached Files"
    Then I see tab with label: "Transaction List"
    Then I see tab with label: "Notes"

    Examples:
      | user  | cust_id    |
      | admin | 4554214578 |

  Scenario Outline: Check for Alert Details section on Historical Alert Data screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click on tab with label: "Historical Data"
    And I enter text: "CDD20150903006020" in column named: "Alert ID" in section name: "Alerts"
    Then I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Alerts"
    Then I see following values in fields
      | FIELD NAME       | VALUE                                                  |
      | ALERT_IDENTIFIER | CDD20150903006020                                      |
      | ALERT_STATUS     | New                                                    |
      | CREATED_ON       | 03/09/2015                                             |
      | ALERT_DATE       | 13/01/2013                                             |
      | ALERT_DESC       | Score: 28.0 Risk Level: High Previous Risk Level: High |
      | LAST_UPDATED_ON  | 16/07/2025                                             |
      | DOMAIN_NAME      | NCB ODD                                                |

    Examples:
      | user  | cust_id    |
      | admin | 4554214578 |

  Scenario Outline: Check for Related Subjects section on Historical Alert Data screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click on tab with label: "Historical Data"
    And I enter text: "CDD20150903006020" in column named: "Alert ID" in section name: "Alerts"
    Then I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Alerts"
    When I click on tab with label: "Related Subjects"
    When I click link table header with name "Subject CIF" in table with id "SNB_EIM_HistoricalAlertDetails_RelatedSubjects_listTable"
    Then I see value: "CUSTA10239" in field: "cell_SNB_EIM_HistAlertDetails_RelatedSubjects_ID" in row: "1" in section id: "SNB_EIM_HistoricalAlertDetails_RelatedSubjects_listTable"
    When I click link table header with name "Subject Name" in table with id "SNB_EIM_HistoricalAlertDetails_RelatedSubjects_listTable"
    Then I see value: "RAMAK" in field: "cell_SNB_EIM_HistAlertDetails_RelatedSubjects_Name" in row: "1" in section id: "SNB_EIM_HistoricalAlertDetails_RelatedSubjects_listTable"
    When I click link table header with name "Category" in table with id "SNB_EIM_HistoricalAlertDetails_RelatedSubjects_listTable"
    Then I see value: "Bank" in field: "cell_SNB_EIM_HistAlertDetails_RelatedSubjects_Category" in row: "1" in section id: "SNB_EIM_HistoricalAlertDetails_RelatedSubjects_listTable"
    When I click link table header with name "Subject Type" in table with id "SNB_EIM_HistoricalAlertDetails_RelatedSubjects_listTable"
    Then I see value: "Customer" in field: "cell_SNB_EIM_HistAlertDetails_RelatedSubjects_SubjectType" in row: "1" in section id: "SNB_EIM_HistoricalAlertDetails_RelatedSubjects_listTable"
    When I click link table header with name "Linked As" in table with id "SNB_EIM_HistoricalAlertDetails_RelatedSubjects_listTable"
    Then I see value: "Automatic" in field: "cell_SNB_EIM_HistAlertDetails_RelatedSubjects_LinkMethod" in row: "1" in section id: "SNB_EIM_HistoricalAlertDetails_RelatedSubjects_listTable"

    Examples:
      | user  | cust_id    |
      | admin | 4554214578 |

      #Temporarly disabled due to lack of data on environment

#  Scenario Outline: Check for Attached Files section on Historical Alert Data screen
#    When I log into NetReveal as "<user>"
#    And I am on Main Menu
#    And I open menu item: "Back Office->Subjects->Customers"
#    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
#    And I click button with label: "Search"
#    And I select the first available Customer on Customers Page
#    And I click on tab with label: "Historical Data"
#    And I enter text: "CDD20150903006020" in column named: "Alert ID" in section name: "Alerts"
#    Then I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Alerts"
#    When I click link table header with name "Date" in table with id "SNB_EIM_HistoricalAlertDetails_AttachedFiles_listTable"
#    Then I see value: "30/12/2016" in field: "cell_SNB_EIM_HistAlertDetails_AttachedFiles_Date" in row: "1" in section id: "SNB_EIM_HistoricalAlertDetails_AttachedFiles_listTable"
#    When I click link table header with name "Document Name" in table with id "SNB_EIM_HistoricalAlertDetails_AttachedFiles_listTable"
#    Then I see value: "1.txt" in field: "cell_SNB_EIM_HistAlertDetails_AttachedFiles_DocName" in row: "1" in section id: "SNB_EIM_HistoricalAlertDetails_AttachedFiles_listTable"
#    When I click link table header with name "File Type" in table with id "SNB_EIM_HistoricalAlertDetails_AttachedFiles_listTable"
#    Then I see value: "text/plain" in field: "cell_SNB_EIM_HistAlertDetails_AttachedFiles_FileType" in row: "1" in section id: "SNB_EIM_HistoricalAlertDetails_AttachedFiles_listTable"
#    When I click link table header with name "Attached By" in table with id "SNB_EIM_HistoricalAlertDetails_AttachedFiles_listTable"
#    Then I see value: "admin lastname" in field: "cell_SNB_EIM_HistAlertDetails_AttachedFiles_AttachedBy" in row: "1" in section id: "SNB_EIM_HistoricalAlertDetails_AttachedFiles_listTable"
#    When I click link table header with name "Comment" in table with id "SNB_EIM_HistoricalAlertDetails_AttachedFiles_listTable"
#    Then I see value: "TSETTESTTESTTESTSTTSET" in field: "cell_SNB_EIM_HistAlertDetails_AttachedFiles_Comment" in row: "1" in section id: "SNB_EIM_HistoricalAlertDetails_AttachedFiles_listTable"
#
#    Examples:
#      | user  | cust_id    |
#      | admin | 4554214578 |

  Scenario Outline: Check for Transaction List section on Historical Alert Data screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click on tab with label: "Historical Data"
    And I enter text: "A1802004261" in column named: "Alert ID" in section name: "Alerts"
    Then I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Alerts"
    When I click on tab with label: "Transaction List"
    When I click link table header with name "Transaction ID" in table with id "SNB_EIM_HistoricalAlertDetails_TransactionList_listTable"
    Then I see value: "DNR04" in field: "cell_SNB_EIM_HistAlertDetails_TransList_TransactionSourceID" in row: "1" in section id: "SNB_EIM_HistoricalAlertDetails_TransactionList_listTable"
    When I click link table header with name "Transaction Date" in table with id "SNB_EIM_HistoricalAlertDetails_TransactionList_listTable"
    Then I see value: "15/04/2016" in field: "cell_SNB_EIM_HistAlertDetails_TransList_TransactionDate" in row: "1" in section id: "SNB_EIM_HistoricalAlertDetails_TransactionList_listTable"
    When I click link table header with name "Account Number" in table with id "SNB_EIM_HistoricalAlertDetails_TransactionList_listTable"
    Then I see value: "" in field: "cell_SNB_EIM_HistAlertDetails_TransList_Account" in row: "1" in section id: "SNB_EIM_HistoricalAlertDetails_TransactionList_listTable"
    When I click link table header with name "Transaction Amount" in table with id "SNB_EIM_HistoricalAlertDetails_TransactionList_listTable"
    Then I see value: "SAR 25,000.10" in field: "cell_SNB_EIM_HistAlertDetails_TransList_TxnAmount" in row: "1" in section id: "SNB_EIM_HistoricalAlertDetails_TransactionList_listTable"
    When I click link table header with name "Transaction Type" in table with id "SNB_EIM_HistoricalAlertDetails_TransactionList_listTable"
    Then I see value: "Cash & Cheque / Check" in field: "cell_SNB_EIM_HistAlertDetails_TransList_TxnType" in row: "1" in section id: "SNB_EIM_HistoricalAlertDetails_TransactionList_listTable"
    When I click link table header with name "Originating Customer" in table with id "SNB_EIM_HistoricalAlertDetails_TransactionList_listTable"
    Then I see value: "" in field: "cell_SNB_EIM_HistAlertDetails_TransList_OrigCust" in row: "1" in section id: "SNB_EIM_HistoricalAlertDetails_TransactionList_listTable"
    When I click link table header with name "Originating Bank" in table with id "SNB_EIM_HistoricalAlertDetails_TransactionList_listTable"
    Then I see value: "" in field: "cell_SNB_EIM_HistAlertDetails_TransList_OrigBank" in row: "1" in section id: "SNB_EIM_HistoricalAlertDetails_TransactionList_listTable"
    When I click link table header with name "Beneficiary Customer" in table with id "SNB_EIM_HistoricalAlertDetails_TransactionList_listTable"
    Then I see value: "Benificiary Name" in field: "cell_SNB_EIM_HistAlertDetails_TransList_BenefCust" in row: "1" in section id: "SNB_EIM_HistoricalAlertDetails_TransactionList_listTable"
    When I click link table header with name "Beneficiary Bank" in table with id "SNB_EIM_HistoricalAlertDetails_TransactionList_listTable"
    Then I see value: "" in field: "cell_SNB_EIM_HistAlertDetails_TransList_BenefBank" in row: "1" in section id: "SNB_EIM_HistoricalAlertDetails_TransactionList_listTable"

    Examples:
      | user  | cust_id     |
      | admin | DNR04CUSREF |

  Scenario Outline: Check for Notes section on Historical Alert Data screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click on tab with label: "Historical Data"
    And I enter text: "A1505002206" in column named: "Alert ID" in section name: "Alerts"
    Then I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Alerts"
    When I click on tab with label: "Notes"
    When I click link table header with name "Author" in table with id "SNB_EIM_HistoricalAlertDetails_Notes_listTable"
    Then I see value: "admin lastname" in field: "cell_SNB_EIM_HistAlertDetails_Notes_Author" in row: "1" in section id: "SNB_EIM_HistoricalAlertDetails_Notes_listTable"
    When I click link table header with name "Author" in table with id "SNB_EIM_HistoricalAlertDetails_Notes_listTable"
    Then I see value: "16/02/2016" in field: "cell_SNB_EIM_HistAlertDetails_Notes_CreationDate" in row: "1" in section id: "SNB_EIM_HistoricalAlertDetails_Notes_listTable"
    When I click link table header with name "Author" in table with id "SNB_EIM_HistoricalAlertDetails_Notes_listTable"
    Then I see value: "New test by SR" in field: "cell_SNB_EIM_HistAlertDetails_Notes_Note" in row: "1" in section id: "SNB_EIM_HistoricalAlertDetails_Notes_listTable"

    Examples:
      | user  | cust_id    |
      | admin | DNR03CUSREF |
