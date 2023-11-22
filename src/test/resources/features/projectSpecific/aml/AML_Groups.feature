@all
@aml
@P2
@User
Feature: [AML][P2] Processing - AML Investigator and Control Home Pages on User

  Background:
    Given I open environment

  @DNBPLATMIG-34
  Scenario: [DNBPLATMIG-34] User - AML Investigator and Control Home Pages
    When I run test for following jira stories: "DNBPLATMIG-747"
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Administration->Auditing->Audit Log Search" to call screen
    Then I see page with title: "Audit Log Search"
    When I select current date and time range
    And I click button with label: "Search"
    And I wait for end of the processing
    Then I see following columns in section
      | COLUMN NAME          | SECTION NAME  |
      | Timestamp            | User Activity |
      | Affected Object      | User Activity |
      | Affected Object Type | User Activity |
      | Initial State        | User Activity |
      | Final State          | User Activity |
      | Affected Object ID   | User Activity |
      | Actioned By          | User Activity |
      | Action               | User Activity |
      | Success              | User Activity |
    When I run test for following jira stories: "DNBPLATMIG-735"
    And I select menu option: "Administration->Authentication->Groups" to call screen
    And I run test for following jira stories: "DNBPLATMIG-606"
    And I enter value: "Prg-NR_Login-DNB" to filter field: "DNB_base_GroupName_filterCell"
    And I click on link in row: "1" in field "NAME" in section id: "DNB_base_GroupList"
    And I click element with label: "Roles"
    And I enter value: "DNB Login" to filter field: "GroupRoleGrant_RoleName_filterCell"
    Then I see value: "DNB Login" in field: "ROLE_NAME" in row: "1" in section name: "Roles"
    When I click icon button with hint: "[Alt+B] Back"
    And I enter value: "Prg-NR_Lock_Manager-DNB" to filter field: "DNB_base_GroupName_filterCell"
    And I click on link in row: "1" in field "NAME" in section id: "DNB_base_GroupList"
    And I click element with label: "Roles"
    And I enter value: "DNB Lock Manager" to filter field: "GroupRoleGrant_RoleName_filterCell"
    Then I see value: "DNB Lock Manager" in field: "ROLE_NAME" in row: "1" in section name: "Roles"
    When I enter value: "DNB Login" to filter field: "GroupRoleGrant_RoleName_filterCell"
    Then I see value: "DNB Login" in field: "ROLE_NAME" in row: "1" in section name: "Roles"
    When I click icon button with hint: "[Alt+B] Back"
    And I click button with label: "Filters"
    And I click element with label: "Clear Filters"
    And I run test for following jira stories: "DNBPLATMIG-461"
    And I click on link in row: "1" in field "NAME" in section id: "DNB_base_GroupList"
    And I click element with label: "Group Members"
    And I click button with label: "Save"
    And I click button to move from right to left
    And I click button with label: "Save"
    When I run test for following jira stories: "DNBPLATMIG-549"
    And I create random user with firstName: "Test", lastName: "User", password: "Password1", group: "Prg-NR_Norway_LC_AML-DNB"
    And I logout from application
    And I log into application by login: "[LOGIN]" and password: "Password1"
    Then I see page with title: "Home Page"
    And I see following columns in section
      | COLUMN NAME      | SECTION NAME |
      | Alert Identifier | AML Alerts   |
      | Main Customer    | AML Alerts   |
    When I logout from application
    #  LOG IN AS ADMIN
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Administration->Authentication->Users" to call screen
    And I type a value: "[LOGIN]" to filter field with id: "Users_Login"
    And I click on link in row: "1" in field "LOGIN" in section id: "DNB_base_userSearchResults"
    And I select value: "DNB_InvestigatorHomePage" from dropdown list with name: "HOME_PAGE_ID"
    And I click button with label: "Save"
    And I click element with label: "Groups"
    And I select value: "Prg-NR_Norway_LC_Case-DNB" from dropdown list with name: "LIST_FROM"
    And I click button to move from left to right
    And I select value: "Prg-NR_Norway_LC_AML-DNB" from dropdown list with name: "LIST_TO"
    And I click button to move from right to left
    And I click button with label: "Save"
    And I logout from application
    And I log into application by login: "[LOGIN]" and password: "Password1"
    Then I see page with title: "Investigator HomePage"
    And I see following columns in section
      | COLUMN NAME    | SECTION NAME |
      | Case Reference | Case List    |
      | Case Name      | Case List    |
    And I logout from application

  @DNBPLATMIG-917
  Scenario: [DNBPLATMIG-917] User - Officer Role
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "Test", type: "AML - Manual", organizationUnit: "Norway Eiendom"
    And I hove over element with title: "Case Details"
    And I click on link with text: "External Comment"
    And I enter value: "Test" to text field: "DNB_EXTERNAL_COMMENT"
    And I click button with label: "Save"
    And I link Case to New Customer as Main Subject with customerName: "CHADWICK BOSEMAN"
    And I click element with label: "Case Details"
    And I store value in field: "CASE_NAME"
    And I logout from application
    And I log into application by login: "UserReadOnly" and password: "Password1"
    And I go to Customer with name: "CHADWICK BOSEMAN"
    And I click on tab with part of label: "Comments from previous investigations"
    Then I see following values in table
      | VALUE               | FIELD NAME               | ROW NUMBER | SECTION NAME                          |
      | [CASE_NAME]         | cell_DNB_CaseName        | 1          | Comments from previous investigations |
      | Test                | cell_DNB_ExternalComment | 1          | Comments from previous investigations |
      | EINO                | cell_DNB_CaseOrgUnit     | 1          | Comments from previous investigations |
      | Under Investigation | cell_DNB_CaseStatus      | 1          | Comments from previous investigations |
    When I click element with label: "Summary"
    Then I see following values in field
      | VALUE            | FIELD NAME                                                     |
      | CHADWICK BOSEMAN | pairRight fieldspan_EIM_BioSummary_name                        |
      | 221298888        | pairRight fieldspan_EIM_BioSummary_CustRefId                   |
      | Norway LC        | pairRight fieldspan_EIM_BioSummary_orgUnit                     |
      | LOCAL GOVERNMENT | pairRight fieldspan_DNB_FullCustomerRecord_NACECodeDescription |
    And I logout from application

  @DNBPLATMIG-954
    @DNBPLATMIG-2845
  Scenario Outline: [DNBPLATMIG-954][DNBPLATMIG-2845] User - Read-only access user is not able to edit the details in case like change implicated on customers’ tab and document classification on attached files
    When I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "Test", type: "AML - Suspicious Activity", organizationUnit: "Norway LC"
    And I store value in field: "CASE_NAME"
    And I link Case to New Customer as Main Subject with customerId: "<custID>"
    And I go to Case with id: "[CASE_NAME]"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    Then I see icon button with hint: "Create Customer"
    When I logout from application
    And I log into application by login: "test_aml_control" and password: "Password1"
    And I go to Case with id: "[CASE_NAME]"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    Then I see value: "Permission denied" in field: "CHANGE_IMPLICATED" in the table
    And I do not see icon button with hint: "Create Customer"
    And I logout from application

    Examples:
      | custID      |
      | 11701050000 |

  @DNBPLATMIG-481
  Scenario: [DNBPLATMIG-481] User - Read access for business to basic Cases info and external case comment
    When I log into application by login: "test_aml_control" and password: "Password1"
    And I go to Customer with name: "%JULIA ROBERTS%"
    And I click on tab with part of label: "Comments from previous investigations"
    And I click element with label: "Summary"
    And I logout from application

  @DNBPLATMIG-1068
  @DNBPLATMIG-2053
  Scenario: [DNBPLATMIG-1068][DNBPLATMIG-2053] User - Controller can not link an alert to Existing case - Creating 1st alert
    When I log into application by login: "admin" and password: "password"
    And I create new Alert with alertDescription: "testControl", type: "AML - Suspicious Activity", organizationUnit: "Norway LC", score: "99"
    And I am getting Alert ID from main content on Alert Details Page
    And I logout from application

  @DNBPLATMIG-1068
  @DNBPLATMIG-2053
  Scenario: [DNBPLATMIG-1068][DNBPLATMIG-2053] User - Controller can not link an alert to Existing case - controllertest user and linking buttons visibility
    When I log into application by login: "controllertest" and password: "Password1"
    And I unlock all entities
    And I select menu option: "Group Work->All Alerts" to call screen
    And I am searching for an alert with a remembered id on All Alerts Page
    And I wait for end of the processing
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    Then I do not see button with label: "Link To Existing Case"
    And I do not see button with label: "Link To New Case"
    And I do not see button with label: "Link To Current Case"
    And I logout from application

  @DNBPLATMIG-1068
  @DNBPLATMIG-2053
  Scenario: [DNBPLATMIG-1068][DNBPLATMIG-2053] User - Controller can not link an alert to Existing case - Reassigning Alert
    When I log into application by login: "controllertest" and password: "Password1"
    And I unlock all entities
    And I select menu option: "Group Work->All Alerts" to call screen
    And I am searching for an alert with a remembered id on All Alerts Page
    And I wait for end of the processing
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click AML Key Action button with label: "Reassign"
    And I select value: "Alert Ready for Treatment" from dropdown list with name: "REASON_CODE"
    And I enter value: "AT" to text field: "COMMENT"
    And I click button with label: "Save"
    And I fulfill Search EIM User page with user: "aml controller"
    And I logout from application

  @DNBPLATMIG-1068
  @DNBPLATMIG-2053
  Scenario: [DNBPLATMIG-1068][DNBPLATMIG-2053] User - Controller can not link an alert to Existing case - Creating a new alert and linking it
    And I log into application by login: "admin" and password: "password"
    And I create new Alert with alertDescription: "testControl2", type: "AML - Suspicious Activity", organizationUnit: "Norway LC", score: "99"
    And I am getting Alert ID from main content on Alert Details Page
    And I link Case to Alert
    And I logout from application

  @DNBPLATMIG-1068
  @DNBPLATMIG-2053
  Scenario: [DNBPLATMIG-1068][DNBPLATMIG-2053] User - Controller can not link an alert to Existing case - Validating Linking from controltest user
    When I log into application by login: "controllertest" and password: "Password1"
    And I unlock all entities
    And I select menu option: "Group Work->All Alerts" to call screen
    And I am searching for an alert with a remembered id on All Alerts Page
    And I wait for end of the processing
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    Then I see value: "Linked" in field: "pairRight fieldspan_AML__Status"
    But I do not see button with label: "Unlink"
    And I logout from application

  @DNBPLATMIG-1068
  @DNBPLATMIG-2053
  Scenario: [DNBPLATMIG-1068][DNBPLATMIG-2053] User - Controller can not link an alert to Existing case - Status Triage validation from dnb_norwegian_aml_controller
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    And I select menu option: "My Work->My Alerts->My Active Alerts" to call screen
    And I maximize Search My Alerts section
    And I select value: "AML - Suspicious Activity" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Triage" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I select current date to
    And I click button with label: "Search"
    Then I see value: "Triage" in field: "STATUS_RESOURCE_KEY" in row: "1" in section name: "My Alerts"
    And I logout from application

  @DNBPLATMIG-2269
  Scenario: [DNBPLATMIG-2269] Check default All Alerts view if user was previously in another tab
    When I log into application by login: "admin" and password: "password"
    And I click on tab with label: "AML Alerts"
    And I enter value: "AML - Suspicious Activity" to filter field: "Type/Sub-Type"
    And I enter value: "Triage" to filter field: "Status"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "AML Alerts"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click element with label: "Alert Details"
    And I click element with label: "Notes"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click element with label: "Alert Details"
    And I see icon button with hint: "Add note"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-3085
  Scenario: [AC S1][DNBPLATMIG-3085] Check Investigator permissions ability to see "comments from previous investigations"
    When I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
    And I create new Case from Home Page by toolbar button with caseNarrative: "Test", type: "AML - Manual", organizationUnit: "Norway Eiendom"
    And I hove over element with title: "Case Details"
    And I click on link with text: "External Comment"
    And I enter value: "Test External Comment" to text field: "DNB_EXTERNAL_COMMENT"
    And I click button with label: "Save"
    And I hove over element with title: "Case Details"
    And I click on link with text: "External Comment"
    Then I see value: "Test External Comment" in text field: "DNB_EXTERNAL_COMMENT"
    When I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
    And I click icon button with hint: "Link Customer To Case"
    And I enter value: "* " to text field: "csr.CUSTOMER_NAME"
    And I select value: "Norway Eiendom" from dropdown list with name: "csr.ORGUNIT_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "SELECT_CUSTOMER" in section name: "Matching Customers"
    And I click on link in row: "1" in field "CUSTOMER_NAME" in section name: "Customers"
    And I click on tab with part of label: "Comments from previous investigations"
    Then I see value: "Test External Comment" in field: "cell_DNB_ExternalComment" in row: "1" in section name: "Comments from previous investigations"
    And I logout from application