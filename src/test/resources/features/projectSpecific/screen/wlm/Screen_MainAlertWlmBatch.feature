#mvn clean test -Denv="http://iedc1nkmdevv0624:9081/netreveal/login.do" -DbuildNo="-1"  -Dtags="@ReadOnlyPermissionCDD_ODD" -DappVersion="7.7" -Dworkspace="" -DgridURL=http://iedc1nkmdevv0694:4445/wd/hub -Dbrowser=Chrome -DprojectName="framework"
@all
@screen
@wlm_batch
@P2
@WLMBatch_MainAlertScreen
Feature: [WLM_BATCH][P2] Screen WLM - Main Alert Screen

  Background:
    Given I open environment

  @DNBPLATMIG-3046
    @DNBPLATMIG-1256
    @DNBPLATMIG-3102
  Scenario Outline: [AC S1][AC S3][DNBPLATMIG-3046][DNBPLATMIG-1256][DNBPLATMIG-3102] WLM Open Alert Assign To Me button is not working properly - status remain NEW - Status: New -> Under Investigation
    When I log into application by login: "admin" and password: "password"
    And I click on tab with label: "WLM Alerts CDD/ODD"
    And I enter value: "New" to filter field: "Status"
    And I enter value: "<custName>" to filter field: "Customer Name"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "WLM Alerts CDD/ODD"
    And I store value in field: "SUBJECT_SRC_REF_ID" in section name: "Subject Details"
    And I click element with label: "Alert Management"
    And I store value in field: "ALERT_IDENTIFIER"
    And I go to Home Page
    And I click on tab with label: "WLM Alerts CDD/ODD"
    And I enter value: "[ALERT_IDENTIFIER]" to filter field: "Alert Identifier"
    Then I see column with name: "Customer ID"
    When I wait for end of the processing
    Then I see value: "[SUBJECT_SRC_REF_ID]" in field: "CUSTOMER_SOURCE_REF_ID" in row: "1" in section name: "WLM Alerts CDD/ODD"
    When I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Alerts CDD/ODD"
    And I click on select check box in row: "1" in section name: "Open WLM Alerts"
    And I click icon button with hint: "Assign To Me" in section with name: "Open WLM Alerts"
#    And I see success containing message: "Workflow action completed."
    Then I see value: "admin lastname" in field: " ASSIGNED_TO" in row: "1" in section: "Open WLM Alerts"
    And I see value: "Under Investigation" in field: " STATUS_RESOURCE_KEY" in row: "1" in section: "Open WLM Alerts"
    And I logout from application

    Examples:
      | custName     |
      | MARK RUFFALO |

  @DNBPLATMIG-3046
    @DNBPLATMIG-1256
    @DNBPLATMIG-3102
  Scenario Outline: [AC S1][AC S3][DNBPLATMIG-3046][DNBPLATMIG-1256][DNBPLATMIG-3102] WLM Open Alert Assign To Me button is not working properly - status remain NEW - Assigning to <assignedToUser>
    When I log into application by login: "wlm_batch" and password: "Password1"
    And I go to Customer with name: "<custName>"
    And I click element with label: "Alerts"
    And I enter value: "Under Investigation" to filter field: "Status"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "All Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "All Alerts"
