#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-4649" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-4649
@aml_regression
@aml_regression_set_03
@full_regression

  #Before running this feature, ensure that the database contains accounts with the maximum length for ACCOUNT_SOURCE_REF_ID and ACCOUNT_SOURCE_UNIQUE_ID as per IFS specifications.

Feature: [VMNRUPGRX-4649] - Add Account to Monitoring List where Account_ID is the Maximum Length According to the IFS

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if Add Account to Monitoring List where Account_ID is the Maximum Length According to the IFS
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Accounts"
    And I execute the following query and get a "ACCOUNT_NAME"
      | SELECT ACCOUNT_NAME FROM ACCOUNTS a WHERE LENGTH(account_source_ref_id) = 40 AND LENGTH(ACCOUNT_SOURCE_UNIQUE_ID) = 60 |
    And I enter remembered "ACCOUNT_NAME" value into field with id "VMEIM_SearchAccount__VMEIM_SearchAccountName"
    And I click button with label: "Search"
    And I select the first available account on Accounts Page
    And I click element by id: "EIM_AccMonitoringHeadtab"
    And I select value: "AccountMonitoringList (AML - Suspicious Activity)" from dropdown list with name: "SHARED_LIST_ID"
    And I select a random value from the dropdown with id "EIM_AccMonAccount__REASON"
    And I enter date value with offset 10 days to text field with id: "EIM_AccMonAccount__EIM_AccMonAccountExpiryDate" and remember it as "myDate"
    And I enter value: "test" to text field with Id: "EIM_AccMonAccount__EIM_AccMonAccountComments"
    And I click button with label: "EIM_AccMonAccountEIM_AccMonitorAddOrUpdate0"
    And I get table with name "EIM_AccCurrentMonitors_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field           | value                     |
      | List            | AccountMonitoringList     |
      | Domain          | AML - Suspicious Activity |
      | Action Comments | test                      |
      | Expires On      | {myDate}                  |
    And I assert all dates in column "Expires On" in TABLE_CONTENT are in the future
    ###
    When I select value: "AccountMonitoringList (AML - Suspicious Activity)" from dropdown list with name: "SHARED_LIST_ID"
    And I select a random value from the dropdown with id "EIM_AccMonAccount__REASON"
    And I enter date value with offset 5 days to text field with id: "EIM_AccMonAccount__EIM_AccMonAccountExpiryDate" and remember it as "myDate1"
    And I enter value: "test" to text field with Id: "EIM_AccMonAccount__EIM_AccMonAccountComments"
    And I click button with label: "EIM_AccMonAccountEIM_AccMonitorAddOrUpdate0"
    And I get table with name "EIM_AccCurrentMonitors_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field           | value                     |
      | List            | AccountMonitoringList     |
      | Domain          | AML - Suspicious Activity |
      | Action Comments | test                      |
      | Expires On      | {myDate1}                 |
    And I assert all dates in column "Expires On" in TABLE_CONTENT are in the future
    ###
    When I select value: "AccountMonitoringList (AML - Suspicious Activity)" from dropdown list with name: "SHARED_LIST_ID"
    And I select a random value from the dropdown with id "EIM_AccMonAccount__REASON"
    And I enter date value with offset -10 days to text field with id: "EIM_AccMonAccount__EIM_AccMonAccountExpiryDate"
    And I enter value: "test" to text field with Id: "EIM_AccMonAccount__EIM_AccMonAccountComments"
    And I click button with label: "EIM_AccMonAccountEIM_AccMonitorAddOrUpdate0"
    Then I assert that I can see any element with the following texts
      | no rows found |
    ###
    When I select value: "AM1List (AML - Suspicious Activity)" from dropdown list with name: "SHARED_LIST_ID"
    And I select a random value from the dropdown with id "EIM_AccMonAccount__REASON"
    And I enter date value with offset 15 days to text field with id: "EIM_AccMonAccount__EIM_AccMonAccountExpiryDate" and remember it as "myDate2"
    And I enter value: "test" to text field with Id: "EIM_AccMonAccount__EIM_AccMonAccountComments"
    And I click button with label: "EIM_AccMonAccountEIM_AccMonitorAddOrUpdate0"
    And I get table with name "EIM_AccCurrentMonitors_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field           | value                     |
      | List            | AM1List                   |
      | Domain          | AML - Suspicious Activity |
      | Action Comments | test                      |
      | Expires On      | {myDate2}                 |
    And I assert all dates in column "Expires On" in TABLE_CONTENT are in the future
    ###
    When I select value: "AM1List (AML - Suspicious Activity)" from dropdown list with name: "SHARED_LIST_ID"
    And I select a random value from the dropdown with id "EIM_AccMonAccount__REASON"
    And I enter date value with offset 5 days to text field with id: "EIM_AccMonAccount__EIM_AccMonAccountExpiryDate" and remember it as "myDate3"
    And I enter value: "test" to text field with Id: "EIM_AccMonAccount__EIM_AccMonAccountComments"
    And I click button with label: "EIM_AccMonAccountEIM_AccMonitorAddOrUpdate0"
    And I get table with name "EIM_AccCurrentMonitors_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field           | value                     |
      | List            | AM1List                   |
      | Domain          | AML - Suspicious Activity |
      | Action Comments | test                      |
      | Expires On      | {myDate3}                 |
    And I assert all dates in column "Expires On" in TABLE_CONTENT are in the future
    ###
    When I select value: "AM1List (AML - Suspicious Activity)" from dropdown list with name: "SHARED_LIST_ID"
    And I select a random value from the dropdown with id "EIM_AccMonAccount__REASON"
    And I enter date value with offset -10 days to text field with id: "EIM_AccMonAccount__EIM_AccMonAccountExpiryDate"
    And I enter value: "test" to text field with Id: "EIM_AccMonAccount__EIM_AccMonAccountComments"
    And I click button with label: "EIM_AccMonAccountEIM_AccMonitorAddOrUpdate0"
    Then I assert that I can see any element with the following texts
      | no rows found |
    And I logout

    Examples:
      | user                |
      | test_lpe_risksysmgr |
      | test_lpe_inv        |
      | test_lpe_fraudtech  |
      | test_lpe_supr       |
      | test_lpe_mgr        |
      | test_lpe_snrinv     |
