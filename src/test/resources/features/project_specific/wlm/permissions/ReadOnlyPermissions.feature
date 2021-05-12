#mvn clean test -Dcucumber.filter.tags=@all and not @ignore -DreuseBrowser=true -Denv=http://iedc1nkmdevv0624:9081/netreveal/loginPerform.do -DgridURL=http://iedc1nkmdevv0694:4444/wd/hub -Dbrowser=Chrome -Dworkspace=/var/jenkins_home/workspace/AT_RunBAETests -DprojectName=DNB_UPGRADE_LOT3 -Dthreads=3 -Dmaximise=true -Dresolution=1920x1080 -DbuildNo=395 -DappVersion=7.7
@ignore
@REVIEW_ME

@common
@P1
@ReadOnlyPermissionWLM
Feature: [BASE][P1] Read Only Permissions WLM

  Background:
    Given I open environment

########## 2040 Test Case 1 ##########
  @DNBPLATMIG-2040
  Scenario:  Test for visibility of key actions in any alert
    Then I am on login page
    And I log into application by login: "testuser_wlmbatchreadonly" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I click button with label: "Clear"
    And I click calendar icon button with hint: "Created Between To Calendar Control"
    And I click button with label: "Today"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I do not see any key actions
    And I logout from application
    Then I am on login page

    ########## 2040 Test Case 2 ##########
  @DNBPLATMIG-2040
  Scenario: Test for Home Page: DNB_WLM_HomePage
    Then I am on login page
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Administration->Authentication->Users" to call screen
    And I enter value: "testuser_wlmbatchreadonly" to filter field: "Login"
    And I click on link in row: "1" in field "LOGIN" in section name: "Users"
    And I click on tab with label: "Details"
    And I select value: "DNB_WLM_HomePage" from dropdown list with name: "HOME_PAGE_ID"
    And I click button with label: "Save"
    And I logout from application
    Then I am on login page
    And I log into application by login: "testuser_wlmbatchreadonly" and password: "Password1"
    And I see warning containing message: "Your privileges do not allow you to view this screen."
    And I logout from application
    Then I am on login page


########## 2040 Test Case 3 ##########
  @DNBPLATMIG-2040
  Scenario: Test for Home Page: DNB_GenericHomePage
    Then I am on login page
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Administration->Authentication->Users" to call screen
    And I enter value: "testuser_wlmbatchreadonly" to filter field: "Login"
    And I click on link in row: "1" in field "LOGIN" in section name: "Users"
    And I click on tab with label: "Details"
    And I select value: "DNB_GenericHomePage" from dropdown list with name: "HOME_PAGE_ID"
    And I click button with label: "Save"
    And I logout from application
    Then I am on login page
    And I log into application by login: "testuser_wlmbatchreadonly" and password: "Password1"
    And I see warning containing message: "Your privileges do not allow you to view this screen."
    And I logout from application
    Then I am on login page

########## 2040 Test Case 4 ##########
  @DNBPLATMIG-2040
  Scenario: Test for Home Page: DNB_InvestigatorHomePage
    Then I am on login page
    And I log into application by login: "admin" and password: "password"
    And I select menu option: "Administration->Authentication->Users" to call screen
    And I enter value: "testuser_wlmbatchreadonly" to filter field: "Login"
    And I click on link in row: "1" in field "LOGIN" in section name: "Users"
    And I click on tab with label: "Details"
    And I select value: "DNB_InvestigatorHomePage" from dropdown list with name: "HOME_PAGE_ID"
    And I click button with label: "Save"
    And I logout from application
    Then I am on login page
    And I log into application by login: "testuser_wlmbatchreadonly" and password: "Password1"
    And I see warning containing message: "Your privileges do not allow you to view this screen."
    And I logout from application
    Then I am on login page


########## 2040Test Case 5,6  ##########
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

########## 2040 Test Case 6 ##########
  @DNBPLATMIG-2040
  Scenario: Test for no sections with Cases
    Then I am on login page
    And I log into application by login: "testuser_wlmbatchreadonly" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I click button with label: "Clear"
    And I click calendar icon button with hint: "Created Between To Calendar Control"
    And I click button with label: "Today"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Linked" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I click popup with hint: "Related Cases", in row: "1" in field "RELATED_CASE" in section name: "Matching Alerts"
    And I click on link in row: "1" in field "cell_EIM_AlertListAlertMayRelatedCases_CaseName" in popup name: "Related Cases"
    And I see warning containing message: "Your privileges do not allow you to view this screen."
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I select Entities tab in Assemble and View Alert Information menu and go to: "Related Cases"
    And I click on link in row: "1" in field "CASE_NAME" in section name: "Related Cases"
    And I see warning containing message: "Your privileges do not allow you to view this screen."
    And I logout from application
    Then I am on login page