#    And I click on tab with label: "WLM Alerts CDD/ODD"
#    And I enter value: "New" to filter field: "Status"
#    And I enter value: "SADDAM ABOU ALI" to filter field: "Customer Name"
#    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "WLM Alerts CDD/ODD"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Alerts CDD/ODD"
    And I click on select check box in row: "1" in section name: "Open WLM Alerts"
    And I click icon button with hint: "Assign To Me" in section with name: "Open WLM Alerts"
    Then I see success containing message: "Workflow action completed."
    And I see value: "WLM Batch" in field: " ASSIGNED_TO" in row: "1" in section: "Open WLM Alerts"
    And I see value: "Under Investigation" in field: " STATUS_RESOURCE_KEY" in row: "1" in section: "Open WLM Alerts"
    When I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Open WLM Alerts"
    And I click WLM Key Action button with label: "Assign"
    And I enter value: "<assignedToUser>" to text field: "USER_NAME"
    And I select value: "<distinguishGroup>" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I click WLM Key Action button with label: "Request For Information"
    And I click button with label: "Save"
    Then I see alert status: "Awaiting Information"
    When I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Open WLM Alerts"
    And I run test for following jira stories: "DNBPLATMIG-2779"
    And I click on select check box in row: "1" in section name: "Open WLM Alerts"
    And I click icon button with hint: "Assign To Me" in section with name: "Open WLM Alerts"
    Then I see warning containing message: "WRN5608 - You can only mass assign WLM alerts in a status of 'New' or 'Under Investigation'."
    When I clear step specific jiras
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Open WLM Alerts"
    And I click WLM Key Action button with label: "Information Received"
    And I enter value: "Information Received Comment" to text field: "COMMENT"
    And I click button with label: "Save"
    And I logout from application

    Examples:
      | custName     | assignedToUser   | distinguishGroup                 |
      | MARK RUFFALO | Aml Investigator | Prg-NR_Norway_LC_Altinn_Case-DNB |

  @DNBPLATMIG-3046
    @DNBPLATMIG-1256
    @DNBPLATMIG-3102
  Scenario Outline: [AC S1][AC S3][DNBPLATMIG-3046][DNBPLATMIG-1256][DNBPLATMIG-3102] WLM Open Alert Assign To Me button is not working properly - status remain NEW - Assigning to <assignedToUser>
    And I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    And I go to Customer with name: "<custName>"
    And I click element with label: "Alerts"
    And I enter value: "WLM - Sanctions & PEP" to filter field: "Type/Sub-Type"
    And I enter value: "Under Investigation" to filter field: "Status"
    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "All Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "All Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Open WLM Alerts"
    And I click WLM Key Action button with label: "Link To New Case"
    And I enter value: "Test" to text field: "CASE_NARRATIVE"
    And I select value: "Hanne Ness ÅseVibstad Dødsbo, AB Number: BA86763" from multi-choice dropdown list with name: "DNB_REPORTING_EMPLOYEE"
    And I click button with label: "Save"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Current Alerts"
    Then I see alert status: "Linked"
    When I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Open WLM Alerts"
    And I click on select check box in row: "1" in section name: "Open WLM Alerts"
    And I click icon button with hint: "Assign To Me" in section with name: "Open WLM Alerts"
    Then I see warning containing message: "WRN5608 - You can only mass assign WLM alerts in a status of 'New' or 'Under Investigation'."
    And I logout from application

    Examples:
      | custName     |
      | MARK RUFFALO |

  @DNBPLATMIG-1202
  @DNBPLATMIG-1207
  Scenario: [DNBPLATMIG-1202][DNBPLATMIG-1207] Check counters in WLM Batch Alert main screen.
    When I log into application by login: "wlm_batch_workflow" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    When I enter value: "PATRICK CHINAMASA" to filter field: "Main Customer"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
#    Then I click on tab with label: "WLM Batch Alerts"
#    And I enter value: "PATRICK CHINAMASA" to filter field: "Customer Name"
#    And I enter value: "New" to filter field: "Status"
#    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "WLM Batch Alerts"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
    And I store numeric value from tab with part of the label: "PATRICK CHINAMASA - Alerts"
    When I run test for following jira stories: "DNBPLATMIG-1209,DNBPLATMIG-1238"
    And I store numeric value from tab with part of the label: "for Alert"
    And I logout from application

#  @DNBPLATMIG-1205
#  Scenario: Count on BO relations tab
#    Then I am on login page
#    When I log into application by login: "wlm_batch_workflow" and password: "Password1"
#    Then I click on tab with label: "WLM Batch Alerts"
#    Then I enter text: "PATRICK CHINAMASA" in column named: "Customer Name" in section name: "WLM Batch Alerts"
#    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "WLM Batch Alerts"
#    When I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
#    And I run test for following jira stories: "DNBPLATMIG-1238"
#    And I see section with name: "Matches (2) for Alert [ALERT_IDENTIFIER]"
#    And I clear step specific jiras
#    And I logout from application
#    Then I am on login page

#  @DNBPLATMIG-1256
#  Scenario: Check mass assign and reassign action on WLM Alert
#    Then I am on login page
#    When I log into application by login: "wlm_batch_workflow" and password: "Password1"
#    And I select menu option: "Group Work->All Alerts" to call screen
#    And I select View with name: "Generic"
#    And I click button with label: "Clear"
#    And I select current date to
#    And I open section with text: "Supplementary Attributes" if it is not opened
#    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
#    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
#    And I select value: "New" from dropdown list: "STATUS_RESOURCE_KEY"
#    And I click button with label: "Search"
#    When I enter value: "IGNATIUS CHOMBO" to filter field: "Main Customer"
#    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "Matching Alerts"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
##    Then I click on tab with label: "WLM Batch Alerts"
##    And I enter value: "PATRICK CHINAMASA" to filter field: "Customer Name"
##    And I enter value: "New" to filter field: "Status"
##    And I store value in field: "ALERT_IDENTIFIER" in row: "1" in section name: "WLM Batch Alerts"
##    When I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "WLM Batch Alerts"
#    Then I see value: "Assign To Me" in field: "ASSIGNED_TO" in row: "1" in section name: "Open WLM Alerts"
#    And I click on select check box in row: "1" in section name: "Open WLM Alerts"
#    And I click icon button with hint: "Assign To Me"
#    And I see value: "[LOGGED_USER_FULLNAME]" in field: " ASSIGNED_TO" in row: "1" in section name: "Open WLM Alerts"
#    And I click on select check box in row: "1" in section name: "Open WLM Alerts"
#    When I click icon button with hint: "Assign To Me"
#    Then I see warning containing message: "You have chosen an alert already assigned to the current user."
#    When I click on select check box in row: "1" in section name: "Open WLM Alerts"
#    And I click icon button with hint: "Assign"
#    And I enter value: "admin lastname" to text field: "USER_NAME"
#    And I click button with label: "Search"
#    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
#    And I click button with label: "Save"
#    Then I see value: "admin lastname" in field: " ASSIGNED_TO" in row: "1" in section name: "Open WLM Alerts"
#    And I see value: "Under Investigation" in field: " STATUS_RESOURCE_KEY" in row: "1" in section name: "Open WLM Alerts"
#    And I logout from application


