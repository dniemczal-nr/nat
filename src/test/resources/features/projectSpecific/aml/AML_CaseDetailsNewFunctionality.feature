@all
@aml
@P2
@CaseDetailsNewFunctionality
Feature: [AML][P2] AML - Check new functionality in Case: counter, Subject-tree, External Comment, new reasons codes, close case and add new internal document

  Background:
    Given I open environment

  @DNBPLATMIG-34
  @DNBPLATMIG-1012
  Scenario: [DNBPLATMIG-34][DNBPLATMIG-1012] Case details - Check new functionality in Case: counter, Subject-tree, External Comment, new reasons codes, close case and add new internal document
    When I run test for following jira stories: "DNBPLATMIG-802"
    And I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "Test Test", type: "AML - Manual", organizationUnit: "Norway Eiendom"
    And I store value in field: "CASE_NAME"
    And I click AML Key Action button with label: "Assign"
    And I wait here for: "3" seconds
    And I enter value: "%test 1%" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_UserNameResults" in section name: "Matching Users"
    And I enter value: "Test1234" to text field: "COMMENT"
    And I click button with label: "Save"
    And I click AML Key Action button with label: "Assign To Me"
    And I run test for following jira stories: "DNBPLATMIG-790"
    And I select tab: "Audit" in Assemble and View Case Information menu
    And I select value: "Assign To Me" from dropdown list with name: "DNB_ACTION_CASE"
    And I click button with label: "Search"
    Then I see value: "Assign To Me" in field: "cell_EIM_AuditLog_Action" in row: "1" in section id: "EIM_AuditLog"
    # All checked read-only users have access to Shared Org Unit
    When I create new Case with narrativeCase: "Test Test", type: "AML - Manual", organizationUnit: "Shared"
    And I run test for following jira stories: "DNBPLATMIG-762,DNBPLATMIG-790"
    And I run test for following jira stories: "DNBPLATMIG-386,DNBPLATMIG-769,DNBPLATMIG-952"
    And I click on tab with part of label: "Related Cases"
    And I wait here for: "4" seconds
    And I run test for following jira stories: "DNBPLATMIG-792"
    And I click icon button with hint: "Link another case to this case"
    And I enter value: "[CASE_NAME]" to text field: "CASE_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "SELECT_CASE" in section name: "Matching Cases"
    And I wait here for: "3" seconds
    Then I see tab with label: "Related Cases (1)"
    When I link Case to New Customer as Main Subject with customerName: "IRIS SHORT"
    And I click element with label: "Case Details"
    And I run test for following jira stories: "DNBPLATMIG-921"
    And I click element by id: "EIM_CaseSummary_Subjectstab"
    And I click on link with text: "Customer: IRIS SHORT (16001050000)"
    And I click icon button with hint: "[Alt+B] Back"
    And I run test for following jira stories: "DNBPLATMIG-553,DNBPLATMIG-552,DNBPLATMIG-699"
    And I click element with label: "Case Details"
    And I hove over element with title: "Case Details"
    And I click on link with text: "External Comment"
    And I enter value: "Test External Comment" to text field: "DNB_EXTERNAL_COMMENT"
    And I click button with label: "Save"
    And I select tab: "External Comment" in Assemble and View Case Information menu
    Then I see value: "Test External Comment" in text field: "DNB_EXTERNAL_COMMENT"
    When I enter value: "Change External Comment" to text field: "DNB_EXTERNAL_COMMENT"
    And I click button with label: "Save"
    And I select tab: "External Comment" in Assemble and View Case Information menu
    Then I see value: "Change External Comment" in text field: "DNB_EXTERNAL_COMMENT"
    When I run test for following jira stories: "DNBPLATMIG-699,DNBPLATMIG-750"
    And I select tab: "Audit" in Assemble and View Case Information menu
    And I select value: "External Comment Update" from dropdown list with name: "DNB_ACTION_CASE"
    And I click button with label: "Search"
    Then I see value: "External Comment updated: Change External Comment." in field: "cell_EIM_AuditLog_CommentText" in row: "1" in section id: "EIM_AuditLog"
    When I run test for following jira stories: "DNBPLATMIG-407,DNBPLATMIG-410"
    And I click element with label: "Case Details"
    And I am getting Case ID from main content on Case Details Page
    And I click AML Key Action button with label: "Close"
    Then I see value: "Not suspicious" in dropdown list with name: "REASON_CODE"
    And I see value: "Other" in dropdown list with name: "REASON_CODE"
    When I select value: "Previously reported" from dropdown list with name: "REASON_CODE"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I run test for following jira stories: "DNBPLATMIG-385,DNBPLATMIG-473"
    # Attach file
    And I select tab: "Attached files" in Assemble and View Case Information menu
    And I attach document on Case Details Page
    And I select tab: "Case Details" in Assemble and View Case Information menu
    And I logout from application

  @DNBPLATMIG-1645
  Scenario Outline: [DNBPLATMIG-1645] Delete button should be disabled for read-only users inside attached files
    When I log into application by login: "<user>" and password: "Password1"
    And I change user: "<user>" settings if there is force change password screen
    And I select menu option: "Group Work->All Cases" to call screen
    And I search for stored Case ID on All Cases Page
    And I wait for end of the processing
    And I click on first link in field "CASE_NAME" in section name: "Matching Cases"
    And I select tab: "Attached files" in Assemble and View Case Information menu
    Then I see value: "Permission denied" in field: " UNLINK_IMG_SRC" in the table
    And I logout from application

    Examples:
      | user                         |
      | test_nor_oddcasereadonly     |
      | test_non_nor_cddcasereadonly |
      | wlm_case_read_only           |

  @DNBPLATMIG-1077
  @DNBPLATMIG-2335
  Scenario: [DNBPLATMIG-1077][DNBPLATMIG-2335] Case details - Check new functionality in Case: counter, Subject-tree, External Comment, new reasons codes, close case and add new internal document
    When I run test for following jira stories: "DNBPLATMIG-802"
    And I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "test", type: "AML - Manual", organizationUnit: "Norway Eiendom"
    And I store value in field: "CASE_NAME"
