@ignore
@REVIEW_ME
@common
@P1
@ReadOnlyPermissionCDD_ODD
Feature: [BASE][P1] Read Only Permissions CDD and ODD

  Background:
    Given I open environment

    ########## 1990 Test Case 1 ##########
  @DNBPLATMIG-1990
  Scenario: Test icon button for ODD case readonly
    Then I am on login page
    And I log into application by login: "testuser_casereadonly" and password: "Password1"
    And I select menu option: "Group Work->All Cases" to call screen
    And I click button with label: "Clear"
    And I select current date to
    And I click button with label: "Search"
    And I click on link in row: "1" in field "CASE_NAME" in section name: "Matching Cases"
    And I do not see icon button with hint: "Attach new Note to selected alert(s)"
#    And I select Entities tab in Assemble and View Case Information menu and go to: "Current Alerts"
#    And I do not see icon button with hint: "Attach new Note to selected alert(s)"
    And I logout from application
    Then I am on login page

    ########## 1990 Test Case 2 ##########
  @DNBPLATMIG-1990
  Scenario: Test for Home Page: DNB_WLM_HomePage
    Then I am on login page
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Administration->Authentication->Users" to call screen
    And I enter value: "testuser_casereadonly" to filter field: "Login"
    And I click on link in row: "1" in field "LOGIN" in section name: "Users"
    And I click on tab with label: "Details"
    And I select value: "DNB_WLM_HomePage" from dropdown list with name: "HOME_PAGE_ID"
    And I click button with label: "Save"
    And I logout from application
    Then I am on login page
    And I log into application by login: "testuser_casereadonly" and password: "Password1"
    And I see warning containing message: "Your privileges do not allow you to view this screen."
    And I logout from application
    Then I am on login page

########## 1990 Test Case 3 ##########
  @DNBPLATMIG-1990
  Scenario: Test for Home Page: DNB_GenericHomePage
    Then I am on login page
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Administration->Authentication->Users" to call screen
    And I enter value: "testuser_casereadonly" to filter field: "Login"
    And I click on link in row: "1" in field "LOGIN" in section name: "Users"
    And I click on tab with label: "Details"
    And I select value: "DNB_GenericHomePage" from dropdown list with name: "HOME_PAGE_ID"
    And I click button with label: "Save"
    And I logout from application
    Then I am on login page
    And I log into application by login: "testuser_casereadonly" and password: "Password1"
    And I see warning containing message: "Your privileges do not allow you to view this screen."
    And I logout from application
    Then I am on login page

########## 1990 Test Case 4 ##########
  @DNBPLATMIG-1990
  Scenario: Test for Home Page: DNB_InvestigatorHomePage
    Then I am on login page
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Administration->Authentication->Users" to call screen
    And I enter value: "testuser_casereadonly" to filter field: "Login"
    And I click on link in row: "1" in field "LOGIN" in section name: "Users"
    And I click on tab with label: "Details"
    And I select value: "DNB_InvestigatorHomePage" from dropdown list with name: "HOME_PAGE_ID"
    And I click button with label: "Save"
    And I logout from application
    Then I am on login page
    And I log into application by login: "testuser_casereadonly" and password: "Password1"
    And I see warning containing message: "Your privileges do not allow you to view this screen."
    And I logout from application
    Then I am on login page

########## 1990 Test Case 5 ##########
  @DNBPLATMIG-1990
  Scenario: Test for invisibility of key actions in any Case
    Then I am on login page
    And I log into application by login: "testuser_casereadonly" and password: "Password1"
    And I select menu option: "Group Work->All Cases" to call screen
    And I click button with label: "Clear"
    And I select current date to
    And I click button with label: "Search"
    And I click on link in row: "1" in field "CASE_NAME" in section name: "Matching Cases"
    And I do not see any key actions
    And I logout from application
    Then I am on login page

########## 1995 Test Case 1 ##########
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

########## 1995 Test Case 2 ##########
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

########## 1995 Test Case 3 ##########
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

########## 1995 Test Case 4 ##########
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

########## 1995 Test Case 5,6 ##########
  @DNBPLATMIG-1995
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
    And I logout from application
    Then I am on login page

########### 1995 Test Case 7 ########## Because of the changes made in the aplication the test won't be needed, Test for case that checked Maching alerts
#  @DNBPLATMIG-1995
#  Scenario: Test for no sections with Cases
#    Then I am on login page
#    And I log into application by login: "testuser_casereadonly" and password: "Password1"
#    And I select menu option: "Group Work->All Alerts" to call screen
#    And I click button with label: "Clear"
#    And I click calendar icon button with hint: "Created Between To Calendar Control"
#    And I click button with label: "Today"
#    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
#    And I select value: "Linked" from dropdown list with name: "STATUS_RESOURCE_KEY"
#    And I click button with label: "Search"
#    And I click popup with hint: "Related Cases", in row: "1" in field "RELATED_CASE" in section name: "Matching Alerts"
#    And I click on link in row: "1" in field "cell_EIM_AlertListAlertMayRelatedCases_CaseName" in popup name: "Related Cases"
#    And I see warning containing message: "Your privileges do not allow you to view this screen."
#    And I logout from application
#    Then I am on login page

    ########## 2038 Test Case 1 ##########
  @DNBPLATMIG-2038
  Scenario:  Test for no Cases screen in navigation
    Then I am on login page
    And I log into application by login: "cdd_readonly" and password: "Password1"
    And I do not see menu option: "Group Work->All Cases"
    And I do not see menu option: "My Work"
    And I do not see menu option: "Dashboards"
    And I see menu option: "Group Work->All Alerts"
    And I logout from application
    Then I am on login page

    ########## 2038 Test Case 2 ##########
  @DNBPLATMIG-2038
  Scenario:  Test for visibility of key actions in any alert
    Then I am on login page
    And I log into application by login: "cdd_readonly" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I click button with label: "Clear"
    And I select current date to
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I do not see any key actions
    And I logout from application
    Then I am on login page

########## 2038 Test Case 3 ##########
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

########## Test Case 4 ##########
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

########## 2038 Test Case 5 ##########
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

########## 2038 Test Case 6,7 ##########
  @DNBPLATMIG-2038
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
