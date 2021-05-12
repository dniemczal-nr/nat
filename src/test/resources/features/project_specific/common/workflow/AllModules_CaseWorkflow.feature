@ignore
@REVIEW_ME

@common
@P1
@Case_Workflows
Feature: [AML][P1] All modules - Case workflows

  Background:
    Given I open environment

  @DNBPLATMIG-1651
  Scenario: WLM - Case workflows
    When I log into application by login: "admin" and password: "password"

    Then I logout from application

  @DNBPLATMIG-1651
  Scenario: CDD - Case workflows
    When I log into application by login: "admin" and password: "password"

    Then I logout from application

  @DNBPLATMIG-1651
  Scenario: ODD - Case workflows
    When I log into application by login: "admin" and password: "password"

    Then I logout from application

  @DNBPLATMIG-1651
  Scenario: HomePage CDD- Case workflows
    When I log into application by login: "admin" and password: "password"

    Then I logout from application


  @DNBPLATMIG-1651
  Scenario: HomePage CDD-ODD - Case workflows
    When I log into application by login: "admin" and password: "password"

    Then I logout from application


  @DNBPLATMIG-1651
  Scenario: HomePage WLM - Case workflows
    When I log into application by login: "admin" and password: "password"

    Then I logout from application

#  @DNBPLATMIG-1651
#  Scenario: Customer - Case workflows
#    When I log into application by login: "admin" and password: "password"
#    And I go to Customer with id: "19701060000"
#    And I store value in field: "Cust_Name"
#    And I click arrow icon button with hint: "MainActionButton" and choose text link: "Link to Existing Case"
#    And I select value: "CDD - Customer Acceptance" from dropdown list with name: "DOMAIN_ID"
#    And I click button with label: "Search"
#    And I click on link in row: "1" in field "SELECT_CASE" in section name: "Matching Cases"
#    And I see value: "CDD - Customer Acceptance" in field: "DOMAIN_CODE"
#    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
#    And I enter value: "[Cust_Name]" to filter field: "Name"
#    And I click on link in row: "1" in field " CHANGE_IMPLICATED" in section name: "Customers"
#    And I click on link with text: "Case Details"
#    And I see value: "MUGHNIYAH, IMAD" in field: "CASE_NAME"
#    And I click Key Action button with label: "Assign to me"
#    And I click Key Action button with label: "Request Info"
#    And I enter value: "Test" to text field: "COMMENT"
#    And I click button with label: "Save"
#    And I see status: "Awaiting Information"
#    And I click Key Action button with label: "Info Received"
#    And I enter value: "Test" to text field: "COMMENT"
#    And I click button with label: "Save"
#    And I see status: "Under Investigation"
#    And I create Altinn Report with caseReasons: "Annet"
#    Then I logout from application
#
#  @DNBPLATMIG-1651
#  Scenario: Transactions - Case workflows
#    When I log into application by login: "admin" and password: "password"
#    And I select menu option: "Back Office->Transactions" to call screen
#    And I enter value: "TXN-NUM-1-20090105" to text field: "SOURCE_TXN_NUM"
#    And I click button with label: "Search"
#    And I click on link in row: "1" in field " SOURCE_TXN_NUM" in section name: "List View"
#    And I click arrow icon button with hint: "MainActionButton" and choose text link: "Link to Existing Case"
#    And I select value: "CDD - ODD" from dropdown list with name: "DOMAIN_ID"
#    And I click on link in row: "1" in field "SELECT_CASE" in section name: "Matching Cases"
#    And I see value: "CDD - ODD" in field: "DOMAIN_CODE"
#    And I select Subjects tab in Assemble and View Case Information menu and go to: "Customers"
#    And I enter value: "[Cust_Name]" to filter field: "Name"
#    And I click on link in row: "1" in field " CHANGE_IMPLICATED" in section name: "Customers"
#    And I click on link with text: "Case Details"
#    And I see value: "MUGHNIYAH, IMAD" in field: "CASE_NAME"
#    And I click Key Action button with label: "Assign to me"
#    And I click Key Action button with label: "Request Info"
#    And I enter value: "Test" to text field: "COMMENT"
#    And I click button with label: "Save"
#    And I see status: "Awaiting Information"
#    And I click Key Action button with label: "Info Received"
#    And I enter value: "Test" to text field: "COMMENT"
#    And I click button with label: "Save"
#    And I see status: "Under Investigation"
#    And I create Altinn Report with caseReasons: "Annet"
#    Then I logout from application

  @DNBPLATMIG-1651
  Scenario: Alerts - Case workflows
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    When I run test for following jira stories: "DNBPLATMIG-1577"
    And I see column: "CDD Risk" in section: "Matching Alerts"
    And I clear step specific jiras
    And I hove over element with title: "Create New Case"
    And I click on link with text: "CDD - ODD"
    And I click Key Action button with label: "Request Info"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I see case status: "Awaiting Information"
    And I click Key Action button with label: "Info Received"
    And I enter value: "Test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I see case status: "Under Investigation"
    And I create Altinn Report with caseReasons: "Annet"
    Then I logout from application

  @DNBPLATMIG-1651
  Scenario: toolbar button - Create Case by toolbar button
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
#    Create CDD - ODD Case by toolbar button
    And I hove over element with title: "Create New Case"
    And I click on link with text: "CDD - ODD"
    And I see value: "New Case" in field: "CASE_NAME"
    And I see value: "CDD - ODD" in field: "DOMAIN_CODE"
#    Create Transaction Filtering Case by toolbar button
    And I hove over element with title: "Create New Case"
    And I click on link with text: "Transaction Filtering"
    And I see value: "New Case" in field: "CASE_NAME"
    And I see value: "Filtering Transactions" in field: "DOMAIN_CODE"
#    Create WLM Case by toolbar button
    And I hove over element with title: "Create New Case"
    And I click on link with text: "WLM"
    And I see value: "New Case" in field: "CASE_NAME"
    And I see value: "WLM" in field: "DOMAIN_CODE"
    Then I logout from application