#    And I select Content tab in Assemble and View Case Information menu and go to: "Attached Files"
#    And I click icon button with hint: "Attach File"
#    And I enter value: "Test document" to text field: "DOCUMENT_NAME"
#    And I click radio button with label: "External"
#    And I click browse button with name: "DOCUMENT_URL" and upload file: "test.txt"
#    And I click button with label: "Save"
#    And I click icon button with hint: "Attach File"
#    And I enter value: "Test document" to text field: "DOCUMENT_NAME"
#    And I click radio button with label: "Internal"
#    And I click browse button with name: "DOCUMENT_URL" and upload file: "test.txt"
#    And I click button with label: "Save"
    And I click key action type: "Close" on Case Details Page
    And I click button with label: "Save"
#    And I select Content tab in Assemble and View Case Information menu and go to: "Attached Files"
#    And I click icon button with hint: "Attach File"
#    And I enter value: "Test document" to text field: "DOCUMENT_NAME"
#    And I see value: "Internal" in text field: "pairRight fieldspan_DNB_Document_Classification_Name "
#    And I click browse button with name: "DOCUMENT_URL" and upload file: "test.txt"
#    And I click button with label: "Save"
    And I logout from application
    Then I am on login page


#    TO DO for ticket DNBPLATMIG-3196
  @DNBPLATMIG-389
    @DNBPLATMIG-839
    @DNBPLATMIG-959
    @DNBPLATMIG-761
  Scenario Outline: [AC S2][DNBPLATMIG-389][DNBPLATMIG-839][DNBPLATMIG-959][DNBPLATMIG-761] Case details - Length of case name, containing implicated person - Creating alert on a customer
    When I log into application by login: "admin" and password: "password"
    And I go to Customer with name: "<custName>"
    And I click on tab with label: "Alerts"
    And I click icon button with hint: "Create an Alert on this customer"
    And I enter value: "Test" to text field: "ALERT_TEXT"
    And I select value: "AML - Suspicious Activity" from dropdown list with name: "DOMAIN_ID"
    And I click button with label: "Continue"
    And I enter value: "99" to text field: "ALERT_SCORE"
    And I click button with label: "Save"
    And I am getting Alert ID from main content on Alert Details Page
    And I logout from application

    Examples:
      | custName        |
      | GUS KOUWENHOVEN |

  @DNBPLATMIG-529
    @DNBPLATMIG-389
    @DNBPLATMIG-475
    @DNBPLATMIG-762
  Scenario Outline: [AC S2][DNBPLATMIG-529][DNBPLATMIG-389][DNBPLATMIG-475][DNBPLATMIG-762] Case details - Length of case name, containing implicated person - Link To New Case
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I am searching for an alert with a remembered id on All Alerts Page
    And I wait for end of the processing
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I select Subjects tab in Assemble and View Alert Information menu and go to: "Customers"
    And I click on link in row: "1" in field " CHANGE_MAIN_CUSTOMER" in section name: "Customers"
    And I click AML Key Action button with label: "Link To New Case"
    Then I see value: "<caseName>" in field: "pairRight fieldspan_DNB_AML__CaseName"
    When I enter value: "TEST" to text field: "CASE_NARRATIVE"
    And I select value: "AML - Manual" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Norway Eiendom" from dropdown list with name: "ORGANIZATION_UNIT"
    Then I see value: "Further Investigation on Case" in field: "pairRight fieldspan_DNB_AML_CreateCase_CaseReason"
    When I click button with label: "Save"
    And I am getting Case ID from main content on Case Details Page
    And I logout from application

    Examples:
      | caseName         |
      | KOUWENHOVEN, GUS |

  @DNBPLATMIG-529
    @DNBPLATMIG-389
    @DNBPLATMIG-475
    @DNBPLATMIG-762
    @DNBPLATMIG-959
  Scenario Outline: [AC S2][DNBPLATMIG-529][DNBPLATMIG-389][DNBPLATMIG-475][DNBPLATMIG-762][DNBPLATMIG-959] Case details - Length of case name, containing implicated person - Validating customer's values on Case
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Cases" to call screen
    And I search for stored Case ID on All Cases Page
    And I wait for end of the processing
    And I click on first link in field "CASE_NAME" in section name: "Matching Cases"
    Then I see value: "<caseName>" in field: "pairRight fieldspan_AML__CaseName"
    When I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    Then I see following columns in section
      | COLUMN NAME       | SECTION NAME |
      | Linked As         | Customers    |
      | Implicated        | Customers    |
      | Change Implicated | Customers    |
    And I see following values in table
      | VALUE        | FIELD NAME    | ROW NUMBER | SECTION NAME |
      | Main Subject | LINK_CODE     | 1          | Customers    |
      | Yes          | IS_IMPLICATED | 1          | Customers    |
    And I logout from application

    Examples:
      | caseName         |
      | KOUWENHOVEN, GUS |

  @DNBPLATMIG-797
    @DNBPLATMIG-389
    @DNBPLATMIG-754
    @DNBPLATMIG-797
    @DNBPLATMIG-529
    @DNBPLATMIG-475
    @DNBPLATMIG-762
  Scenario Outline: [AC S2][DNBPLATMIG-797][DNBPLATMIG-389][DNBPLATMIG-754][DNBPLATMIG-797][DNBPLATMIG-529][DNBPLATMIG-475][DNBPLATMIG-762] Case details - Length of case name, containing implicated person - Creating case on a customer
    When I log into application by login: "admin" and password: "password"
    And I go to Customer with name: "<custName>"
    And I click icon button with hint: "Create a new AML case on Customer"
    Then I see value: "<caseName>" in field: "pairRight fieldspan_DNB_AML_CreateCaseTC_CaseName_Edit"
    And I enter value: "Test Case" to text field: "CASE_NARRATIVE"
    And I select value: "Norway Eiendom" from dropdown list with name: "ORGANIZATION_UNIT"
    And I select value: "AML - Manual" from dropdown list with name: "DOMAIN_ID"
    Then I see value: "Further Investigation on Case" in field: "pairRight fieldspan_DNB_AML_CreateCaseTC_CaseReason_Desc"
    When I click button with label: "Save"
    And I am getting Case ID from main content on Case Details Page
    And I logout from application

    Examples:
      | custName        | caseName         |
      | GUS KOUWENHOVEN | KOUWENHOVEN, GUS |

  @DNBPLATMIG-389
    @DNBPLATMIG-839
    @DNBPLATMIG-959
    @DNBPLATMIG-761
  Scenario Outline: [AC S2][DNBPLATMIG-389][DNBPLATMIG-839][DNBPLATMIG-959][DNBPLATMIG-761] Case details - Length of case name, containing implicated person - Validating case based on customer
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Cases" to call screen
    And I search for stored Case ID on All Cases Page
    And I wait for end of the processing
    And I click on first link in field "CASE_NAME" in section name: "Matching Cases"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    Then I see following values in table
      | VALUE        | FIELD NAME    | ROW NUMBER | SECTION NAME |
      | Main Subject | LINK_CODE     | 1          | Customers    |
      | Yes          | IS_IMPLICATED | 1          | Customers    |
    When I link Case to New Customer as Main Subject with customerName: "<newCustName>"
    And I select tab: "Case Details" in Assemble and View Case Information menu
    And I am getting Case ID from main content on Case Details Page
    And I logout from application

    Examples:
      | newCustName          |
      | ROBERT DOWNEY JUNIOR |

  @DNBPLATMIG-389
  @DNBPLATMIG-839
  @DNBPLATMIG-959
  @DNBPLATMIG-761
  Scenario: [AC S2][DNBPLATMIG-389][DNBPLATMIG-839][DNBPLATMIG-959][DNBPLATMIG-761] Case details - Length of case name, containing implicated person - Unlinking Customer from Case
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Cases" to call screen
    And I search for stored Case ID on All Cases Page
    And I wait for end of the processing
    And I click on first link in field "CASE_NAME" in section name: "Matching Cases"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I click icon button with hint: "Unlink Customer from Case", in row: "1" in field " UNLINK_IMG_SRC" in section name: "Customers"
    Then I see following values in table
      | VALUE           | FIELD NAME        | ROW NUMBER | SECTION NAME |
      | Unknown         | LINK_CODE         | 1          | Customers    |
      | No              | IS_IMPLICATED     | 1          | Customers    |
      | Make Implicated | CHANGE_IMPLICATED | 1          | Customers    |
    And I select tab: "Case Details" in Assemble and View Case Information menu
    And I am getting Case ID from main content on Case Details Page
    And I logout from application

  @DNBPLATMIG-389
  @DNBPLATMIG-839
  @DNBPLATMIG-959
  @DNBPLATMIG-761
  Scenario: [AC S2][DNBPLATMIG-389][DNBPLATMIG-839][DNBPLATMIG-959][DNBPLATMIG-761] Case details - Length of case name, containing implicated person - Make Implicated validation
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Cases" to call screen
    And I search for stored Case ID on All Cases Page
    And I wait for end of the processing
    And I click on first link in field "CASE_NAME" in section name: "Matching Cases"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    When I click on link with text: "Make Implicated"
    Then I see following values in table
      | VALUE        | FIELD NAME    | ROW NUMBER | SECTION NAME |
      | Main Subject | LINK_CODE     | 1          | Customers    |
      | Yes          | IS_IMPLICATED | 1          | Customers    |
    And I logout from application

  @DNBPLATMIG-389
    @DNBPLATMIG-839
    @DNBPLATMIG-959
    @DNBPLATMIG-761
  Scenario Outline: [AC S2][DNBPLATMIG-389][DNBPLATMIG-839][DNBPLATMIG-959][DNBPLATMIG-761] Case details - Length of case name, containing implicated person - Validating Case Name after Make Implicated action
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Cases" to call screen
    And I search for stored Case ID on All Cases Page
    And I wait for end of the processing
    And I click on first link in field "CASE_NAME" in section name: "Matching Cases"
    Then I see value: "<newCaseName>" in field: "pairRight fieldspan_AML__CaseName"
    And I logout from application

    Examples:
      | newCaseName    |
      | DOWNEY, ROBERT |

  @DNBPLATMIG-389
    @DNBPLATMIG-839
    @DNBPLATMIG-959
    @DNBPLATMIG-761
  Scenario Outline: [AC S2][DNBPLATMIG-389][DNBPLATMIG-839][DNBPLATMIG-959][DNBPLATMIG-761] Case details - Length of case name, containing implicated person - Unlinking customer from a case multiple times
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Cases" to call screen
    And I search for stored Case ID on All Cases Page
    And I wait for end of the processing
    And I click on first link in field "CASE_NAME" in section name: "Matching Cases"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I click icon button with hint: "Unlink Customer from Case", in row: "1" in field " UNLINK_IMG_SRC" in section name: "Customers"
    And I wait here for: "5" seconds
    And I click element with label: "Case Details"
    And I store value in field: "CASE_NAME"
    And I link Case to New Customer as Main Subject with customerName: "<custName>"
    And I link Case to New Customer as Main Subject with customerName: "AMOS MIDZI BERNARD"
    And I click element with label: "Case Details"
    Then I see value: "<caseName>" in field: "pairRight fieldspan_AML__CaseName"
    When I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I link Case to New Customer as Main Subject with customerName: "AHMAD ZERFAOUI"
    And I link Case to New Customer as Main Subject with customerName: "AGNES TAYLOR"
    And I enter value: "AHMAD ZERFAOUI" to filter field: "Name"
    And I click icon button with hint: "Unlink Customer from Case", in row: "1" in field " UNLINK_IMG_SRC" in section name: "Customers"
    And I clear filters on interactive section
    And I click element with label: "Case Details"
    Then I see value: "<caseName>" in field: "pairRight fieldspan_AML__CaseName"
    When I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I enter value: "<custName>" to filter field: "Name"
    And I click icon button with hint: "Unlink Customer from Case", in row: "1" in field " UNLINK_IMG_SRC" in section name: "Customers"
    And I clear filters on interactive section
    And I enter value: "AGNES TAYLOR" to filter field: "Name"
    And I click icon button with hint: "Unlink Customer from Case", in row: "1" in field " UNLINK_IMG_SRC" in section name: "Customers"
    And I clear filters on interactive section
    And I enter value: "AMOS MIDZI BERNARD" to filter field: "Name"
    And I click on link with text: "Make Implicated"
    And I clear filters on interactive section
    And I click element with label: "Case Details"
    Then I see value: "MIDZI BERNARD (MUGENVA) AMOS, AMOS" in field: "pairRight fieldspan_AML__CaseName"
    When I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I click icon button with hint: "Unlink Customer from Case", in row: "1" in field " UNLINK_IMG_SRC" in section name: "Customers"
    And I click element with label: "Case Details"
    And I run test for following jira stories: "DNBPLATMIG-763,DNBPLATMIG-761"
    Then I see value: "[CASE_NAME]" in field: "pairRight fieldspan_AML__CaseName"
    And I logout from application

    Examples:
      | custName        | caseName         |
      | GUS KOUWENHOVEN | KOUWENHOVEN, GUS |

  @DNBPLATMIG-389
    @DNBPLATMIG-839
    @DNBPLATMIG-959
    @DNBPLATMIG-761
  Scenario Outline: [AC S2][DNBPLATMIG-389][DNBPLATMIG-839][DNBPLATMIG-959][DNBPLATMIG-761] Case details - Length of case name, containing implicated person - Linking alert to the case
    When I log into application by login: "admin" and password: "password"
    And I unlock all entities
    When I create new Alert with alertDescription: "Test of customer name in Case", type: "AML - Manual", organizationUnit: "Norway Eiendom", score: "99"
    And I link Alert to New Customer as Main Subject with customerName: "<custName>"
    And I link to new Case with organization unit: "Norway Eiendom"
    Then I see value: "<caseName>" in field: "pairRight fieldspan_AML__CaseName"
    And I logout from application

    Examples:
      | caseName         | custName        |
      | KOUWENHOVEN, GUS | GUS KOUWENHOVEN |

  @DNBPLATMIG-389
    @DNBPLATMIG-839
    @DNBPLATMIG-959
    @DNBPLATMIG-761
  Scenario Outline: [AC S2][DNBPLATMIG-389][DNBPLATMIG-839][DNBPLATMIG-959][DNBPLATMIG-761] Case details - Length of case name, containing implicated person - Creating alert
    When I log into application by login: "admin" and password: "password"
    And I go to Customer with name: "<custName>"
    And I click on tab with part of label: "Alerts"
    And I click icon button with hint: "Create an Alert on this customer"
    And I enter value: "Test" to text field: "ALERT_TEXT"
    And I select value: "Norway Eiendom" from dropdown list with name: "ORGUNIT_ID"
    And I click button with label: "Continue"
    And I enter value: "99" to text field: "ALERT_SCORE"
    And I click button with label: "Save"
    And I click on link with text: "Alert Details"
    And I am getting Alert ID from main content on Alert Details Page
    And I logout from application

    Examples:
      | custName          |
      | ABDELGHANI MAZUTI |

  @DNBPLATMIG-389
    @DNBPLATMIG-839
    @DNBPLATMIG-959
    @DNBPLATMIG-761
  Scenario Outline: [AC S2][DNBPLATMIG-389][DNBPLATMIG-839][DNBPLATMIG-959][DNBPLATMIG-761] Case details - Length of case name, containing implicated person - Creating alert
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I am searching for an alert with a remembered id on All Alerts Page
    And I wait for end of the processing
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I select Subjects tab in Assemble and View Alert Information menu and go to: "Customers"
    And I click on link in row: "1" in field " CHANGE_MAIN_CUSTOMER" in section name: "Customers"
    And I link to new Case with organization unit: "Norway Eiendom"
    Then I see value: "<caseName>" in field: "pairRight fieldspan_AML__CaseName"
    And I logout from application

    Examples:
      | caseName           |
      | MAZUTI, ABDELGHANI |

