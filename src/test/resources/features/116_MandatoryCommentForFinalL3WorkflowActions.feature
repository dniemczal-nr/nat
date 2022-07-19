##mvn clean verify -Dtags="@116" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.64 -Dheadless=true
#
#@116
#
#Feature: Verify if L3 Final Workflow Actions Cancel, Seize, Freeze have mandatory comment
#
#  Background:
#    Given I open NetReveal Environment
#    And I change alert statuses with at_txn_identifier value like "%EBE000320-3562%"
#    And I change alert statuses with at_txn_identifier value like "%one_fraud_match%"
#
#  @116-1
#  @Functional
#  @Positive
#  @EBE000320-3653
#  @EBE000320-3847
#  Scenario Outline: Verify if L3 Final Workflow Action <Action> has mandatory comment
#    When I log into NetReveal as "<User>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Watch List Manager"
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value      |
#      | Created Between (From) | 01/01/2000 |
#      | Data Source            | SWIFT_MX   |
#      | Active/Inactive        | Active     |
#      | Status                 | L3 Pending |
#      | Message ID             | <Msg Id>   |
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide outcome "<Outcome>" for all matches
#    And I go to EIM: screen by clicking on "<Action>" button on Alert Details screen
#    Then I assert that screen ID of the page contains: "NORDWLM_SelectReasonMandatoryAndComment"
#    When I click button with label: "Save"
#    Then I assert that I see error message "Comment is mandatory"
#    When I enter a comment "<Comment>" and submit on Common NetReveal screen
#    Then I assert that workflow action is completed successfully on Common NetReveal screen
#    And I assert that the alert workflow status is "<Alert Status>" on the WLM SEPA RT Alert Details screen
#    And I am on Main Menu
#    And I log out
#
#    Examples:
#      | User                                             | Outcome | Action | Alert Status | Comment                                             | Msg Id                                  |
#      | L3 TSS Sanction Investigator NO group            | Cancel  | Cancel | L3 Cancelled | Cancel/qa_l3_sanction_investigator_no               | %EBE000320-3562#positive#L3Pending#1_NO |
#      | L3 TSS Sanction Investigator NO group            | Freeze  | Freeze | L3 Frozen    | Freeze/qa_l3_sanction_investigator_no               | %EBE000320-3562#positive#L3Pending#3_NO |
#      | L3 TSS Sanction Investigator SE group            | Cancel  | Cancel | L3 Cancelled | Cancel/qa_l3_sanction_investigator_se               | %EBE000320-3562#positive#L3Pending#1_SE |
#      | L3 TSS Sanction Investigator SE group            | Freeze  | Freeze | L3 Frozen    | Freeze/qa_l3_sanction_investigator_se               | %EBE000320-3562#positive#L3Pending#3_SE |
#      | L3 TSS Sanction Investigator DK group            | Cancel  | Cancel | L3 Cancelled | Cancel/qa_l3_sanction_investigator_dk               | %EBE000320-3562#positive#L3Pending#1_Dk |
#      | L3 TSS Sanction Investigator DK group            | Freeze  | Freeze | L3 Frozen    | Freeze/qa_l3_sanction_investigator_dk               | %EBE000320-3562#positive#L3Pending#3_Dk |
#      | L3 TSS Sanction Investigator FI group            | Cancel  | Cancel | L3 Cancelled | Cancel/qa_l3_sanction_investigator_fi               | %EBE000320-3562#positive#L3Pending#1_FI |
#      | L3 TSS Sanction Investigator FI group            | Freeze  | Freeze | L3 Frozen    | Freeze/qa_l3_sanction_investigator_fi               | %EBE000320-3562#positive#L3Pending#2_FI |
#      | L3 TSS International Units Investigator GB Group | Cancel  | Cancel | L3 Cancelled | Cancel/qa_international_units_investigator_gb_group | %EBE000320-3562#positive#L3Pending#2_GB |
#      | L3 TSS International Units Investigator GB Group | Seize   | Seize  | L3 Seized    | Seize/qa_international_units_investigator_gb_group  | %one_fraud_match#L3Pending#GB_1         |
#      | L3 TSS International Units Investigator GB Group | Freeze  | Freeze | L3 Frozen    | Freeze/qa_international_units_investigator_gb_group | %EBE000320-3562#positive#L3Pending#3_GB |
#      | L3 TSS International Units Investigator GB Group | Cancel  | Cancel | L3 Cancelled | Cancel/qa_international_units_investigator_cn_group | %EBE000320-3562#positive#L3Pending#1_CN |
#      | L3 TSS International Units Investigator GB Group | Seize   | Seize  | L3 Seized    | Seize/qa_international_units_investigator_cn_group  | %one_fraud_match#L3Pending#CN_1         |
#      | L3 TSS International Units Investigator GB Group | Freeze  | Freeze | L3 Frozen    | Freeze/qa_international_units_investigator_cn_group | %EBE000320-3562#positive#L3Pending#3_CN |
#      | L3 TSS Fraud Investigator NO group               | Cancel  | Cancel | L3 Cancelled | Cancel/qa_l3_fraud_investigator_no                  | %one_fraud_match#L3Pending#NO_1         |
#      | L3 TSS Fraud Investigator NO group               | Seize   | Seize  | L3 Seized    | Seize/qa_l3_fraud_investigator_no                   | %one_fraud_match#L3Pending#NO_2         |
#      | L3 TSS Fraud Investigator SE group               | Cancel  | Cancel | L3 Cancelled | Cancel/qa_l3_fraud_investigator_se                  | %one_fraud_match#L3Pending#SE_1         |
#      | L3 TSS Fraud Investigator SE group               | Seize   | Seize  | L3 Seized    | Seize/qa_l3_fraud_investigator_se                   | %one_fraud_match#L3Pending#SE_2         |
#      | L3 TSS Fraud Investigator DK group               | Cancel  | Cancel | L3 Cancelled | Cancel/qa_l3_fraud_investigator_dk                  | %one_fraud_match#L3Pending#DK_1         |
#      | L3 TSS Fraud Investigator DK group               | Seize   | Seize  | L3 Seized    | Seize/qa_l3_fraud_investigator_dk                   | %one_fraud_match#L3Pending#DK_2         |
#      | L3 TSS Fraud Investigator FI group               | Cancel  | Cancel | L3 Cancelled | Cancel/qa_l3_fraud_investigator_fi                  | %one_fraud_match#L3Pending#FI_1         |
#      | L3 TSS Fraud Investigator FI group               | Seize   | Seize  | L3 Seized    | Seize/qa_l3_fraud_investigator_fi                   | %one_fraud_match#L3Pending#FI_2         |
#
#  @116-2
#  @Functional
#  @Positive
#  @EBE000320-3653
#  @EBE000320-3847
#  Scenario: Verify if L3 Final Workflow Action Release has mandatory comment
#    When I log into NetReveal as "L3 TSS Sanction Investigator NO group"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Watch List Manager"
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value                                   |
#      | Created Between (From) | 01/01/2000                              |
#      | Data Source            | SWIFT_MX                                |
#      | Active/Inactive        | Active                                  |
#      | Status                 | L3 Pending                              |
#      | Message ID             | %Test-pacs.008-I#LostEmails#L3Pending#1 |
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide outcome "Pass" for all matches
#    And I go to EIM: screen by clicking on "Release" button on Alert Details screen
#    Then I assert that screen ID of the page contains: "NORDWLM_SelectReasonMandatoryAndComment"
#    When I click button with label: "Save"
#    Then I assert that I see error message "Comment is mandatory"
#    When I enter a comment "Pass/qa_l3_sanction_investigator_no" and submit on Common NetReveal screen
#    Then I assert that workflow action is completed successfully on Common NetReveal screen
#    And I assert that the alert workflow status is "L3 Released" on the WLM SEPA RT Alert Details screen
#    And I am on Main Menu
#    And I log out