#  @DNBPLATMIG-1287
#  Scenario: Check UID count inside the CDD/ODD Alert
#    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
#    And I enter value: "PATRICK CHINAMASA" to filter field: "Customer Name"
#    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "CDD Alerts"
#    And I click on tab with label: "UID"
#    And I see value: "1" in text field: "cell_DNB_CDD_AlertDetailsUID_UID"
#    Then I logout from application
#    Then I am on login page

  @DNBPLATMIG-2056
    @DNBPLATMIG-1757
  Scenario Outline: [DNBPLATMIG-2056][DNBPLATMIG-1757] Exclude button should be visible in WLM Batch alert detail page for Investigator user
    When I log into application by login: "<user>" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list: "DOMAIN_ID"
    And I select value: "Active" from dropdown list: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I enter value: "Self" to filter field: "Description"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click element with label: "Alert Management"
    And I store value in field: "ALERT_IDENTIFIER"
    And I see alert status: "New"
    And I click WLM Key Action button with label: "Assign To Me"
    And I click on tab with part of label: "SELF PEP Matches"
    And I see value: "No" in field: "cell_DNB_WLM_Excluded_RealTime_1" in row: "1" in section name: "SELF PEP Matches"
    And I select value: "Confirmed Self Declared PEP list" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I select value: "National PEP" from dropdown list with name: "CATEGORY"
    And I click button with label: "Exclude"
    And I see success containing message: "Workflow action completed"
    And I logout from application
    When I log into application by login: "<user2>" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list: "DOMAIN_ID"
    And I select value: "Active" from dropdown list: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I enter value: "Self" to filter field: "Description"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click element with label: "Alert Management"
    And I store value in field: "ALERT_IDENTIFIER"
    And I see alert status: "New"
    And I click WLM Key Action button with label: "Assign To Me"
    And I click on tab with part of label: "SELF PEP Matches"
    And I see value: "No" in field: "cell_DNB_WLM_Excluded_RealTime_1" in row: "1" in section name: "SELF PEP Matches"
    And I select value: "Confirmed Self Declared PEP list" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I select value: "National PEP" from dropdown list with name: "CATEGORY"
    And I click button with label: "Exclude"
    And I see success containing message: "Workflow action completed"
    And I logout from application

    Examples:
      | user                         | user2                          |
      | dnb_norwegian_aml_controller | dnb_norwegian_aml_investigator |


  @DNBPLATMIG-2653
  @DNBPLATMIG-2254
  @DNBPLATMIG-1341
  @DNBPLATMIG-2246
  @DNBPLATMIG-2722
  @DNBPLATMIG-3067
  @DNBPLATMIG-3087
  Scenario: [AC S2][DNBPLATMIG-2653][DNBPLATMIG-2254][DNBPLATMIG-1341][DNBPLATMIG-2246][DNBPLATMIG-2722][DNBPLATMIG-3067][DNBPLATMIG-3087]
  Relationship in PEP relationship evaluation tab on WLM alert details page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Linked To" if it is not opened
    And I enter value: "Hanna GRONKIEWICZ WALTZ" to text field: "SUBJECT_NAME"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "WLM - Sanctions & PEP" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I click button with label: "Search"
    And I wait for end of the processing
    And I run test for following jira stories: "DNBPLATMIG-1288"
    Then I see column: "UID" in section: "Matching WLM Alerts"
    When I clear step specific jiras
    And I wait for end of the processing
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
    And I store value in field: "SUBJECT_NAME"
    And I store value in field: "SUBJECT_SRC_REF_ID"
    And I run test for following jira stories: "DNBPLATMIG-2445"
    And I click on link in row: "1" in field "cell_DNB_WLM_UID_1_1" in section name: "PEP Matches"
    Then I see value: "GENDER" in text field: "cell_WLM_EntityFields_v47"
    When I clear step specific jiras
    And I click element with label: "PEP Risk Relationship Evaluation"
    Then I see value: "OWNER" in field: "cell_DNB_WLM_PEPRiskRelEv_RoleDesc_1" in row: "1" in section: "PEP Risk Relationship Evaluation"
    When I click WLM Key Action button with label: "Assign To Me"
    And I click on tab with part of label: "PEP Matches"
    And I click button with label: "Clear Exclusion"
    And I select value: "Confirmed PEP list" from dropdown list with name: "EXCLUSION_LIST_ID"
    And I enter value: "Exclude 2" to text field: "COMMENT"
    And I click button with label: "Exclude"
    And I click element with label: "PEP Risk Relationship Evaluation"
    Then I see value: "OWNER" in field: "cell_DNB_WLM_PEPRiskRelEv_RoleDesc_1" in row: "1" in section: "PEP Risk Relationship Evaluation"
    When I go to Home Page
    And I click on tab with label: "New Relationships To Evaluate"
    But I do not see warning containing message: "CBP-10200"
    When I enter value: "[SUBJECT_NAME]" to filter field: "Related Party Name"
    And I enter value: "[SUBJECT_SRC_REF_ID]" to filter field: "Related Party Id"
    Then I see value: "[SUBJECT_NAME]" in field: " CP_CUSTOMER_NAME" in row: "1" in section name: "New Relationships To Evaluate"
    When I click on link in row: "1" in field "P_CUSTOMER_SOURCE_REF_ID" in section name: "New Relationships To Evaluate"
    Then I see value: "[SUBJECT_NAME]" in field: "pairRight fieldspan_DNB_RelEval_CP_CustomerName"
    And I see value: "[SUBJECT_SRC_REF_ID]" in field: "pairRight fieldspan_DNB_RelEval_CP_CustomerRefID"
    When I select value: "LOW RISK" from dropdown list with name: "ROLE_PEP_TYPE"
    And I enter value: "Test Exclude" to text field: "COMMENT_TEXT"
    And I click button with label: "Update"
    And I store value in field: "CP_CUSTOMER_SOURCE_REF_ID"
    And I run test for following jira stories: "DNBPLATMIG-2688"
    And I click on link in row: "1" in field "cell_DNB_RelEvaluation_CustomerName" in section name: "Active Relationships Evaluation"
    And I click on tab with label: "PEP Risk Evaluation"
    Then I see value: "[CP_CUSTOMER_SOURCE_REF_ID]" in field: "pairRight fieldspan_DNB_Customer_RelEval_CP_CustomerRefID"
    When I select value: "HIGH RISK" from dropdown list with name: "ROLE_PEP_TYPE"
    And I enter value: "Test Exclude" to text field: "COMMENT_TEXT"
    And I click button with label: "Update"
    And I select menu option: "Back Office->Risk Evaluated Relationships" to call screen
    And I enter value: "[SUBJECT_SRC_REF_ID]" to text field: "CUSTOMER_SOURCE_REF_ID"
    And I click button with label: "Submit"
    Then I see value: "HIGH_RISK" in field: " RISK_CLASS" in row: "1" in section: "Results"
    When I click on link in row: "1" in field " CP_CUSTOMER_SOURCE_REF_ID" in section name: "Results"
    And I click on link in row: "1" in field "cell_DNB_ActiveWLM_PEP_Alerts_AlertID_1" in section name: "Active WLM PEP Alerts"
    And I click element with label: "PEP Risk Relationship Evaluation"
    Then I assert that value: "HIGH RISK" is selected in dropdown list with name: "ROLE_PEP_TYPE"
    When I click on link in row: "1" in field "cell_DNB_WLM_PEPRiskRelEv_CustomerName_1" in section name: "PEP Risk Relationship Evaluation"
    And I click element with label: "PEP Risk Evaluation"
    And I select value: "LOW RISK" in row: "1" from dropdown list with name: "ROLE_PEP_TYPE"
    And I click button with label: "Update"
    And I click on link in row: "1" in field "cell_DNB_EIM_ActiveWLM_PEP_Alerts_AlertID_1" in section name: "Active WLM PEP Alerts"
    And I click element with label: "PEP Risk Relationship Evaluation"
    Then I assert that value: "LOW RISK" is selected in dropdown list with name: "ROLE_PEP_TYPE"
    When I run test for following jira stories: "DNBPLATMIG-3087"
    And I click on tab with part of label: "PEP Matches"
    And I click on link in row: "1" in field "cell_DNB_WLM_CustomerName_RealTime_1_1" in section name: "PEP Matches"
    And I store value in field: "CUSTOMER_SOURCE_REF_ID"
    And I click element with label: "Active Related Parties"
    And I wait for end of the processing
    Then I see value: "[CUSTOMER_SOURCE_REF_ID]" in field: "CUSTOMER2_SRC_ID" in row: "1" in section id: "DNB_Customer_ActiveRelations_interactiveListTable"
    When I clear step specific jiras
    Then I logout from application