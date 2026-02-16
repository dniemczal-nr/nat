#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-101Access -Dheadless=false
 #clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-101 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.dev.ui.1.fs.caws.local -Dapplication.port=9080

 
 @snb_apps_93
 @snb_apps_93_1.2.0
 @SSSMP1VUIO-101Access
# @snb_apps_93_005 - disabling until ticket 2140 is done

 Feature: SSSMP1VUIO-101-Verify Access To Exclude Action

   Background:
     Given I open NetReveal Environment

   Scenario Outline: Positive Test Exclude Action For Supervisors
     #Filter an alert against specific detection check
     When I log into NetReveal as "admin"
     And I am on Main Menu
     And I open menu item: "Group Work->All Alerts"
     And I am providing and submitting a search criteria in WLM view on All Alerts:
       | field           | value      |
       | Date From       | 01/05/2009 |
       | Active/Inactive | Active     |
       | Status          | New        |
       | Data Source     | SarieMX    |
       | Detection Check | <check>    |
     And I filter results by "Type/Sub-Type" column with "<domain>" value
#     And I wait here for: "5" seconds
     Then I select the first not locked Wlm Alert on the All Alerts Page
     And I select the Alert Details subpage on the Alert Details page
     And I get Alert ID from main content on Alert Details Page
     Then I am logging out
     #Log into supervisors and continue with remembered Alert ID
     When I log into NetReveal as "<users>"
     And I am on Main Menu
     And I open menu item: "Group Work->All Alerts"
     And I search remembered Alert on All Alerts Page
     And I select the first not locked Wlm Alert on the All Alerts Page
     And I filter results by "Check Name" column with "<check>" value on My Alerts Page
     And I select first matching Alert checkbox on Alert Details Page
     And I click button with label: "Exclude"
     And I click button with label: "Next"
     And I set "15/05/2025" date for field name: "WC_UPDATED"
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

     Examples:
       | users                  | domain             | name                                        | check														       | action  | auditFromStatus | auditToStatus | reason                        |
#       | aml_supervisor         | AML                | SNB AML Supervisor Test                     | debtor_name against AML Monitoring List - SARIE (Country Name)    | Exclude | New 			   | New 		   | Match added to Exclusion List |
       | aml_supervisor         | AML                | SNB AML Supervisor Test                     | debtor_name against AML Monitoring List - SARIE (Customer Name)   | Exclude | New 			   | New 		   | Match added to Exclusion List |
       | payment_ops_supervisor | Payment Operations | SNB Payment Operations Supervisor Test User | debtor_name against SNB Internal list (Country Name)              | Exclude | New 			   | New 		   | Match added to Exclusion List |
       | payment_ops_supervisor | Payment Operations | SNB Payment Operations Supervisor Test User | debtor_name against SNB Internal list (Customer Name)             | Exclude | New 			   | New 		   | Match added to Exclusion List |
       | ssu_supervisor         | SSU                | SSU Supervisor Test User                    | debtor_name against SSU Block List (Country Name)                 | Exclude | New 			   | New 		   | Match added to Exclusion List |
       | ssu_supervisor         | SSU                | SSU Supervisor Test User                    | debtor_name against SSU Block List (Customer Name)                | Exclude | New 			   | New 		   | Match added to Exclusion List |
       | payment_ops_supervisor | Payment Operations | SNB Payment Operations Supervisor Test User | debtor_name against Worldcheck Sanctions SARIE List (Name)        | Exclude | New 			   | New 		   | Match added to Exclusion List |
       | aml_supervisor         | AML                | SNB AML Supervisor Test                     | creditor_name against AML Monitoring List - SARIE (Country Name)  | Exclude | New 			   | New 		   | Match added to Exclusion List |
       | aml_supervisor         | AML                | SNB AML Supervisor Test                     | creditor_name against AML Monitoring List - SARIE (Customer Name) | Exclude | New 			   | New 		   | Match added to Exclusion List |
       | payment_ops_supervisor | Payment Operations | SNB Payment Operations Supervisor Test User | creditor_name against SNB Internal list (Country Name)            | Exclude | New             | New 		   | Match added to Exclusion List |
       | payment_ops_supervisor | Payment Operations | SNB Payment Operations Supervisor Test User | creditor_name against SNB Internal list (Customer Name)           | Exclude | New 			   | New 		   | Match added to Exclusion List |
       | ssu_supervisor         | SSU                | SSU Supervisor Test User                    | creditor_name against SSU Block List (Country Name)               | Exclude | New 			   | New 		   | Match added to Exclusion List |
       | ssu_supervisor         | SSU                | SSU Supervisor Test User                    | creditor_name against SSU Block List (Customer Name)              | Exclude | New 			   | New 		   | Match added to Exclusion List |
       | payment_ops_supervisor | Payment Operations | SNB Payment Operations Supervisor Test User | creditor_name against Worldcheck Sanctions SARIE List (Name)      | Exclude | New 			   | New 		   | Match added to Exclusion List |

   Scenario Outline: Negative Test Exclude Action For Investigators
     When I log into NetReveal as "<users>"
     And I am on Main Menu
     And I open menu item: "Group Work->All Alerts"
     And I am providing and submitting a search criteria in WLM view on All Alerts:
       | field           | value      |
       | Date From       | 01/05/2009 |
       | Active/Inactive | Active     |
       | Status          | New        |
     Then I select the first not locked Wlm Alert on the All Alerts Page
     And I wait for end of the processing
#     And I assert that I cannot see any element with the following texts
#       | Exclude |
     And I do not see button with label: "Exclude"
     Then I am logging out

     Examples:
       | users                    |
       | aml_investigator         |
       | payment_ops_investigator |
       | ssu_investigator         |
       | compliance_investigator  |
