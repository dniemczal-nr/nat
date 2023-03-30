#mvn clean test -Dcucumber.filter.tags=@all and not @ignore -DreuseBrowser=true -Denv=http://iedc1nkmdevv0624:9081/netreveal/loginPerform.do -DgridURL=http://iedc1nkmdevv0694:4444/wd/hub -Dbrowser=Chrome -Dworkspace=/var/jenkins_home/workspace/AT_RunBAETests -DprojectName=DNB_UPGRADE_LOT3 -Dthreads=3 -Dmaximise=true -Dresolution=1920x1080 -DbuildNo=395 -DappVersion=7.7
@all
@common
@P1
@ReadOnlyPermissionWLM
Feature: [BASE][P1] Read Only Permissions WLM

  Background:
    Given I open environment

  @DNBPLATMIG-2040
  Scenario:  Test for visibility of key actions in any alert
    Then I am on login page
    And I log into application by login: "testuser_wlmbatchreadonly" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I do not see any key actions
    And I logout from application
    Then I am on login page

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

  @DNBPLATMIG-3119
  Scenario: [AC S3] Change of presentation in WLM audit log and group work-all alerts for permission read only on alerts: Name of controller/investigator to be hidden
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I click button with label: "Search"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click element with label: "Alert Management"
    And I store value in field: "ALERT_IDENTIFIER"
    And I click WLM Key Action button with label: "Assign To Me"
    And I logout from application
    When I log into application by login: "testuser_wlm_readonly" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    Then I see value: "Permission denied" in field: "ASSIGNED_TO" in row: "1" in section name: "Matching Alerts"
    And I select View with name: "Watch List Manager"
    And I click button with label: "Clear"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    Then I see value: "Permission denied" in field: "ASSIGNED_TO" in row: "1" in section name: "Matching WLM Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
    When I click element with label: "Audit Logs"
    Then I see value: "Permission denied" in field: "cell_WLM_performedBy_New_v47" in row: "1" in section name: "Audit Logs"
    When I select tab: "Audit" in Assemble and View Alert Information menu
    And I select performed current date to with hint performed between to
    And I click button with label: "Search"
    Then I see value: "Permission denied" in field: "cell_DNB_AuditAlertPerformedBy" in row: "1" in section name: "Audit Log"
    And I logout from application
    Then I am on login page