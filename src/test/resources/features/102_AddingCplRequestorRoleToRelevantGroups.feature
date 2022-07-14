##mvn clean verify -Dtags="@102" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.64 -Dheadless=true
##mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@102" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.64
#
#@102
#
#Feature: Verifying CPL Requestor Role features after merge to relevant groups
#
#  Background:
#    Given I open NetReveal Environment
#    And I change alert statuses with at_txn_identifier value like "%EBE000320-3562"
#
#  @102-1
#  @WLM
#  @Permissions
#  @Functional
#  @Positive
#  @CPL
#  @EBE000320-3562
#  @EBE000320-3564
#  Scenario Outline: Verify that logged user <User> can add alert to CPL via workflow action <Action> on WLM SEPA Alert Details screen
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
#    Then I assert that following options are displayed on the EIM Action Comment screen
#      | Request Adding to CPL |
#    When I select Request Adding to CPL action and Click Save on EIM Action Comment screen
#    And I click "Save and submit" button on CPL Comment screen
#    Then I assert that I see an error or warning message
#    When I add "<Comment>" and click Save and submit on CPL Comment screen
#    Then I assert that I do not see any error or warning message
#    When I am on Main Menu
#    And I log out
#    And I log into NetReveal as "CPL Administrator Role"
#    And I am on Main Menu
#    And I open menu item: "Watchlist Manager->CPL Requests"
#    And I search for requests with "New" status on CPL Requests screen
#    And I filter results by "Comment" column with "<Comment>" value
#    Then I assert that I see at least one request in Selected Requests table on CPL Requests screen
#    And I open request in the "1" row on by clicking on its ID on CPL Requests screen
#    And I am on Main Menu
#    And I log out
#
#    Examples:
#      | User                                             | Outcome | Action | Comment                                                                   | Msg Id                                  |
#      | L3 TSS Sanction Investigator NO group            | Cancel  | Cancel | Request adding to CPL/Cancel/qa_l3_sanction_investigator_no               | %EBE000320-3562#positive#L3Pending#1_NO |
#      | L3 TSS Sanction Investigator NO group            | Freeze  | Freeze | Request adding to CPL/Freeze/qa_l3_sanction_investigator_no               | %EBE000320-3562#positive#L3Pending#3_NO |
#      | L3 TSS Sanction Investigator SE group            | Cancel  | Cancel | Request adding to CPL/Cancel/qa_l3_sanction_investigator_se               | %EBE000320-3562#positive#L3Pending#1_SE |
#      | L3 TSS Sanction Investigator SE group            | Freeze  | Freeze | Request adding to CPL/Freeze/qa_l3_sanction_investigator_se               | %EBE000320-3562#positive#L3Pending#3_SE |
#      | L3 TSS Sanction Investigator DK group            | Cancel  | Cancel | Request adding to CPL/Cancel/qa_l3_sanction_investigator_dk               | %EBE000320-3562#positive#L3Pending#1_Dk |
#      | L3 TSS Sanction Investigator DK group            | Freeze  | Freeze | Request adding to CPL/Freeze/qa_l3_sanction_investigator_dk               | %EBE000320-3562#positive#L3Pending#3_Dk |
#      | L3 TSS Sanction Investigator FI group            | Cancel  | Cancel | Request adding to CPL/Cancel/qa_l3_sanction_investigator_fi               | %EBE000320-3562#positive#L3Pending#1_FI |
#      | L3 TSS Sanction Investigator FI group            | Freeze  | Freeze | Request adding to CPL/Freeze/qa_l3_sanction_investigator_fi               | %EBE000320-3562#positive#L3Pending#2_FI |
#      | L3 TSS International Units Investigator GB group | Cancel  | Cancel | Request adding to CPL/Cancel/qa_international_units_investigator_gb_group | %EBE000320-3562#positive#L3Pending#2_GB |
#      | L3 TSS International Units Investigator GB Group | Seize   | Seize  | Request adding to CPL/Seize/qa_international_units_investigator_gb_group  | %EBE000320-3562#fraud#L3Pending#1_GB    |
#      | L3 TSS International Units Investigator GB Group | Freeze  | Freeze | Request adding to CPL/Freeze/qa_international_units_investigator_gb_group | %EBE000320-3562#positive#L3Pending#3_GB |
#      | L3 TSS International Units Investigator GB Group | Cancel  | Cancel | Request adding to CPL/Cancel/qa_international_units_investigator_cn_group | %EBE000320-3562#positive#L3Pending#1_CN |
#      | L3 TSS International Units Investigator GB Group | Seize   | Seize  | Request adding to CPL/Seize/qa_international_units_investigator_cn_group  | %EBE000320-3562#fraud#L3Pending#1_CN    |
#      | L3 TSS International Units Investigator GB Group | Freeze  | Freeze | Request adding to CPL/Freeze/qa_international_units_investigator_cn_group | %EBE000320-3562#positive#L3Pending#3_CN |
#
#  @102-2
#  @WLM
#  @Permissions
#  @Functional
#  @Negative
#  @CPL
#  @EBE000320-3562
#  @EBE000320-3564
#  Scenario Outline: Verify that logged user <User> cannot add alert to CPL via workflow action <Action> on WLM SEPA Alert Details screen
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
#    Then I assert that following options are not displayed on the EIM Action Comment screen
#      | Request Adding to CPL |
#    And I click "Cancel" button on CPL Comment screen
#    And I am on Main Menu
#    And I log out
#
#    Examples:
#      | User                               | Outcome | Action | Msg Id                               |
#      | L3 TSS Fraud Investigator NO group | Cancel  | Cancel | %EBE000320-3562#fraud#L3Pending#1_NO |
#      | L3 TSS Fraud Investigator NO group | Seize   | Seize  | %EBE000320-3562#fraud#L3Pending#2_NO |
#      | L3 TSS Fraud Investigator SE group | Cancel  | Cancel | %EBE000320-3562#fraud#L3Pending#1_SE |
#      | L3 TSS Fraud Investigator SE group | Seize   | Seize  | %EBE000320-3562#fraud#L3Pending#2_SE |
#      | L3 TSS Fraud Investigator DK group | Cancel  | Cancel | %EBE000320-3562#fraud#L3Pending#1_DK |
#      | L3 TSS Fraud Investigator DK group | Seize   | Seize  | %EBE000320-3562#fraud#L3Pending#2_DK |
#      | L3 TSS Fraud Investigator FI group | Cancel  | Cancel | %EBE000320-3562#fraud#L3Pending#1_FI |
#      | L3 TSS Fraud Investigator FI group | Seize   | Seize  | %EBE000320-3562#fraud#L3Pending#2_FI |