#  # Known Bug will work when fixed
#  @DNBPLATMIG-763
#  Scenario: Case details -  Check structure of Case ID
#    When I log into application by login: "admin" and password: "password"
#    And I create new gCase with narrativeCase: "test", type: "AML", organizationUnit: "Norway Eiendom"
#    And I store value in field: "CASE_NAME"
#    And I see last: "4" characters as text: "EINO" from value: "[CASE_NAME]" in field with name: "CASE_NAME"
#    And I select value: "Norway SME" from dropdown list with name: "ORGANIZATION_UNIT"
#    And I click element with label: "Update Case Details"
#    And I store value in field: "CASE_NAME"
#    And I see last: "4" characters as text: "SMNO" from value: "[CASE_NAME]" in field with name: "CASE_NAME"
#    And I logout from application
#    Then I am on login page

  @DNBPLATMIG-1051
  Scenario: [DNBPLATMIG-1051] Case details - The main customer is not set as main customer on case (case has only one main customer)
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "TestCase", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom"
    And I store value in field: "CURRENT_CASE_IDENTIFIER"
    And I create new Alert with alertDescription: "testAlert", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom", score: "99"
    And I link Alert to New Customer as Main Subject with customerName: "JULIA ROBERTS"
    And I link to Existing Case with name: "[CURRENT_CASE_IDENTIFIER]" to Alert
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I see value: "Main Subject" in field: "LINK_CODE" in row: "1" in section name: "Customers"
    And I create new Alert with alertDescription: "Test Case2", type: "AML - Suspicious Activity", organizationUnit: "Norway Eiendom", score: "99"
    And I link Alert to New Customer as Main Subject with customerName: "ABDELGHANI MAZUTI"
    And I link to Existing Case with name: "[CURRENT_CASE_IDENTIFIER]" to Alert
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I see value: "JULIA ROBERTS" in field: "CUSTOMER_NAME" in row: "1" in section name: "Customers"
    And I see value: "Main Subject" in field: "LINK_CODE" in row: "1" in section name: "Customers"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-1080
  Scenario: [DNBPLATMIG-1080] Case details -  AML - Manual cases should be reported to regulator by International Investigator
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "TestCase", type: "AML - Manual", organizationUnit: "UK LC"
    And I click AML Key Action button with label: "Report to Regulator"
    And I select value: "Case reported to regulator" from dropdown list with name: "REASON_CODE"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I see case status: "Reported"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2965
  Scenario: [DNBPLATMIG-2965] Case details -  External Employee Case being reported to Regulator
    When I log into application by login: "dnb_aml_uk_invest" and password: "Password1"
    And I create new Case with narrativeCase: "TestCase", type: "AML - Manual", organizationUnit: "UK LC"
    And I click AML Key Action button with label: "Report to Regulator"
    And I select value: "Case reported to regulator" from dropdown list with name: "REASON_CODE"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I see case status: "Reported"
    And I logout from application
    Then I am on login page

