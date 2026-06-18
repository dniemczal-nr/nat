#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-2444 -Dheadless=false


#@snb_apps_93
#@snb_apps_93_002 #moved for daytime issue solution

Feature: Exclusion WF testing for QuickPay, MoneyGram, PreScreening and SWIFT-MT

  Background:
    Given I open NetReveal Environment

  @SSSMP1VUIO-2444
  @SSSMP1VUIO-2448
  @snb_apps_93_2.3.0
  Scenario Outline: Create an alert, find the alert and perform Exclude workflow action to the match (QuickPay & MoneyGram)

    When I send messages via SOAP API from files and return with "HIT" and remember transaction IDs
      | <XML SOAP Message> |
#
    #Log into supervisors and continue with remembered Alert ID
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value          |
      | Date From       | <today>        |
      | Active/Inactive | Active         |
      | Status          | New            |
      | Data Source     | <Data Source>  |
      | Type/Sub-Type   | <Domain>       |
      | Message ID      | remembered     |
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I filter results by "Check Name" column with "<Check Name>" value
    And I select first matching Alert checkbox on Alert Details Page
#
    #Perform Exclusion action
    And I click button with label: "Exclude"
    And I click button with label: "Next"
    And I enter value: "<Excluded Full Name>" to text field: "<Excluded Name Field>"
    And I enter value: "<Excluded Sender ID>" to text field: "SENDER_ID"
    And I set today date for field with name: "WC_UPDATED"
    And I set today date for field with name: "DATE_ADDED_TO_WATCHLIST"
    And I click button with label: "Save"
    And I wait for end of the processing
    And I click element by id: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
    And I assert that I can see any element with the following field names and values
      | Excluded By | <Name> |
#
    #Audit log verification
    And I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following action: "Exclude" is present on Alert Audit Log page
    Then I assert that following from status: "New" is present on Alert Audit Log page
    Then I assert that following to status: "New" is present on Alert Audit Log page
    Then I assert that following reason: "Match added to Exclusion List" is present on Alert Audit Log page
    Then I am logging out
    Then I confirm the indexing of "<Exclusion List>" is finished
    #Exclusion List verification
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Standard Lists"
    And I click on link with text: "<Exclusion List>"


    #Ensure that the Exclusion List has been “re-indexed”
    And I click element by id: "sys_wlm_section_SearchIndexestab"
    And I see value: "TODAYS_DATE.*" in column: "Last Build Time" in row: "1" in section name: "Search Indexes"
    And I see value: "TODAYS_DATE.*" in column: "Last Build Time" in row: "2" in section name: "Search Indexes"
    And I see value: "TODAYS_DATE.*" in column: "Last Build Time" in row: "3" in section name: "Search Indexes"
    And I see value: "TODAYS_DATE.*" in column: "Last Build Time" in row: "4" in section name: "Search Indexes"
    And I see value: "TODAYS_DATE.*" in column: "Last Build Time" in row: "5" in section name: "Search Indexes"

    #Ensure the data entered in the previous steps (both pre-populated & populated by NAT) appears in the expected columns of the Exclusion List
    And I select value: "SENDER_ID" from dropdown list with name: "COLUMN_NAME"
    And I enter value: "<Excluded Sender ID>" to text field with Id: "sys_wlm_section_QueryListData__sys_wlm_field_ListColumnValue"
    And I click button with label: "OK"
    And I click element by id: "sys_wlm_section_ListData_StdListtab"
    And I see value: "<Excluded Full Name>" in column: "<Excluded Name Field>" in row: "1" in section name: "List Data"
    And I see value: "<Excluded WatchList Entry ID>" in column: "WATCHLIST_ENTRY_ID" in row: "1" in section name: "List Data"
    And I see value: "<Excluded Sender ID>" in column: "SENDER_ID" in row: "1" in section name: "List Data"
    And I see value: "TODAYS_DATE.*" in column: "WC_UPDATED (dd/MM/yyyy)" in row: "1" in section name: "List Data"
    And I see value: "TODAYS_DATE.*" in column: "DATE_ADDED_TO_WATCHLIST (dd/MM/yyyy)" in row: "1" in section name: "List Data"
    And I see value: "W.*" in column: "ALERT_IDENTIFIER" in row: "1" in section name: "List Data"
    Then I am logging out


    Examples:
      | Data Source        | XML SOAP Message                             | Domain             | users                  | Name                                        | Check Name                             | Exclusion List                          | Excluded WatchList Entry ID | Excluded Sender ID    | Excluded Name Field | Excluded Full Name                                                                                   |
      | QuickPay           | QUICKPAY_AML_EXCLUSION_TESTDATA_SOAP.xml     | AML                | aml_supervisor         | SNB AML Supervisor Test                     | RecipientFullName_AMLMonitoringList_na | AML Monitoring Exclusion List-QuickPay  | AMLQPEXIDIIIIIIIIIII        | AMLQPEXIDIIIIIIIIIII1 | NAME                | AMLQPEXCustAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA |
      | MoneyGram          | MONEYGRAM_AML_EXCLUSION_TESTDATA_SOAP.xml    | AML                | aml_supervisor         | SNB AML Supervisor Test                     | RecipientFullName_AMLMonitoringList_na | AML Monitoring Exclusion List-MoneyGram | AMLMGEXIDIIIIIIIIIII        | AMLMGEXIDIIIIIIIIIII1 | NAME                | AMLMGEXCustAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA |
      | MoneyGram          | MONEYGRAM_PAYOPS_EXCLUSION_TESTDATA_SOAP.xml | Payment Operations | payment_ops_supervisor | SNB Payment Operations Supervisor Test User | RecipientFullName_SNBInternalList_name | SNB Internal Exclusion List             | SNBIID44444444444444        | SNBEXIDCRRRRRRRRRRRR2 | SP_NAME             | SNBEXCustEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE |
      | MoneyGram          | MONEYGRAM_SSU_EXCLUSION_TESTDATA_SOAP.xml    | SSU                | ssu_supervisor         | SNB SSU Supervisor Test User                | RecipientFullName_SSUBlockList_name    | SSU Block Exclusion List                | SSUBID77777777777777        | SSUBEXID7777777777773 | SP_NAME             | SSUBEXCustUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUU |
      | MoneyGram          | MONEYGRAM_WC_EXCLUSION_TESTDATA_SOAP.xml     | Payment Operations | payment_ops_supervisor | SNB Payment Operations Supervisor Test User | RecipientFullName_worldcheck_name      | Worldcheck MoneyGram Exclusion List     | 54235                       | WCMGEXIDIIIIIIIIIIII4 | SP_NAME             | WCEXQPMGEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE |


  @SSSMP1VUIO-2446
  @snb_apps_93_2.5.0
  @rt2
  @SSSMP1VUIO-2903
  Scenario Outline: Create an alert, find the alert and perform Exclude workflow action to the match (PreScreening)

    When I send unique messages via SOAP API from files to RT2 and return with "HIT" and remember transaction IDs
      | <XML SOAP Message> |
