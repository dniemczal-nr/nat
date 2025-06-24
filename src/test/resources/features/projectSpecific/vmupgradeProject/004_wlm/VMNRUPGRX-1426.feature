#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-1426" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-1426
@wlm_regression
@full_regression

@mk_testing

Feature: [VMNRUPGRX-1426] - WLM Alert in New Status, does update the flags in Alert or Subject Audit log

  Background:
    Given I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server
    Given I open NetReveal Environment

  Scenario Outline: Put CUSTOMERS files to be processed by BatchBridge Data Acquisition
    When I increment endofday by one
    And I read and store date from endofday file from BATCH server
    Given I create a customer with "BEAST_MK_" from template, edit it with "" and put it into the file
    And I create customers file "CUSTOMERS_YYYYMMDD.txt" and save it
    And I insert file "CUSTOMERS_YYYYMMDD.txt" from "./" with correct end of day into directory
    And I delete the file "CUSTOMERS_YYYYMMDD.txt" from "./"
    Then I wait to have number of deleted signals increased by "1" than stored for "210" seconds
    And The remembered customer is present in Customers table
    And The remembered customer has an open alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I enter the remembered customerId into the field with xpath "//input[@name="CUSTOMER_SOURCE_REF_ID"]"
    And I click button with label: "Search"
    Then I select the first available Customer on Customers Page
    When I select the first not locked Wlm Alert on the All Alerts Page
    And I click element by id: "VMWLM_AuditLogs_New_EimInt_v47tab"
    Then I get table with name "VMWLM_AuditLogs_New_EimInt_v47_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field   | value                     |
      | Comment | Create Alert              |
      | Reason  | Alert ready for treatment |
    Then I extract and verify the presence of values in the table
      | field   | value                                     |
      | Comment | Open WLM Alert Flag has been updated to Y |
      | Reason  | Alert ready for treatment                 |
    And I click on element with XPath: "//span[contains(@class, 'fieldspan_EIM_AlertSubjectDetailsSubjectID')]//a[.//input[@name='SUBJECT_SRC_REF_ID']]"
    And I click element by id: "EIM_CustHistoryHeadHistorytab"
    Then I get table with name "EIM_CustAuditLog_Results_interactiveListTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field   | value                                     |
      | Comment | Open WLM Alert Flag has been updated to Y |
      | Reason  | Alert ready for treatment                 |
    Examples:
      | user         |
      | test_lpe_inv |