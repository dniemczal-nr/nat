#mvn clean verify -Dtags="@102" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.64 -Dheadless=true
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@102" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.64

@EBE000320-3562
@ignore
@NetReveal
@P3
@102
@EBE000320-3564

Feature: Verifying CPL Requestor Role features after merge to relevant groups

  @102-helper-1
  Scenario Outline: Send message from SVN
    Given I have file "<Message>" available in SVN
    When I send "<Message>" file from SVN to queue "GPE2FACP.SCT.SCREENING.REQ.QL"

    Examples:
      | Message                                         |
      | %EBE000320-3562#fraud#JB#L3Pending#1_DK.xml      |
      | %EBE000320-3562#fraud#JB#L3Pending#1_FI.xml      |
      | %EBE000320-3562#fraud#JB#L3Pending#1_NO.xml      |
      | %EBE000320-3562#fraud#JB#L3Pending#1_SE.xml      |
      | %EBE000320-3562#fraud#JB#L3Pending#2_DK.xml      |
      | %EBE000320-3562#fraud#JB#L3Pending#2_FI.xml      |
      | %EBE000320-3562#fraud#JB#L3Pending#2_NO.xml      |
      | %EBE000320-3562#fraud#JB#L3Pending#2_SE.xml      |
      | %EBE000320-3562#fraud#JB#L3Pending#3_DK.xml      |
      | %EBE000320-3562#fraud#JB#L3Pending#3_FI.xml      |
      | %EBE000320-3562#fraud#JB#L3Pending#3_NO.xml      |
      | %EBE000320-3562#fraud#JB#L3Pending#3_SE.xml      |
      | %EBE000320-3562#positive#JBSE#L3Pending#1_CN.xml |
      | %EBE000320-3562#positive#JBSE#L3Pending#1_DK.xml |
      | %EBE000320-3562#positive#JBSE#L3Pending#1_FI.xml |
      | %EBE000320-3562#positive#JBSE#L3Pending#1_GB.xml |
      | %EBE000320-3562#positive#JBSE#L3Pending#1_NO.xml |
      | %EBE000320-3562#positive#JBSE#L3Pending#1_SE.xml |
      | %EBE000320-3562#positive#JBSE#L3Pending#2_CN.xml |
      | %EBE000320-3562#positive#JBSE#L3Pending#2_DK.xml |
      | %EBE000320-3562#positive#JBSE#L3Pending#2_FI.xml |
      | %EBE000320-3562#positive#JBSE#L3Pending#2_GB.xml |
      | %EBE000320-3562#positive#JBSE#L3Pending#2_NO.xml |
      | %EBE000320-3562#positive#JBSE#L3Pending#2_SE.xml |
      | %EBE000320-3562#positive#JBSE#L3Pending#3_CN.xml |
      | %EBE000320-3562#positive#JBSE#L3Pending#3_DK.xml |
      | %EBE000320-3562#positive#JBSE#L3Pending#3_FI.xml |
      | %EBE000320-3562#positive#JBSE#L3Pending#3_GB.xml |
      | %EBE000320-3562#positive#JBSE#L3Pending#3_NO.xml |
      | %EBE000320-3562#positive#JBSE#L3Pending#3_SE.xml |
      | %EBE000320-3562#fraud#L3Pending#1_CN.xml         |
      | %EBE000320-3562#fraud#L3Pending#1_DK.xml         |
      | %EBE000320-3562#fraud#L3Pending#1_FI.xml         |
      | %EBE000320-3562#fraud#L3Pending#1_GB.xml         |
      | %EBE000320-3562#fraud#L3Pending#1_NO.xml         |
      | %EBE000320-3562#fraud#L3Pending#1_SE.xml         |
      | %EBE000320-3562#fraud#L3Pending#2_DK.xml         |
      | %EBE000320-3562#fraud#L3Pending#2_FI.xml         |
      | %EBE000320-3562#fraud#L3Pending#2_NO.xml         |
      | %EBE000320-3562#fraud#L3Pending#2_SE.xml         |
      | %EBE000320-3562#fraud#L3Pending#3_DK.xml         |
      | %EBE000320-3562#fraud#L3Pending#3_FI.xml         |
      | %EBE000320-3562#fraud#L3Pending#3_NO.xml         |
      | %EBE000320-3562#fraud#L3Pending#3_SE.xml         |
      | %EBE000320-3562#positive#L3Pending#1_CN.xml      |
      | %EBE000320-3562#positive#L3Pending#1_DK.xml      |
      | %EBE000320-3562#positive#L3Pending#1_FI.xml      |
      | %EBE000320-3562#positive#L3Pending#1_GB.xml      |
      | %EBE000320-3562#positive#L3Pending#1_NO.xml      |
      | %EBE000320-3562#positive#L3Pending#1_SE.xml      |
      | %EBE000320-3562#positive#L3Pending#2_CN.xml      |
      | %EBE000320-3562#positive#L3Pending#2_DK.xml      |
      | %EBE000320-3562#positive#L3Pending#2_FI.xml      |
      | %EBE000320-3562#positive#L3Pending#2_GB.xml      |
      | %EBE000320-3562#positive#L3Pending#2_NO.xml      |
      | %EBE000320-3562#positive#L3Pending#2_SE.xml      |
      | %EBE000320-3562#positive#L3Pending#3_CN.xml      |
      | %EBE000320-3562#positive#L3Pending#3_DK.xml      |
      | %EBE000320-3562#positive#L3Pending#3_FI.xml      |
      | %EBE000320-3562#positive#L3Pending#3_GB.xml      |
      | %EBE000320-3562#positive#L3Pending#3_NO.xml      |
      | %EBE000320-3562#positive#L3Pending#3_SE.xml      |

  @102-helper-2
  Scenario: Change alert statuses helper
    When I change alert statuses with at_txn_identifier value like "EBE000320-3562"

  @ignore
    @102-1
    @P3
    @WLM
    @Permissions
    @Functional
    @Positive
    @CPL
  Scenario Outline: Verify that logged user <User> can add alert to CPL via workflow action <Action> on WLM SEPA Alert Details screen
    Given I open NetReveal Environment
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
    Then I assert that following options are displayed on the EIM Action Comment screen
      | Request Adding to CPL |
    When I select Request Adding to CPL action and Click Save on EIM Action Comment screen
    And I click "Save and submit" button on CPL Comment screen
    Then I assert that I see an error or warning message
    When I add "<Comment>" and click Save and submit on CPL Comment screen
    Then I assert that I do not see any error or warning message
    When I am on Main Menu
    And I log out
    And I log into NetReveal as "CPL Administrator"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->CPL Requests"
    And I search for requests with "New" status on CPL Requests screen
    And I filter results by "Comment" column with "<Comment>" value
    Then I assert that I see at least one request in Selected Requests table on CPL Requests screen
    And I open request in the "1" row on by clicking on its ID on CPL Requests screen
    And I am on Main Menu
    And I log out

    Examples:
      | User                                         | Outcome | Action | Comment                                                                   | Msg Id                                 |
      | qa_l3_sanction_investigator_no               | Cancel  | Cancel | Request adding to CPL/Cancel/qa_l3_sanction_investigator_no               | EBE000320-3562#positive#L3Pending#1_NO |
      | qa_l3_sanction_investigator_no               | Freeze  | Freeze | Request adding to CPL/Freeze/qa_l3_sanction_investigator_no               | EBE000320-3562#positive#L3Pending#3_NO |
      | qa_l3_sanction_investigator_se               | Cancel  | Cancel | Request adding to CPL/Cancel/qa_l3_sanction_investigator_se               | EBE000320-3562#positive#L3Pending#1_SE |
      | qa_l3_sanction_investigator_se               | Freeze  | Freeze | Request adding to CPL/Freeze/qa_l3_sanction_investigator_se               | EBE000320-3562#positive#L3Pending#3_SE |
      | qa_l3_sanction_investigator_dk               | Cancel  | Cancel | Request adding to CPL/Cancel/qa_l3_sanction_investigator_dk               | EBE000320-3562#positive#L3Pending#1_Dk |
      | qa_l3_sanction_investigator_dk               | Freeze  | Freeze | Request adding to CPL/Freeze/qa_l3_sanction_investigator_dk               | EBE000320-3562#positive#L3Pending#3_Dk |
      | qa_l3_sanction_investigator_fi               | Cancel  | Cancel | Request adding to CPL/Cancel/qa_l3_sanction_investigator_fi               | EBE000320-3562#positive#L3Pending#1_FI |
      | qa_l3_sanction_investigator_fi               | Freeze  | Freeze | Request adding to CPL/Freeze/qa_l3_sanction_investigator_fi               | EBE000320-3562#positive#L3Pending#2_FI |
      | qa_international_units_investigator_gb_group | Cancel  | Cancel | Request adding to CPL/Cancel/qa_international_units_investigator_gb_group | EBE000320-3562#positive#L3Pending#2_GB |
      | qa_international_units_investigator_gb_group | Seize   | Seize  | Request adding to CPL/Seize/qa_international_units_investigator_gb_group  | EBE000320-3562#fraud#L3Pending#1_GB    |
      | qa_international_units_investigator_gb_group | Freeze  | Freeze | Request adding to CPL/Freeze/qa_international_units_investigator_gb_group | EBE000320-3562#positive#L3Pending#3_GB |
      | qa_international_units_investigator_cn_group | Cancel  | Cancel | Request adding to CPL/Cancel/qa_international_units_investigator_cn_group | EBE000320-3562#positive#L3Pending#1_CN |
      | qa_international_units_investigator_cn_group | Seize   | Seize  | Request adding to CPL/Seize/qa_international_units_investigator_cn_group  | EBE000320-3562#fraud#L3Pending#1_CN    |
      | qa_international_units_investigator_cn_group | Freeze  | Freeze | Request adding to CPL/Freeze/qa_international_units_investigator_cn_group | EBE000320-3562#positive#L3Pending#3_CN |

  @ignore
    @102-2
    @P3
    @WLM
    @Permissions
    @Functional
    @Negative
    @CPL
  Scenario Outline: Verify that logged user <User> cannot add alert to CPL via workflow action <Action> on WLM SEPA Alert Details screen
    Given I open NetReveal Environment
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
    Then I assert that following options are not displayed on the EIM Action Comment screen
      | Request Adding to CPL |
    And I click "Cancel" button on CPL Comment screen
    And I am on Main Menu
    And I log out

    Examples:
      | User                        | Outcome | Action | Msg Id                              |
      | qa_l3_fraud_investigator_no | Cancel  | Cancel | EBE000320-3562#fraud#L3Pending#1_NO |
      | qa_l3_fraud_investigator_no | Seize   | Seize  | EBE000320-3562#fraud#L3Pending#2_NO |
      | qa_l3_fraud_investigator_se | Cancel  | Cancel | EBE000320-3562#fraud#L3Pending#1_SE |
      | qa_l3_fraud_investigator_se | Seize   | Seize  | EBE000320-3562#fraud#L3Pending#2_SE |
      | qa_l3_fraud_investigator_dk | Cancel  | Cancel | EBE000320-3562#fraud#L3Pending#1_DK |
      | qa_l3_fraud_investigator_dk | Seize   | Seize  | EBE000320-3562#fraud#L3Pending#2_DK |
      | qa_l3_fraud_investigator_fi | Cancel  | Cancel | EBE000320-3562#fraud#L3Pending#1_FI |
      | qa_l3_fraud_investigator_fi | Seize   | Seize  | EBE000320-3562#fraud#L3Pending#2_FI |