#
    #Log into supervisors and continue with remembered Alert ID
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value        |
      | Date From       | <today>      |
      | Active/Inactive | Active       |
      | Status          | New          |
      | Data Source     | PreScreening |
      | Type/Sub-Type   | <Domain>     |
      | Message ID      | remembered   |
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I filter results by "Check Name" column with "<Check Name>" value
    And I select first matching Alert checkbox on Alert Details Page
#
    #Perform Exclusion action
    And I click button with label: "Exclude"
    And I click button with label: "Next"
    And I enter value: "<Excluded ID Number>" to text field: "<Excluded ID Number Field>"
    And I set today date for field with name: "WC_UPDATED"
    And I set today date for field with name: "DATE_ADDED_TO_WATCHLIST"
    And I click button with label: "Save"
    And I wait for end of the processing
    And I click element by id: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
    And I assert that I can see any element with the following field names and values
      | Excluded By | <Name> |
#
    #Audit log verification
    And I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following action: "Exclude" is present on Alert Audit Log page
    Then I assert that following from status: "New" is present on Alert Audit Log page
    Then I assert that following to status: "New" is present on Alert Audit Log page
    Then I assert that following reason: "Match added to Exclusion List" is present on Alert Audit Log page
    Then I am logging out
    Then I confirm the indexing of "<Exclusion List>" is finished

    #Exclusion List verification
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Standard Lists"
    And I click on link with text: "<Exclusion List>"

    #Ensure that the Exclusion List has been “re-indexed”
    And I click element by id: "sys_wlm_section_SearchIndexestab"
    And I see value: "TODAYS_DATE.*" in column: "Last Build Time" in row: "1" in section name: "Search Indexes"
    And I see value: "TODAYS_DATE.*" in column: "Last Build Time" in row: "2" in section name: "Search Indexes"
    And I see value: "TODAYS_DATE.*" in column: "Last Build Time" in row: "3" in section name: "Search Indexes"
    And I see value: "TODAYS_DATE.*" in column: "Last Build Time" in row: "4" in section name: "Search Indexes"

    #Ensure the data entered in the previous steps (both pre-populated & populated by NAT) appears in the expected columns of the Exclusion List
    And I select value: "ID_NUMBER" from dropdown list with name: "COLUMN_NAME"
    And I enter value: "<Excluded ID Number>" to text field with Id: "sys_wlm_section_QueryListData__sys_wlm_field_ListColumnValue"
    And I click button with label: "OK"
    And I click element by id: "sys_wlm_section_ListData_StdListtab"
    And I see value: "<Excluded ID Number>" in column: "<Excluded ID Number Field>" in row: "1" in section name: "List Data"
    And I see value: "<Excluded WatchList Entry ID>" in column: "WATCHLIST_ENTRY_ID" in row: "1" in section name: "List Data"
    And I see value: "TODAYS_DATE.*" in column: "WC_UPDATED (dd/MM/yyyy)" in row: "1" in section name: "List Data"
    And I see value: "TODAYS_DATE.*" in column: "DATE_ADDED_TO_WATCHLIST (dd/MM/yyyy)" in row: "1" in section name: "List Data"
    And I see value: "W.*" in column: "ALERT_IDENTIFIER" in row: "1" in section name: "List Data"
    Then I am logging out


    Examples:
      | XML SOAP Message                                      | Domain       | users                   | Name                    | Check Name                                   | Exclusion List                         | Excluded WatchList Entry ID | Excluded ID Number Field | Excluded ID Number       |
      | PRESCREENING_AML_EXCLUSION_TESTDATA_SOAP.xml          | AML          | aml_supervisor          | SNB AML Supervisor Test | receiver_AMLRestrictedClientsList_na_020019  | Worldcheck PreScreening Exclusion List | AMLEXRESTRICTIDCRTTT        | ID_NUMBER                | AMLEXIDNUMBERNATBBBB1    |
      | PRESCREENING_PRESCREENING_EXCLUSION_TESTDATA_SOAP.xml | PreScreening | prescreening_supervisor | Prescreening Supervisor | receiver_OFAC_na_021018                      | Worldcheck PreScreening Exclusion List | 54235                       | ID_NUMBER                | WCEXOFACIDNUMBERNATQ1    |
      #| PRESCREENING_EU_EXCLUSION_TESTDATA_SOAP.xml           | PreScreening | prescreening_supervisor | Prescreening Supervisor | requester_EU_na_062302           			| Worldcheck PreScreening Exclusion List | 1573                        | ID_NUMBER                | WCEXOFEUIDNUMBERNATQ1    |
      #| PRESCREENING_SAMOI_EXCLUSION_TESTDATA_SOAP.xml        | PreScreening | prescreening_supervisor | Prescreening Supervisor | requester_SAMOI_na_034057             		| Worldcheck PreScreening Exclusion List | 	755502                     | ID_NUMBER                | WCEXOFSAMOIIDNUMBERNATQ1 |
      #| PRESCREENING_UK_EXCLUSION_TESTDATA_SOAP.xml           | PreScreening | prescreening_supervisor | Prescreening Supervisor | requester_UK_na_062302             			| Worldcheck PreScreening Exclusion List | 1313                        | ID_NUMBER                | WCEXOFUKIDNUMBERNATQ1    |
      #| PRESCREENING_UN_EXCLUSION_TESTDATA_SOAP.xml           | PreScreening | prescreening_supervisor | Prescreening Supervisor | requester_UNLists_na_001010           	  	| Worldcheck PreScreening Exclusion List | 1495                        | ID_NUMBER                | WCEXOFUNIDNUMBERNATQ1    |


  @SSSMP1VUIO-2043
  @snb_apps_93_1.2.0
  Scenario: Prepare test SWIFT_MT message that creates a HIT against a new row SNB Internal list which we will then exclude.
    When I send messages via SOAP API from files and return with "HIT" and remember transaction IDs
      | SSSMP1VUIO-2043_SOAP.xml |

  @SSSMP1VUIO-2043
  @snb_apps_93_1.2.0
  Scenario Outline: Find the Alert created in the previous step, and perform Exclude workflow action to the match (SWIFT-MT)

    #Log into supervisors and continue with remembered Alert ID
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                    | value                   |
      | Date From                | <today>                 |
      | Active/Inactive          | Active                  |
      | Status                   | New                     |
      | Data Source              | SWIFT                   |
      | Type/Sub-Type            | Payment Operations      |
      | Message ID               | remembered              |
      | Unique Message Reference | SSSMP1VUIO-2043_#1#2#3# |
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I filter results by "Check Name" column with "<check>" value
    And I select first matching Alert checkbox on Alert Details Page

    #Perform Exclusion action
    And I click button with label: "Exclude"
    And I click button with label: "Next"
    And I enter random value to text field with Id: "WLM_ExclusionList_EnterDataMultiple__1660__0" and store it
    And I enter value: "2043_WL_ENTRY_NAME" to text field with Id: "WLM_ExclusionList_EnterDataMultiple__1661__0"
    And I set today date for field with name: "WC_UPDATED"
    And I set today date for field with name: "DATE_ADDED_TO_WATCHLIST"
    And I click button with label: "Save"
    And I wait for end of the processing
    And I click element by id: "SNB_WLM_AlertDetailsSWIFT_EimInt_v46_1tab"
    And I assert that I can see any element with the following field names and values
      | Excluded By | <name> |

    #Audit log verification
    And I navigate to "Audit Log" tab on TF Alert Details Page
    Then I assert that following action: "<action>" is present on Alert Audit Log page
    Then I assert that following from status: "<auditFromStatus>" is present on Alert Audit Log page
    Then I assert that following to status: "<auditToStatus>" is present on Alert Audit Log page
    Then I assert that following reason: "<reason>" is present on Alert Audit Log page
    Then I am logging out

    #Exclusion List verification
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Standard Lists"
    And I click on link with text: "SNB Internal Exclusion List"
    Then I confirm the indexing of "SNB Internal Exclusion List" is finished
    #Ensure that the Exclusion List has been “re-indexed”
    And I click element by id: "sys_wlm_section_SearchIndexestab"
    And I see value: "TODAYS_DATE.*" in column: "Last Build Time" in row: "1" in section name: "Search Indexes"
    And I see value: "TODAYS_DATE.*" in column: "Last Build Time" in row: "2" in section name: "Search Indexes"
    And I see value: "TODAYS_DATE.*" in column: "Last Build Time" in row: "3" in section name: "Search Indexes"
    And I see value: "TODAYS_DATE.*" in column: "Last Build Time" in row: "4" in section name: "Search Indexes"
    And I see value: "TODAYS_DATE.*" in column: "Last Build Time" in row: "5" in section name: "Search Indexes"

    #Ensure the data entered in the previous steps (both pre-populated & populated by NAT) appears in the expected columns of the Exclusion List
    And I click element by id: "sys_wlm_section_QueryListDatatab"
    And I wait here for: "1" seconds
    And I select value: "SP_NAME" from dropdown list with name: "COLUMN_NAME"
    And I wait here for: "1" seconds
    And I enter value: "REMEMBERED_RANDOM_VALUE" to text field with Id: "sys_wlm_section_QueryListData__sys_wlm_field_ListColumnValue"
    And I wait here for: "1" seconds
    And I click button with label: "OK"
    And I wait here for: "1" seconds
    And I click element by id: "sys_wlm_section_ListData_StdListtab"
    And I wait here for: "1" seconds
    And I see value: "Val_59_acc" in column: "ACCOUNT" in row: "1" in section name: "List Data"
    And I see value: "BNLIITR1" in column: "AGENT_BIC" in row: "1" in section name: "List Data"
    And I see value: "SSSMP1VUIO-2043" in column: "WATCHLIST_ENTRY_ID" in row: "1" in section name: "List Data"
    And I see value: "2043_WL_ENTRY_NAME" in column: "WATCHLIST_ENTRY_NAME" in row: "1" in section name: "List Data"
    And I see value: "SNB SSS Main" in column: "ORGANISATION" in row: "1" in section name: "List Data"
    And I see value: "TODAYS_DATE.*" in column: "WC_UPDATED (dd/MM/yyyy)" in row: "1" in section name: "List Data"
    And I see value: "TODAYS_DATE.*" in column: "DATE_ADDED_TO_WATCHLIST (dd/MM/yyyy)" in row: "1" in section name: "List Data"
    And I see value: "W.*" in column: "ALERT_IDENTIFIER" in row: "1" in section name: "List Data"
    Then I am logging out


    Examples:
      | users                  | name                                        | check                 | action  | auditFromStatus | auditToStatus | reason                        |
      | payment_ops_supervisor | SNB Payment Operations Supervisor Test User | 50_SNBInternalList_na | Exclude | New             | New           | Match added to Exclusion List |



