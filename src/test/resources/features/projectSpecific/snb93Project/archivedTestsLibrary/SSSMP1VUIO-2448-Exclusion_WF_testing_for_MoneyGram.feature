##clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-2048 -Dheadless=false
#
#
#@snb_apps_93
#@snb_apps_93_2.3.0
#@snb_apps_93_2.6.0
#@SSSMP1VUIO-2448
#@SSSMP1VUIO-2852
#@snb_apps_93_002 #moved for daytime issue solution
#
#    # THIS FEATURE COVERS TICKETS:
#    # 2444: Exclusion WF testing for PreScreening
#    # 2852: Allow exclusions on closed/released transactions
#
#Feature: SSSMP1VUIO-2448-Exclusion WF testing for MoneyGram/SSSMP1VUIO-2852 Allow exclusions on closed/released transactions
#
#  Background:
#    Given I open NetReveal Environment
#
#  Scenario Outline: Create an alert, find the alert and perform Exclude workflow action to the match
#
#    When I send messages via SOAP API from files and return with "HIT" and remember transaction IDs
#      | <XML SOAP Message> |
##
#    #Log into supervisors and continue with remembered Alert ID
#    When I log into NetReveal as "<users>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I am providing and submitting a search criteria in WLM view on All Alerts:
#      | field           | value      |
#      | Date From       | <today>    |
#      | Active/Inactive | Active     |
#      | Status          | New        |
#      | Data Source     | MoneyGram  |
#      | Type/Sub-Type   | <Domain>   |
#      | Message ID      | remembered |
#    And I select the first not locked Wlm Alert on the All Alerts Page
##
#    #Move alert into status Released
#    When I select key action type: "Assign"
#    And I search and select for "%System User%" user in "<Alert Domain Investigator Group>" group on the Search EIM User Page
#    And I add and save comment on the Reason and Comment page
#    Then I assert that Workflow completion success message is visible on Alert Details Page
#    Then I am logging out
#    When I log into NetReveal as "admin"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I am providing and submitting a search criteria in WLM view on All Alerts:
#      | field           | value               |
#      | Date From       | <today>             |
#      | Active/Inactive | Active              |
#      | Status          | Under Investigation |
#      | Data Source     | MoneyGram            |
#      | Type/Sub-Type   | <Domain>            |
#      | Message ID      | remembered          |
#    And I select the first not locked Wlm Alert on the All Alerts Page
#    When I select key action type: "Request Release"
#    And I select value: "Others" from dropdown list with name: "REASON_CODE"
#    And I add and save comment on the Reason and Comment page staying on the current Alert
#    And I select value: "<Alert Domain Supervisor Group>" from dropdown list with name: "GROUP_ID"
#    And I click button with label: "Search"
#    And I search and select for "%System%" user in "<Alert Domain Supervisor Group>" group on the Search EIM User Page
#    And I assert that Alert status is "Release Requested"
#    And I select key action type: "Release"
#    And I enter value: "Test" to text field with Id: "WLM_SelectReasonAndComment_GetNext__EIM_Comment"
#    And I click radio button with label: "Stay on this alert"
#    And I click button with label: "Save"
#    And I click button with label: "Confirm"
#    And I assert that Alert status is "Released"
##
#    #Perform Exclusion action
#    And I filter results by "Check Name" column with "<Check Name>" value
#    And I select first matching Alert checkbox on Alert Details Page
#    And I click button with label: "Exclude"
#    And I click button with label: "Next"
#    And I enter value: "<Excluded Full Name>" to text field: "<Excluded Name Field>"
#    And I enter value: "<Excluded Sender ID>" to text field: "SENDER_ID"
#    And I set today date for field with name: "WC_UPDATED"
#    And I set today date for field with name: "DATE_ADDED_TO_WATCHLIST"
#    And I click button with label: "Save"
#    And I wait for end of the processing
#    And I click element by id: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
#    And I assert that I can see any element with the following field names and values
#      | Excluded By | <Name> |
##
#    #Audit log verification
#    And I navigate to "Audit Log" tab on TF Alert Details Page
#    Then I assert that following action: "Exclude" is present on Alert Audit Log page
#    Then I assert that following from status: "Released" is present on Alert Audit Log page
#    Then I assert that following to status: "Released" is present on Alert Audit Log page
#    Then I assert that following reason: "Match added to Exclusion List" is present on Alert Audit Log page
#    Then I am logging out
#    Then I confirm the indexing of "<Exclusion List>" is finished
#    #Exclusion List verification
#    When I log into NetReveal as "admin"
#    And I am on Main Menu
#    And I open menu item: "Watchlist Manager->Lists->Standard Lists"
#    And I click on link with text: "<Exclusion List>"
#
#
#    #Ensure that the Exclusion List has been “re-indexed”
#    And I click element by id: "sys_wlm_section_SearchIndexestab"
#    And I see value: "TODAYS_DATE.*" in column: "Last Build Time" in row: "1" in section name: "Search Indexes"
#    And I see value: "TODAYS_DATE.*" in column: "Last Build Time" in row: "2" in section name: "Search Indexes"
#    And I see value: "TODAYS_DATE.*" in column: "Last Build Time" in row: "3" in section name: "Search Indexes"
#    And I see value: "TODAYS_DATE.*" in column: "Last Build Time" in row: "4" in section name: "Search Indexes"
#    And I see value: "TODAYS_DATE.*" in column: "Last Build Time" in row: "5" in section name: "Search Indexes"
#
#    #Ensure the data entered in the previous steps (both pre-populated & populated by NAT) appears in the expected columns of the Exclusion List
#    And I select value: "SENDER_ID" from dropdown list with name: "COLUMN_NAME"
#    And I enter value: "<Excluded Sender ID>" to text field with Id: "sys_wlm_section_QueryListData__sys_wlm_field_ListColumnValue"
#    And I click button with label: "OK"
#    And I click element by id: "sys_wlm_section_ListData_StdListtab"
#    And I see value: "<Excluded Full Name>" in column: "<Excluded Name Field>" in row: "1" in section name: "List Data"
#    And I see value: "<Excluded WatchList Entry ID>" in column: "WATCHLIST_ENTRY_ID" in row: "1" in section name: "List Data"
#    And I see value: "<Excluded Sender ID>" in column: "SENDER_ID" in row: "1" in section name: "List Data"
#    And I see value: "TODAYS_DATE.*" in column: "WC_UPDATED (dd/MM/yyyy)" in row: "1" in section name: "List Data"
#    And I see value: "TODAYS_DATE.*" in column: "DATE_ADDED_TO_WATCHLIST (dd/MM/yyyy)" in row: "1" in section name: "List Data"
#    And I see value: "W.*" in column: "ALERT_IDENTIFIER" in row: "1" in section name: "List Data"
#    Then I am logging out
#
#
#    Examples:
#      | XML SOAP Message                             | Domain             | users                  | Name         | Alert Domain Investigator Group       | Alert Domain Supervisor Group       | Check Name                             | Exclusion List                          | Excluded WatchList Entry ID | Excluded Sender ID    | Excluded Name Field | Excluded Full Name                                                                                   |
#      | MONEYGRAM_AML_EXCLUSION_TESTDATA_SOAP.xml    | AML                | aml_supervisor         | System User  | AML Investigator Group                | AML Supervisor Group                | RecipientFullName_AMLMonitoringList_na | AML Monitoring Exclusion List-MoneyGram | AMLMGEXIDIIIIIIIIIII        | AMLMGEXIDIIIIIIIIIII1 | NAME                | AMLMGEXCustAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA |
#      | MONEYGRAM_PAYOPS_EXCLUSION_TESTDATA_SOAP.xml | Payment Operations | payment_ops_supervisor | System User  | Payment Operations Investigator Group | Payment Operations Supervisor Group | RecipientFullName_SNBInternalList_name | SNB Internal Exclusion List             | SNBIID44444444444444        | SNBEXIDCRRRRRRRRRRRR2 | SP_NAME             | SNBEXCustEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE |
#      | MONEYGRAM_SSU_EXCLUSION_TESTDATA_SOAP.xml    | SSU                | ssu_supervisor         | System User  | SSU Investigator Group                | SSU Supervisor Group                | RecipientFullName_SSUBlockList_name    | SSU Block Exclusion List                | SSUBID77777777777777        | SSUBEXID7777777777773 | SP_NAME             | SSUBEXCustUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUU |
#      | MONEYGRAM_WC_EXCLUSION_TESTDATA_SOAP.xml     | Payment Operations | payment_ops_supervisor | System User  | Payment Operations Investigator Group | Payment Operations Supervisor Group | RecipientFullName_worldcheck_name      | Worldcheck MoneyGram Exclusion List     | 54235                       | WCMGEXIDIIIIIIIIIIII4 | SP_NAME             | WCEXQPMGEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE |