#mvn clean verify -Dcucumber.filter.tags="@SNBV8-2370_SNB_V8_HistoicalDataWLMAlertDetails" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBv8_1607_AdditionalDeliverables
@SNBV8_2282_SNB_V8_HistoricalWLMAlerts
@SNBV8-2370_SNB_V8_HistoicalDataWLMAlertDetails

Feature: SNBV8-2282 - Historical Data on WLM Alert Details screen

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Visual verification of Historical WLM Alert Details screen layout
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click on tab with label: "Historical Data"
    And I enter text: "A220800359466" in column named: "Alert ID" in section name: "Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Alerts"
    Then I see element with id: "SNB_EIM_HistWLMAlertDetails_Matchestab"
    Then I see tab with label: "Attached Files"
    Then I see tab with label: "Notes"
    Then I see tab with label: "Historical Alert Audit Log"
    Then I see section with name: "Alert Details"
    Then I see section with name: "Individual Score Details"
    Then I see section with name: "Customer Details"

    Examples:
      | user  | cust_id       |
      | admin | TEST_JSAML_33 |

  Scenario Outline: Check for Historical Data section on Historical WLM Alert Data screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click on tab with label: "Historical Data"
    And I enter text: "A220800359466" in column named: "Alert ID" in section name: "Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Alerts"
    Then I see value: "Personal Customer: Jorge Test: TEST_JSAML_33" in text field with class: "pairRight fieldspan_SNB_EIM_Cust_HistData_Header_DataFor"
    Then I see value: "RETAIL" in text field with class: "pairRight fieldspan_SNB_EIM_Cust_HistData_Header_CustCategory"

    Examples:
      | user  | cust_id       |
      | admin | TEST_JSAML_33 |

  Scenario Outline: Check for Alert Details section on Historical WLM Alert Data screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click on tab with label: "Historical Data"
    And I enter text: "A220800359466" in column named: "Alert ID" in section name: "Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Alerts"
    Then I see following values in fields in section with name
      | SECTION NAME  | FIELD NAME         | VALUE                                |
      | Alert Details | ALERT_IDENTIFIER   | A220800359466                        |
      | Alert Details | STATUS_NAME        | Assigned                             |
      | Alert Details | DOMAIN_NAME        | NCB WLM Sanctions                    |
      | Alert Details | ORG_UNIT           | NCB                                  |
      | Alert Details | CREATION_TIMESTAMP | 25/08/2022                           |
      | Alert Details | LAST_UPDATED_ON    | 06/06/2025                           |
      | Alert Details | CUSTOMER_ID        | TEST_JSAML_33                        |
      | Alert Details | SCENARIO           | Customer Name against Internal Delta |

    Examples:
      | user  | cust_id       |
      | admin | TEST_JSAML_33 |

  Scenario Outline: Check for Attached Files section on Historical WLM Alert Data screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click on tab with label: "Historical Data"
    And I enter text: "A220800359466" in column named: "Alert ID" in section name: "Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Alerts"
    Then I click on tab with label: "Attached Files"
    When I click link table header with name "Date" in table with id "SNB_EIM_HistWLMAlertDetails_AttachedFiles"
    Then I see value: "06/06/2025 07:44:02" in field: "cell_SNB_EIM_HistWLMAlertDetails_AttachedFiles_Date" in row: "1" in section id: "SNB_EIM_HistWLMAlertDetails_AttachedFiles"
    When I click link table header with name "Document Name" in table with id "SNB_EIM_HistWLMAlertDetails_AttachedFiles"
    Then I see value: "SNBV8-2283 TECHNICAL - Create a copy of the v6 DB schema.pdf" in field: "cell_SNB_EIM_HistWLMAlertDetails_AttachedFiles_DocName" in row: "1" in section id: "SNB_EIM_HistWLMAlertDetails_AttachedFiles"
    When I click link table header with name "File Type" in table with id "SNB_EIM_HistWLMAlertDetails_AttachedFiles"
    Then I see value: "application/pdf" in field: "cell_SNB_EIM_HistWLMAlertDetails_AttachedFiles_FileType" in row: "1" in section id: "SNB_EIM_HistWLMAlertDetails_AttachedFiles"
    When I click link table header with name "Attached By" in table with id "SNB_EIM_HistWLMAlertDetails_AttachedFiles"
    Then I see value: "admin lastname" in field: "cell_SNB_EIM_HistWLMAlertDetails_AttachedFiles_AttachedBy" in row: "1" in section id: "SNB_EIM_HistWLMAlertDetails_AttachedFiles"
    When I click link table header with name "Comment" in table with id "SNB_EIM_HistWLMAlertDetails_AttachedFiles"
    Then I see value: "This is a test document" in field: "cell_SNB_EIM_HistWLMAlertDetails_AttachedFiles_Comment" in row: "1" in section id: "SNB_EIM_HistWLMAlertDetails_AttachedFiles"

    Examples:
      | user  | cust_id       |
      | admin | TEST_JSAML_33 |

  Scenario Outline: Check for Notes section on Historical WLM Alert Data screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click on tab with label: "Historical Data"
    And I enter text: "A220800359466" in column named: "Alert ID" in section name: "Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Alerts"
    Then I click on tab with label: "Notes"
    When I click link table header with name "Author" in table with id "SNB_EIM_HistWLMAlertDetails_Notes"
    Then I see value: "admin lastname" in field: "cell_SNB_EIM_HistWLMAlertDetails_Notes_Author" in row: "1" in section id: "SNB_EIM_HistWLMAlertDetails_Notes"
    When I click link table header with name "Author" in table with id "SNB_EIM_HistWLMAlertDetails_Notes"
    Then I see value: "06/06/2025" in field: "cell_SNB_EIM_HistWLMAlertDetails_Notes_CreationDate" in row: "1" in section id: "SNB_EIM_HistWLMAlertDetails_Notes"
    When I click link table header with name "Author" in table with id "SNB_EIM_HistWLMAlertDetails_Notes"
    Then I see value: "This is a test note no 2, for the purposes of the ticket SNBV8-2283" in field: "cell_SNB_EIM_HistWLMAlertDetails_Notes_Note" in row: "1" in section id: "SNB_EIM_HistWLMAlertDetails_Notes"

    Examples:
      | user  | cust_id       |
      | admin | TEST_JSAML_33 |

    Scenario Outline: Check for Audit Log section on Historical WLM Alert Data screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click on tab with label: "Historical Data"
    And I enter text: "A220800359466" in column named: "Alert ID" in section name: "Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Alerts"
    Then I click on tab with label: "Historical Alert Audit Log"
    When I click link table header with name "Date" in table with id "SNB_EIM_HistWLMAlertDetails_AuditLog"
    Then I see value: "06/06/2025 07:43:39" in column: "Date" in row: "1" in table id: "SNB_EIM_HistWLMAlertDetails_AuditLog"
    When I click link table header with name "Action" in table with id "SNB_EIM_HistWLMAlertDetails_AuditLog"
    Then I see value: "Add Document" in column: "Action" in row: "1" in table id: "SNB_EIM_HistWLMAlertDetails_AuditLog"
    When I click link table header with name "Comment" in table with id "SNB_EIM_HistWLMAlertDetails_AuditLog"
    Then I see value: "Creating new note" in column: "Comment" in row: "1" in table id: "SNB_EIM_HistWLMAlertDetails_AuditLog"
    When I click link table header with name "Performed By" in table with id "SNB_EIM_HistWLMAlertDetails_AuditLog"
    Then I see value: "admin lastname" in column: "Performed By" in row: "1" in table id: "SNB_EIM_HistWLMAlertDetails_AuditLog"
    When I click link table header with name "From Status" in table with id "SNB_EIM_HistWLMAlertDetails_AuditLog"
    Then I see value: "Assigned" in column: "From Status" in row: "1" in table id: "SNB_EIM_HistWLMAlertDetails_AuditLog"
    When I click link table header with name "To Status" in table with id "SNB_EIM_HistWLMAlertDetails_AuditLog"
    Then I see value: "Assigned" in column: "To Status" in row: "1" in table id: "SNB_EIM_HistWLMAlertDetails_AuditLog"
    When I click link table header with name "Reason" in table with id "SNB_EIM_HistWLMAlertDetails_AuditLog"
    Then I see value: "Information logged" in column: "Reason" in row: "1" in table id: "SNB_EIM_HistWLMAlertDetails_AuditLog"

    Examples:
      | user  | cust_id       |
      | admin | TEST_JSAML_33 |

  Scenario Outline: Check for Individual Score Details section on Historical WLM Alert Data screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click on tab with label: "Historical Data"
    And I enter text: "A220800359466" in column named: "Alert ID" in section name: "Alerts"
    Then I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Alerts"
    When I click link table header with name "Customer Match Details" in table with id "SNB_EIM_HistWLMAlertDetails_ScoreDetails_listTable"
    Then I see value: "Jorge Test" in field: "cell_SNB_EIM_HistWLMAlertDetails_ScoreDetails_CustomerDetail" in row: "1" in section id: "SNB_EIM_HistWLMAlertDetails_ScoreDetails_listTable"
    When I click link table header with name "Watchperson Match Details" in table with id "SNB_EIM_HistWLMAlertDetails_ScoreDetails_listTable"
    Then I see value: "Jorge Test" in field: "cell_SNB_EIM_HistWLMAlertDetails_ScoreDetails_WatchpersonDetail" in row: "1" in section id: "SNB_EIM_HistWLMAlertDetails_ScoreDetails_listTable"
    When I click link table header with name "Individual Score" in table with id "SNB_EIM_HistWLMAlertDetails_ScoreDetails_listTable"
    Then I see value: "100%" in field: "cell_SNB_EIM_HistWLMAlertDetails_ScoreDetails_IndividualScore" in row: "1" in section id: "SNB_EIM_HistWLMAlertDetails_ScoreDetails_listTable"

    Examples:
      | user  | cust_id       |
      | admin | TEST_JSAML_33 |

  Scenario Outline: Check for Customer Details section on Historical WLM Alert Data screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter value: "<cust_id>" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I select the first available Customer on Customers Page
    And I click on tab with label: "Historical Data"
    And I enter text: "A220800359466" in column named: "Alert ID" in section name: "Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Alerts"
    Then I see following values in fields in section with name
      | SECTION NAME     | FIELD NAME              | VALUE          |
      | Customer Details | NAME                    | Jorge Test     |
      | Customer Details | DATE_OF_BIRTH           | 25/12/2010     |
      | Customer Details | CUSTOMER_SOURCE_REF_ID  | TEST_JSAML_33  |
      | Customer Details | COUNTRY                 | UNKNOWN        |
      | Customer Details | COUNTRY_OF_RESIDENCE    | UNKNOWN        |
      | Customer Details | RESIDES_ABROAD          | wlm.no         |
      | Customer Details | CUSTOMER_TYPE           | Small Business |
      | Customer Details | OCCUPATION              | SALES          |
      | Customer Details | UNIFIED_NATIONAL_NUMBER | 1236987        |

    Examples:
      | user  | cust_id       |
      | admin | TEST_JSAML_33 |
