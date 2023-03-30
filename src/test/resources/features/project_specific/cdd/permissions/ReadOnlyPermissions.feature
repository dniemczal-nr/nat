@all
@common
@P1
@CDD_ODD_ReadOnly
Feature: [BASE][P1]  ODD/CDD Alert Read Only

  Background:
    Given I open environment

  @DNBPLATMIG-1995
  Scenario:  ODD ReadOnly
    When I log into application by login: "testuser_oddreadonly" and password: "Password1"
    Then I see menu option: "Logout"
    Then I see menu option: "Group Work->All Alerts"
    Then I see menu option: "Group Work->All Minor Groups"
    Then I see menu option: "Back Office->Subjects->Customers"
    Then I see menu option: "Back Office->Subjects->Associated Parties"
    Then I see menu option: "Back Office->Subjects->Counterparties"
    Then I see menu option: "Back Office->Accounts"
    Then I see menu option: "Back Office->Transactions"
    Then I see menu option: "Back Office->Cards"
    Then I see menu option: "Back Office->Events"
    Then I see menu option: "Back Office->Search Customer Score"
    Then I see menu option: "Help->About"
    And I select menu option: "Logout" to call screen
#    And I logout from application
    Then I am on login page

  @DNBPLATMIG-1995
  Scenario: Test for Home Page: DNB_WLM_HomePage
    Then I am on login page
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Administration->Authentication->Users" to call screen
    And I enter value: "testuser_oddreadonly" to filter field: "Login"
    And I click on link in row: "1" in field "LOGIN" in section name: "Users"
    And I click on tab with label: "Details"
    And I select value: "DNB_WLM_HomePage" from dropdown list with name: "HOME_PAGE_ID"
    And I click button with label: "Save"
    And I logout from application
    Then I am on login page
    And I log into application by login: "testuser_oddreadonly" and password: "Password1"
    And I see warning containing message: "Your privileges do not allow you to view this screen."
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-1995
  Scenario: Test for Home Page: DNB_GenericHomePage
    Then I am on login page
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Administration->Authentication->Users" to call screen
    And I enter value: "testuser_oddreadonly" to filter field: "Login"
    And I click on link in row: "1" in field "LOGIN" in section name: "Users"
    And I click on tab with label: "Details"
    And I select value: "DNB_GenericHomePage" from dropdown list with name: "HOME_PAGE_ID"
    And I click button with label: "Save"
    And I logout from application
    Then I am on login page
    And I log into application by login: "testuser_oddreadonly" and password: "Password1"
    And I see warning containing message: "Your privileges do not allow you to view this screen."
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-1995
  Scenario: Test for Home Page: DNB_InvestigatorHomePage
    Then I am on login page
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Administration->Authentication->Users" to call screen
    And I enter value: "testuser_oddreadonly" to filter field: "Login"
    And I click on link in row: "1" in field "LOGIN" in section name: "Users"
    And I click on tab with label: "Details"
    And I select value: "DNB_InvestigatorHomePage" from dropdown list with name: "HOME_PAGE_ID"
    And I click button with label: "Save"
    And I logout from application
    Then I am on login page
    And I log into application by login: "testuser_oddreadonly" and password: "Password1"
    And I see warning containing message: "Your privileges do not allow you to view this screen."
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-1995
  Scenario: Test for invisibility of key actions in any Alert
    Then I am on login page
    And I log into application by login: "testuser_oddreadonly" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I click button with label: "Clear"
    And I select current date to
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I do not see any key actions
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-1995
  @DNBPLATMIG-2146
  @DNBPLATMIG-2777
  Scenario: Test for no functionality for Cases and Alerts
    Then I am on login page
    And I log into application by login: "testuser_casereadonly" and password: "Password1"
    And I select menu option: "Back Office->Subjects->Customers" to call screen
    And I do not see icon button with hint: "Link customer(s) to an existing case"
    And I do not see icon button with hint: "Create Alert on selected customer(s)"
    And I select menu option: "Back Office->Accounts" to call screen
    And I do not see icon button with hint: "Link selected Account(s) to an existing case"
    And I do not see icon button with hint: "Create Alert on selected account(s)"
    And I select menu option: "Back Office->Transactions" to call screen
    And I do not see icon button with hint: "Link selected Transaction(s) to an existing case"
    And I do not see icon button with hint: "Create Alert on selected Transaction(s)"
    And I select menu option: "Back Office->Cards" to call screen
    And I do not see icon button with hint: "Link selected cards(s) to an existing case"
    And I do not see icon button with hint: "Create Alert on selected cards(s)"
    And I run test for following jira stories: "DNBPLATMIG-2777"
    And I select menu option: "Group Work->All Cases" to call screen
    And I enter value: "%0%" to text field: "CASE_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "CASE_NAME" in section name: "Matching Cases"
    And I do not see button with label: "Save"
    And I do not see any element with id: "EIM_Narrative_3EIM_CaseNarrativeCancel_20_spanicon"
    And I clear step specific jiras
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2038
  @DNBPLATMIG-2146
  Scenario:  Test for no Cases screen in navigation
    Then I am on login page
    And I log into application by login: "cdd_readonly" and password: "Password1"
    Then I see menu option: "Group Work->All Alerts"
    Then I see menu option: "Group Work->All Minor Groups"
    Then I see menu option: "Back Office->Subjects->Customers"
    Then I see menu option: "Back Office->Subjects->Associated Parties"
    Then I see menu option: "Back Office->Subjects->Counterparties"
    Then I see menu option: "Back Office->Accounts"
    Then I see menu option: "Back Office->Transactions"
    Then I see menu option: "Back Office->Cards"
    Then I see menu option: "Back Office->Events"
    Then I see menu option: "Back Office->Search Customer Score"
    Then I see menu option: "Help->About"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2038
  Scenario: Test for Home Page: DNB_WLM_HomePage
    Then I am on login page
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Administration->Authentication->Users" to call screen
    And I enter value: "cdd_readonly" to filter field: "Login"
    And I click on link in row: "1" in field "LOGIN" in section name: "Users"
    And I click on tab with label: "Details"
    And I select value: "DNB_WLM_HomePage" from dropdown list with name: "HOME_PAGE_ID"
    And I click button with label: "Save"
    And I logout from application
    Then I am on login page
    And I log into application by login: "cdd_readonly" and password: "Password1"
    And I see warning containing message: "Your privileges do not allow you to view this screen."
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2968
  Scenario: Test for Employee domain only
    Then I am on login page
    And I log into application by login: "employee" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I see following values in dropdown field
      | VALUE                   | DROPDOWN FIELD NAME |
      | AML - Employee          | DOMAIN_ID           |
      | AML - External Employee | DOMAIN_ID           |
      | CDD - Employee          | DOMAIN_ID           |
      | ODD - Employee          | DOMAIN_ID           |
      | WLM - Employee          | DOMAIN_ID           |
    And I select View with name: "Watch List Manager"
    And I click button with label: "Clear"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I see following values in dropdown field
      | VALUE          | DROPDOWN FIELD NAME |
      | WLM - Employee | DOMAIN_ID           |
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I see following values in dropdown field
      | VALUE                   | DROPDOWN FIELD NAME |
      | AML - Employee          | DOMAIN_ID           |
      | AML - External Employee | DOMAIN_ID           |
      | CDD - Employee          | DOMAIN_ID           |
      | ODD - Employee          | DOMAIN_ID           |
      | WLM - Employee          | DOMAIN_ID           |
    And I do not see menu option: "Dashboards"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2038
  Scenario: Test for Home Page: DNB_GenericHomePage
    Then I am on login page
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Administration->Authentication->Users" to call screen
    And I enter value: "cdd_readonly" to filter field: "Login"
    And I click on link in row: "1" in field "LOGIN" in section name: "Users"
    And I click on tab with label: "Details"
    And I select value: "DNB_GenericHomePage" from dropdown list with name: "HOME_PAGE_ID"
    And I click button with label: "Save"
    And I logout from application
    Then I am on login page
    And I log into application by login: "cdd_readonly" and password: "Password1"
    And I see warning containing message: "Your privileges do not allow you to view this screen."
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2038
  Scenario: Test for Home Page: DNB_InvestigatorHomePage
    Then I am on login page
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Administration->Authentication->Users" to call screen
    And I enter value: "cdd_readonly" to filter field: "Login"
    And I click on link in row: "1" in field "LOGIN" in section name: "Users"
    And I click on tab with label: "Details"
    And I select value: "DNB_InvestigatorHomePage" from dropdown list with name: "HOME_PAGE_ID"
    And I click button with label: "Save"
    And I logout from application
    Then I am on login page
    And I log into application by login: "cdd_readonly" and password: "Password1"
    And I see warning containing message: "Your privileges do not allow you to view this screen."
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2040
  Scenario: Test for no functionality for Cases and Alerts
    Then I am on login page
    And I log into application by login: "testuser_wlmbatchreadonly" and password: "Password1"
    And I select menu option: "Back Office->Subjects->Customers" to call screen
    And I do not see icon button with hint: "Link customer(s) to an existing case"
    And I do not see icon button with hint: "Create Alert on selected customer(s)"
    And I select menu option: "Back Office->Accounts" to call screen
    And I do not see icon button with hint: "Link selected Account(s) to an existing case"
    And I do not see icon button with hint: "Create Alert on selected account(s)"
    And I select menu option: "Back Office->Transactions" to call screen
    And I do not see icon button with hint: "Link selected Transaction(s) to an existing case"
    And I do not see icon button with hint: "Create Alert on selected Transaction(s)"
    And I select menu option: "Back Office->Cards" to call screen
    And I do not see icon button with hint: "Link selected cards(s) to an existing case"
    And I do not see icon button with hint: "Create Alert on selected cards(s)"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-2038
  @DNBPLATMIG-2146
  Scenario: Test for no functionality for Cases and Alerts
    Then I am on login page
    And I log into application by login: "cdd_readonly" and password: "Password1"
    And I select menu option: "Back Office->Subjects->Customers" to call screen
    And I do not see icon button with hint: "Link customer(s) to an existing case"
    And I do not see icon button with hint: "Create Alert on selected customer(s)"
    And I select menu option: "Back Office->Accounts" to call screen
    And I do not see icon button with hint: "Link selected Account(s) to an existing case"
    And I do not see icon button with hint: "Create Alert on selected account(s)"
    And I select menu option: "Back Office->Transactions" to call screen
    And I do not see icon button with hint: "Link selected Transaction(s) to an existing case"
    And I do not see icon button with hint: "Create Alert on selected Transaction(s)"
    And I select menu option: "Back Office->Cards" to call screen
    And I do not see icon button with hint: "Link selected cards(s) to an existing case"
    And I do not see icon button with hint: "Create Alert on selected cards(s)"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-3119
  Scenario: [AC S3] Change of presentation in audit log and group work-all alerts for permission read only on alerts: Name of controller/investigator to be hidden
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "AML - Suspicious Activity" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I store value in field: "ALERT_IDENTIFIER"
    And I click AML Key Action button with label: "Assign To Me"
    And I logout from application
    When I log into application by login: "aml_readonly" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I click button with label: "Clear"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    Then I see value: "Permission denied" in field: "ASSIGNED_TO" in row: "1" in section name: "Matching Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    When I click element with label: "Audit Log"
    Then I see value: "Permission denied" in field: "cell_EIM_AuditPerformedBy_2" in row: "1" in section name: "Audit Log"
    When I select tab: "Audit" in Assemble and View Alert Information menu
    And I select performed current date to with hint performed between to
    And I click button with label: "Search"
    Then I see value: "Permission denied" in field: "cell_DNB_AuditAlertPerformedBy" in row: "1" in section name: "Audit Log"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-3119
  Scenario Outline: [AC S3] Change of presentation in audit log and group work-all alerts for permission read only on alerts: Name of controller/investigator to be hidden
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click element with label: "Alert Management"
    And I store value in field: "ALERT_IDENTIFIER"
    And I click Key Action button with label: "Assign To Me"
    And I logout from application
    When I log into application by login: "<user>" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I click button with label: "Clear"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    Then I see value: "Permission denied" in field: "ASSIGNED_TO" in row: "1" in section name: "Matching Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    When I click element with label: "Audit Log"
    Then I see value: "Permission denied" in field: "cell_EIM_AuditPerformedBy" in row: "1" in section name: "Audit Log"
    When I select tab: "Audit" in Assemble and View Alert Information menu
    And I select performed current date to with hint performed between to
    And I click button with label: "Search"
    Then I see value: "Permission denied" in field: "cell_DNB_AuditAlertPerformedBy" in row: "1" in section name: "Audit Log"
    And I logout from application
    Then I am on login page

    Examples:
      | user                 | domain                    |
      | cdd_readonly         | CDD - Customer Acceptance |
      | testuser_oddreadonly | CDD - ODD                 |