#  @DNBPLATMIG-2898
#  Scenario:  Creating a new Case on an Alert, 'Reported By' field populated with the Employee Number
#    When I log into application by login: "admin" and password: "password"
#    And I select menu option: "Administration->Authentication->Create User" to call screen
#    And I enter value: "ad2233" to text field: "LOGIN"
#    And I enter value: "Password1" to text field: "PASSWORD"
#    And I enter value: "Password1" to text field: "CONFIRM_PASSWORD"
#    And I enter value: "Test123" to text field: "FIRST_NAME"
#    And I enter value: "321Test" to text field: "LAST_NAME"
#    And I click button with label: "Save"
#    And I click element with label: "Groups"
#    And I select values: "Prg-NR_Login-DNB" from multi-choice list with name: "LIST_FROM"
#    And I click button to move from left to right
#    And I select values: "Prg-NR_Norway_SME_Case-DNB" from multi-choice list with name: "LIST_FROM"
#    And I click button to move from left to right
#    And I select values: "Prg-NR_Norway_SME_AML-DNB" from multi-choice list with name: "LIST_FROM"
#    And I click button to move from left to right
#    And I select values: "Prg-NR_Norway_PM_Case-DNB" from multi-choice list with name: "LIST_FROM"
#    And I click button to move from left to right
#    And I select values: "Prg-NR_Norway_PM_AML-DNB" from multi-choice list with name: "LIST_FROM"
#    And I click button to move from left to right
#    And I select values: "Prg-NR_Norway_PB_Case-DNB" from multi-choice list with name: "LIST_FROM"
#    And I click button to move from left to right
#    And I select values: "Prg-NR_Norway_PB_AML-DNB" from multi-choice list with name: "LIST_FROM"
#    And I click button to move from left to right
#    And I select values: "Prg-NR_Norway_Other_Case-DNB" from multi-choice list with name: "LIST_FROM"
#    And I click button to move from left to right
#    And I select values: "Prg-NR_Norway_Other_AML-DNB" from multi-choice list with name: "LIST_FROM"
#    And I click button to move from left to right
#    And I select values: "Prg-NR_Norway_Naeringseiendom_Case-DNB" from multi-choice list with name: "LIST_FROM"
#    And I click button to move from left to right
#    And I select values: "Prg-NR_Norway_Naeringseiendom_AML-DNB" from multi-choice list with name: "LIST_FROM"
#    And I click button to move from left to right
#    And I select values: "Prg-NR_Norway_Markets_Case-DNB" from multi-choice list with name: "LIST_FROM"
#    And I click button to move from left to right
#    And I select values: "Prg-NR_Norway_Markets_AML-DNB" from multi-choice list with name: "LIST_FROM"
#    And I click button to move from left to right
#    And I select values: "Prg-NR_Norway_Livsforsikring_Case-DNB" from multi-choice list with name: "LIST_FROM"
#    And I click button to move from left to right
#    And I select values: "Prg-NR_Norway_Livsforsikring_AML-DNB" from multi-choice list with name: "LIST_FROM"
#    And I click button to move from left to right
#    And I select values: "Prg-NR_Norway_LC_Case-DNB" from multi-choice list with name: "LIST_FROM"
#    And I click button to move from left to right
#    And I select values: "Prg-NR_Norway_LC_AML-DNB" from multi-choice list with name: "LIST_FROM"
#    And I click button to move from left to right
#    And I select values: "Prg-NR_Norway_Eiendom_Altinn_Case-DNB" from multi-choice list with name: "LIST_FROM"
#    And I click button to move from left to right
#    And I select values: "Prg-NR_Norway_Eiendom_AML-DNB" from multi-choice list with name: "LIST_FROM"
#    And I click button to move from left to right
#    And I select values: "Prg-NR_Norway_AssetManagement_Case-DNB" from multi-choice list with name: "LIST_FROM"
#    And I click button to move from left to right
#    And I select values: "Prg-NR_Norway_AssetManagement_AML-DNB" from multi-choice list with name: "LIST_FROM"
#    And I click button to move from left to right
#    And I click button with label: "Save"
#    And I logout from application
#    When I log into application by login: "ad2233" and password: "Password1"
#    And I create new Alert with alertDescription: "ad2233 Alert", type: "AML - Suspicious Activity", organizationUnit: "Norway PB ", score: "99"
#    And I store value in field: "ALERT_IDENTIFIER"
#    And I click Key Action button with label: "Reassign"
#    And I click button with label: "Save"
#    And I enter value: "AML Investigator" to text field: "USER_NAME"
#    And I click button with label: "Search"
#    And I click on link in row: "2" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
#    And I logout from application
#    When I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
#    And I select menu option: "Group Work->All Alerts" to call screen
#    And I click button with label: "Clear"
#    And I select current date to
#    And I click section with label: "Supplementary Attributes"
#    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
#    And I click button with label: "Search"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
#    And I click Key Action button with label: "Link To New Case"
#    And I see value: "ad2233" in field: "DNB_REPORTING_EMPLOYEE"
#    And I enter value: "ad2233 Test" to text field: "CASE_NARRATIVE"
#    And I select value: "Norway PB " from dropdown list with name: "DOMAIN_CODE"
#    And I click button with label: "Save"
#    And I see value: "ad2233" in field: "DNB_REPORTING_EMPLOYEE"
#