Feature: Not working feature

  # Space for aggregating not working scenarios to come back to them in the free time

  @DNBPLATMIG-1077
  @DNBPLATMIG-2335
  Scenario: [DNBPLATMIG-1077][DNBPLATMIG-2335] Case details - Check new functionality in Case: counter, Subject-tree, External Comment, new reasons codes, close case and add new internal document
    When I run test for following jira stories: "DNBPLATMIG-802"
    And I log into application by login: "admin" and password: "password"
    And I create new Case with narrativeCase: "test", type: "AML - Manual", organizationUnit: "Norway Eiendom"
    And I store value in field: "CASE_NAME"
    And I hove over element with title: "Case Details"
    # Here fails, it can't clicks on Attached File
    And I click icon button with hint: "Attached File"
    And I enter value: "Test document" to text field: "DOCUMENT_NAME"
    And I click radio button with label: "External"
    And I click browse button with name: "DOCUMENT_URL" and upload file: "test.txt"
    And I click button with label: "Save"
    And I click icon button with hint: "Attach File"
    And I enter value: "Test document" to text field: "DOCUMENT_NAME"
    And I click radio button with label: "Internal"
    And I click browse button with name: "DOCUMENT_URL" and upload file: "test.txt"
    And I click button with label: "Save"
    And I click key action type: "Close" on Case Details Page
    And I click button with label: "Save"
    And I select Content tab in Assemble and View Case Information menu and go to: "Attached Files"
    And I click icon button with hint: "Attach File"
    And I enter value: "Test document" to text field: "DOCUMENT_NAME"
    And I see value: "Internal" in text field: "pairRight fieldspan_DNB_Document_Classification_Name "
    And I click browse button with name: "DOCUMENT_URL" and upload file: "test.txt"
    And I click button with label: "Save"
    And I logout from application
    Then I am on login page

    # Scenario not ready

  @DNBPLATMIG-2984
  Scenario Outline: Check Key action 'Return For Update' from status 'Pending Approval Altinn' (aml_norwegian_invest)
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
#    And I select menu option: "Administration->Authentication->Users" to call screen
#    And I enter value: "dnb_norwegian_aml_investigator" to filter field: "Login"
#    And I click on link in row: "1" in field "LOGIN" in section name: "Users"
#    And I click on tab with label: "Details"
#    And I select value: "DNB_InvestigatorHomePage" from dropdown list with name: "HOME_PAGE_ID"
#    And I click button with label: "Save"
#    And I go to Home Page
    And I create new Case with narrativeCase: "test", type: "<domain>", organizationUnit: "Norway Eiendom"
    And I store value in field: "CASE_NAME"
    And I link Case to New Customer as Main Subject with customerName: "%RUDD%"
    And I click Key Action button with label: "Create Altinn Report"
    And I select value: "Annet" from dropdown list with name: "MT2_REASON_ID"
    And I click button with label: "Save"
    And I click Key Action button with label: "Assign"
    And I enter value: "aml investigator" to text field: "USER_NAME"
    And I select value: "Prg-NR_Norway_Eiendom_Altinn_Case-DNB" from dropdown list: "GROUP_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_UserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I click Key Action button with label: "Submit to Altinn"
    And I click button with label: "Submit"
    And I see case status: "Pending Approval Altinn"
    # Test
    And I logout from application
    When I log into application by login: "dnb_norwegian_aml_investigator" and password: "Password1"
    And I enter value: "[CASE_NAME]" to filter field: "Case Reference"
    And I do not see any value in column name: "Submission Status" in section: "Case List"
    And I do not see any value in column name: "Error Type" in section: "Case List"
    And I do not see any value in column name: "Last Updated Timestamp" in section: "Case List"
    And I click on link in row: "1" in field "CASE_REFERENCE" in section name: "Case List"
    And I click Key Action button with label: "Resubmit"
    And I click button with label: "Save"
    And I see case status: "Altinn Review"
    And I go to Home Page
    And I enter value: "[CASE_NAME]" to filter field: "Case Reference"
    And I see value: "Altinn Review" in field: "STATUS_NAME" in row: "1" in section name: "Case List"
    And I do not see any value in column name: "Submission Status" in section: "Case List"
    And I do not see any value in column name: "Error Type" in section: "Case List"
    And I do not see any value in column name: "Last Updated Timestamp" in section: "Case List"
    And I logout from application

    Examples:
      | domain                    |
      | AML - Suspicious Activity |
      | AML - Manual              |
      | AML - External            |
      | CDD - Customer Acceptance |
      | CDD - ODD                 |
      | WLM - Sanctions & PEP     |

    # Scenario not ready

  @DNBPLATMIG-2984
  Scenario Outline: Check Key action 'Return For Update' from status 'Pending Approval Altinn' (Employee Case user)
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
#    And I select menu option: "Administration->Authentication->Users" to call screen
#    And I enter value: "admin" to filter field: "Login"
#    And I enter value: "admin" to filter field: "First Name"
#    And I click on link in row: "1" in field "LOGIN" in section name: "Users"
#    And I click on tab with label: "Details"
#    And I select value: "DNB_InvestigatorHomePage" from dropdown list with name: "HOME_PAGE_ID"
#    And I click button with label: "Save"
#    And I go to Home Page
    And I create new Case with narrativeCase: "test", type: "<domain>", organizationUnit: "Norway Eiendom"
    And I store value in field: "CASE_NAME"
    And I link Case to New Customer as Main Subject with customerName: "%RUDD%"
    And I click Key Action button with label: "Assign"
    And I enter value: "User EmplCase" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_UserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I click Key Action button with label: "Create Altinn Report"
    And I select value: "Annet" from dropdown list with name: "MT2_REASON_ID"
    And I click button with label: "Save"
    And I click Key Action button with label: "Submit to Altinn"
    And I click button with label: "Submit"
    And I see case status: "Pending Approval Altinn"
    # Test
    And I logout from application
    When I log into application by login: "user_case_all_empl_dom" and password: "Password1"
    And I enter value: "[CASE_NAME]" to filter field: "Case Reference"
    And I do not see any value in column name: "Submission Status" in section: "Case List"
    And I do not see any value in column name: "Error Type" in section: "Case List"
    And I do not see any value in column name: "Last Updated Timestamp" in section: "Case List"
    And I click on link in row: "1" in field "CASE_REFERENCE" in section name: "Case List"
    And I click Key Action button with label: "Resubmit"
    And I click button with label: "Save"
    And I see case status: "Altinn Review"
    And I go to Home Page
    And I enter value: "[CASE_NAME]" to filter field: "Case Reference"
    And I see value: "Altinn Review" in field: " STATUS_NAME" in row: "1" in section name: "Case List"
    And I do not see any value in column name: "Submission Status" in section: "Case List"
    And I do not see any value in column name: "Error Type" in section: "Case List"
    And I do not see any value in column name: "Last Updated Timestamp" in section: "Case List"
