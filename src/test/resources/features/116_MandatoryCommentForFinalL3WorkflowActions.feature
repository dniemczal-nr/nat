#mvn clean verify -Dtags="@116" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.64 -Dheadless=true
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@116" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.64
#mvn clean verify -Dtags="@116-1,@116-2" -Dbrowser=edge -Dmaximise=true -Dapplication.hostname=10.222.21.23

@EBE000320-3653
@ignore
@NetReveal
@Functional
@P3
@116
@EBE000320-3847

Feature: Verify if L3 Final Workflow Actions Cancel, Seize, Freeze have mandatory comment

  Background:
    Given I open NetReveal Environment

  @116-helper-1
  Scenario Outline: Send message from SVN
    Given I have file "<Message>" available in SVN
    When I send "<Message>" file from SVN to queue "GPE2FACP.SCT.SCREENING.REQ.QL"

    Examples:
      | Message                            |
      | one_fraud_match#L3Pending#CN_1.xml |
      | one_fraud_match#L3Pending#CN_2.xml |
      | one_fraud_match#L3Pending#NO_1.xml |
      | one_fraud_match#L3Pending#NO_2.xml |
      | one_fraud_match#L3Pending#SE_1.xml |
      | one_fraud_match#L3Pending#SE_2.xml |
      | one_fraud_match#L3Pending#DK_1.xml |
      | one_fraud_match#L3Pending#DK_2.xml |
      | one_fraud_match#L3Pending#FI_1.xml |
      | one_fraud_match#L3Pending#FI_2.xml |
      | one_fraud_match#L3Pending#GB_1.xml |
      | one_fraud_match#L3Pending#GB_2.xml |

  @116-helper-2
  Scenario: Change alert statuses helper
    When I change alert statuses with at_txn_identifier value like ""

  @116-1
    @positive
  Scenario Outline: Verify if L3 Final Workflow Action <Action> has mandatory comment
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2000 |
      | Data Source            | SWIFT_MX   |
      | Active/Inactive        | Active     |
      | Status                 | L3 Pending |
      | Message ID             | <Msg Id>   |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I go to EIM: screen by clicking on "<Action>" button on Alert Details screen
    Then I assert that screen ID of the page contains: "NORDWLM_SelectReasonMandatoryAndComment"
    When I click button with label: "Save"
    Then I assert that I see error message "Comment is mandatory"
    When I enter a comment "<Comment>" and submit on Common NetReveal screen
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    And I assert that the alert workflow status is "<Alert Status>" on the WLM SEPA RT Alert Details screen
    And I am on Main Menu
    And I log out

    Examples:
      | User                                         | Outcome | Action | Alert Status | Comment                                             | Msg Id                                  |
      | qa_l3_sanction_investigator_no               | Cancel  | Cancel | L3 Cancelled | Cancel/qa_l3_sanction_investigator_no               | %EBE000320-3562#positive#L3Pending#1_NO |
      | qa_l3_sanction_investigator_no               | Freeze  | Freeze | L3 Frozen    | Freeze/qa_l3_sanction_investigator_no               | %EBE000320-3562#positive#L3Pending#3_NO |
      | qa_l3_sanction_investigator_se               | Cancel  | Cancel | L3 Cancelled | Cancel/qa_l3_sanction_investigator_se               | %EBE000320-3562#positive#L3Pending#1_SE |
      | qa_l3_sanction_investigator_se               | Freeze  | Freeze | L3 Frozen    | Freeze/qa_l3_sanction_investigator_se               | %EBE000320-3562#positive#L3Pending#3_SE |
      | qa_l3_sanction_investigator_dk               | Cancel  | Cancel | L3 Cancelled | Cancel/qa_l3_sanction_investigator_dk               | %EBE000320-3562#positive#L3Pending#1_Dk |
      | qa_l3_sanction_investigator_dk               | Freeze  | Freeze | L3 Frozen    | Freeze/qa_l3_sanction_investigator_dk               | %EBE000320-3562#positive#L3Pending#3_Dk |
      | qa_l3_sanction_investigator_fi               | Cancel  | Cancel | L3 Cancelled | Cancel/qa_l3_sanction_investigator_fi               | %EBE000320-3562#positive#L3Pending#1_FI |
      | qa_l3_sanction_investigator_fi               | Freeze  | Freeze | L3 Frozen    | Freeze/qa_l3_sanction_investigator_fi               | %EBE000320-3562#positive#L3Pending#2_FI |
      | qa_international_units_investigator_gb_group | Cancel  | Cancel | L3 Cancelled | Cancel/qa_international_units_investigator_gb_group | %EBE000320-3562#positive#L3Pending#2_GB |
      | qa_international_units_investigator_gb_group | Seize   | Seize  | L3 Seized    | Seize/qa_international_units_investigator_gb_group  | %one_fraud_match#L3Pending#GB_1         |
      | qa_international_units_investigator_gb_group | Freeze  | Freeze | L3 Frozen    | Freeze/qa_international_units_investigator_gb_group | %EBE000320-3562#positive#L3Pending#3_GB |
      | qa_international_units_investigator_cn_group | Cancel  | Cancel | L3 Cancelled | Cancel/qa_international_units_investigator_cn_group | %EBE000320-3562#positive#L3Pending#1_CN |
      | qa_international_units_investigator_cn_group | Seize   | Seize  | L3 Seized    | Seize/qa_international_units_investigator_cn_group  | %one_fraud_match#L3Pending#CN_1         |
      | qa_international_units_investigator_cn_group | Freeze  | Freeze | L3 Frozen    | Freeze/qa_international_units_investigator_cn_group | %EBE000320-3562#positive#L3Pending#3_CN |
      | qa_l3_fraud_investigator_no                  | Cancel  | Cancel | L3 Cancelled | Cancel/qa_l3_fraud_investigator_no                  | %one_fraud_match#L3Pending#NO_1         |
      | qa_l3_fraud_investigator_no                  | Seize   | Seize  | L3 Seized    | Seize/qa_l3_fraud_investigator_no                   | %one_fraud_match#L3Pending#NO_2         |
      | qa_l3_fraud_investigator_se                  | Cancel  | Cancel | L3 Cancelled | Cancel/qa_l3_fraud_investigator_se                  | %one_fraud_match#L3Pending#SE_1         |
      | qa_l3_fraud_investigator_se                  | Seize   | Seize  | L3 Seized    | Seize/qa_l3_fraud_investigator_se                   | %one_fraud_match#L3Pending#SE_2         |
      | qa_l3_fraud_investigator_dk                  | Cancel  | Cancel | L3 Cancelled | Cancel/qa_l3_fraud_investigator_dk                  | %one_fraud_match#L3Pending#DK_1         |
      | qa_l3_fraud_investigator_dk                  | Seize   | Seize  | L3 Seized    | Seize/qa_l3_fraud_investigator_dk                   | %one_fraud_match#L3Pending#DK_2         |
      | qa_l3_fraud_investigator_fi                  | Cancel  | Cancel | L3 Cancelled | Cancel/qa_l3_fraud_investigator_fi                  | %one_fraud_match#L3Pending#FI_1         |
      | qa_l3_fraud_investigator_fi                  | Seize   | Seize  | L3 Seized    | Seize/qa_l3_fraud_investigator_fi                   | %one_fraud_match#L3Pending#FI_2         |

  @116-2
  @positive
  Scenario: Verify if L3 Final Workflow Action Release has mandatory comment
    When I log into NetReveal as "qa_l3_sanction_investigator_no"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                                   |
      | Created Between (From) | 01/01/2000                              |
      | Data Source            | SWIFT_MX                                |
      | Active/Inactive        | Active                                  |
      | Status                 | L3 Pending                              |
      | Message ID             | %Test-pacs.008-I#LostEmails#L3Pending#1 |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "Pass" for all matches
    And I go to EIM: screen by clicking on "Release" button on Alert Details screen
    Then I assert that screen ID of the page contains: "NORDWLM_SelectReasonMandatoryAndComment"
    When I click button with label: "Save"
    Then I assert that I see error message "Comment is mandatory"
    When I enter a comment "Pass/qa_l3_sanction_investigator_no" and submit on Common NetReveal screen
    Then I assert that workflow action is completed successfully on Common NetReveal screen
    And I assert that the alert workflow status is "L3 Released" on the WLM SEPA RT Alert Details screen
    And I am on Main Menu
    And I log out