#    And I select menu option: "Administration->Authentication->Users" to call screen
#    And I enter value: "admin" to filter field: "Login"
#    And I enter value: "admin" to filter field: "First Name"
#    And I click on link in row: "1" in field "LOGIN" in section name: "Users"
#    And I click on tab with label: "Details"
#    And I select value: "DNB_GenericHomePage" from dropdown list with name: "HOME_PAGE_ID"
#    And I click button with label: "Save"
    And I logout from application

    Examples:
      | domain                  |
      | AML - External Employee |
      | AML - Employee          |
      | CDD - Employee          |
      | ODD - Employee          |
      | WLM - Employee          |

  @DNBPLATMIG-2878
  @DNBPLATMIG-3305
  Scenario: [AC S3] Performed By column on score related pages
    When I log into application by login: "admin" and password: "password"
    Then I select menu option: "Back Office->Subjects->Customers" to call screen
    And I click button with label: "Clear"
    And I enter value: "%a%" to text field: "CUSTOMER_NAME"
    And I click button with label: "Search"
    And I store value in field: "CUSTOMER_SOURCE_REF_ID" in row: "1" in section name: "Matching Customers"
    And I click on link in row: "1" in field "CUSTOMER_NAME" in section name: "Matching Customers"
    And I click on tab with label: "CDD Risk"
    And I store value in field: "PERFORMED_BY"
    # Fails because it catches br tag in value.
    And I see value: "[PERFORMED_BY]" in column: "cell_CDD_PerformedBy" in row: "1" in section name: "Customer CDD Risk History"
    And I click on tab with label: "Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "All Alerts"
    And I see value: "[PERFORMED_BY]" in column: "cell_CDD_PerformedBy" in row: "1" in section name: "CDD Score History"
    Then I select menu option: "Back Office->Search Customer Score" to call screen
    And I enter value: "[CUSTOMER_SOURCE_REF_ID]" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field " CUSTOMER_SOURCE_REF_ID" in section name: "Result"
    And I see value: "[PERFORMED_BY]" in column: "cell_DNB_CDD_PerformedBy_OnSearchCustScore" in row: "1" in section name: "CDD Score History"
    And I logout from application
    Then I am on login page

  @DNBPLATMIG-436
  Scenario: [WLM[P1] Alert assigned user name should not appear in approver list when Reassign for dual control action is performed
    When I log into application by login: "dualcontrol" and password: "Password1"
    And I go to alert details related to message "AT#T#2019#FOT_DS_USD_DNBPLATMIG436_01" and store alert ID in ALERT_IDENTIFIER
    And I run action: "Reassign for Dual Control"
    And I enter value: "Dual Home Control" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I see no rows in section name: "Matching Users"
    And I logout from application

  @DNBPLATMIG-350
  Scenario: [WLM[P1] DualControl workflow action enabled Role filter instead of Groups
    When I log into application by login: "admin" and password: "password"
    And I go to alert details related to message "AT#T#2019#FOT_DS_USD_DNBPLATMIG350_01" and store alert ID in ALERT_IDENTIFIER
    And I run action: "Reassign for Dual Control"
    And I enter value: "Dual Home Control" to text field: "USER_NAME"
    And I select value: "Prg-NR_Norway_Approver_Payment-DNB" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I see at least: "1" rows in section name: "Matching Users"
    And I logout from application

    # Necessarity to change Risk Level Transition table

  @DNBPLATMIG-1186
  Scenario: Check if properly data is displayed after action in “Generate Final Rule Popup” section
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Scenario Manager - CDD->Conditions for Generating Alerts" to call screen
#    And I select value: "Yes" from dropdown list with name: "GENERATE_ALERT_FINAL_RULE"
    And I click button with label: "Submit"
    And I click popup with hint: "Generate Alert Final Rule", in row: "1" in field "GENERATE_ALERT_FINAL_RULE" in section name: "Matching Rules"
    And I select value: "Yes" from dropdown list with name: "GENERATE_ALERT_FINAL_RULE" in popup section
    And I enter value: "Test_1" to text field: "COMMENTS" in popup section
    And I click button with label: "Save" in popup section
    And I select value: "No" from dropdown list with name: "GENERATE_ALERT_FINAL_RULE"
    And I click button with label: "Submit"
    When I enter value: "Test_1" to filter field: "Comments"
    And I see value: "No" in field: "GENERATE_ALERT_FINAL_RULE" in row: "1" in section name: "Matching Rules"
    And I see value: "Yes" in field: "SUPPRESS_ALERT" in row: "1" in section name: "Matching Rules"
    And I see value: "Test_1" in field: "COMMENTS" in row: "1" in section name: "Matching Rules"
    When I enter value: "" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_DeleteAlertRules_Comments_filterCell_0"
    And I click button with label: "Submit"
    And I click popup with hint: "Generate Alert Final Rule", in row: "1" in field "GENERATE_ALERT_FINAL_RULE" in section name: "Matching Rules"
    And I select value: "Yes" from dropdown list with name: "GENERATE_ALERT_FINAL_RULE" in popup section
    And I enter value: "Test_2" to text field: "COMMENTS" in popup section
    And I click button with label: "Save" in popup section
    And I select value: "Yes" from dropdown list with name: "GENERATE_ALERT_FINAL_RULE"
    And I click button with label: "Submit"
    When I enter value: "Test_2" to filter field: "DNB_CDD_MatchingConditions_interactiveListTable_DNB_CDD_DeleteAlertRules_Comments_filterCell_0"
    And I see value: "Yes" in field: "GENERATE_ALERT_FINAL_RULE" in row: "1" in section name: "Matching Rules"
    And I see value: "No" in field: "SUPPRESS_ALERT" in row: "1" in section name: "Matching Rules"
    And I see value: "Test_2" in field: "COMMENTS" in row: "1" in section name: "Matching Rules"
    And I logout from application
    Then I am on login page

      # Necessarity to change Risk Level Transition table

  @DNBPLATMIG-1186
  Scenario: Check if the User gets the warning message during saving new changes for “Generate Alert Final Rule” for the previous Risk Model.
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Scenario Manager - CDD->Conditions for Generating Alerts" to call screen
    And I select value: "1000 - Previously in production" from dropdown list with name: "RISK_MODEL_ID"
    And I click button with label: "Submit"
    And I select value: "No" from dropdown list with name: "GENERATE_ALERT_FINAL_RULE"
    And I click button with label: "Submit"
    And I click popup with hint: "Generate Alert Final Rule", in row: "1" in field "GENERATE_ALERT_FINAL_RULE" in section name: "Matching Rules"
    And I select value: "Yes" from dropdown list with name: "GENERATE_ALERT_FINAL_RULE" in popup section
    And I enter value: "Test_3" to text field: "COMMENTS" in popup section
    And I click button with label: "Save" in popup section
    And I see warning containing message: "WRN5594 – You cannot update Generate Alert Final Rule flag for historical Risk Model"
    And I logout from application
    Then I am on login page

    # Has to have relation with different Customer

  @DNBPLATMIG-2452
  Scenario: Link type CO is displayed as CO in UI
    When I log into application by login: "admin" and password: "password"
    Then I go to Customer with id: "223070973"
    And I click element with label: "Subjects"
    And I enter value: "CO" to filter field: "Related as"
    And I see value: "CO" in field: "LINKED_AS" in row: "1" in section: "Customers"
    Then I logout from application

    # throws StaleElementException. Works fine locally and on Jenkins as single test
  @DNBPLATMIG-4434
  Scenario Outline: [AC S12][DNBPLATMIG-4434] My active alerts screen
    When I select menu option: "My Work->My Alerts->My Active Alerts" to call screen
    And I select View with name: "Generic"
    And I maximise section: "Search My Alerts"
    And I click button with label: "Clear"
    And I select current date to
    And I select value: "<mainValue>" from dropdown list with name: "<dropdownName>"
    And I click button with label: "Search"
    Then I assert that all values in column: "Type/Sub-Type" with FieldName: "DOMAIN_NAME" have expected value: "<mainValue>" in section name: "My Alerts"
    When I click button with label: "Clear"
    And I select current date to
    And I select 2 values: "<mainValue>" and "AML - Suspicious Activity" from multi-choice dropdown list with name: "<dropdownName>"
    And I click button with label: "Search"
    Then I sort and validate sorted values for column: "Type/Sub-Type" with field "DOMAIN_NAME" in section: "My Alerts"
    When I enter value: "<mainValue>" to filter field: "Type/Sub-Type"
    Then I assert that all values in column: "Type/Sub-Type" with FieldName: "DOMAIN_NAME" have expected value: "<mainValue>" in section name: "My Alerts"
    And I logout from application

    Examples:
      | mainValue             | dropdownName |
      | WLM - Sanctions & PEP | DOMAIN_ID    |
