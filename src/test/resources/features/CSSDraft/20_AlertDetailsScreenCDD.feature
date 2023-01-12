#mvn clean verify -Dtags="@20" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

# You can use AlertStatusUpdater.feature to generate alerts in required status



  @20-27
  @WLM
  @CSS
  @Permissions
  @TssLevel1
  @Workflows
  @Positive
  @ActionEscalate
  @ChangingStatus
  Scenario Outline: 20-27 Verify that a user with the <User Role> role can perform the Escalate action on level 1 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Organization Unit      | <Org Unit>             |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
      | Message ID             | <Message ID>           |
    And I filter results by "Number of Matches From" column with "1" value
    And I filter results by "Number of Matches To" column with "1" value
    And I open the first not locked not confirmed alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I confirm the review if the alert is in the Review Requested status on the WLM SEPA RT Alert Details screen
    And I perform the "Escalate" key action on the WLM SEPA RT Alert Details screen
    Then I assert that following options are displayed on the EIM Action Comment screen
      | Stay on this alert |
      | Get next alert     |
    When I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
    When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
    Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
      | Action   | From Status     | To Status      | Reason   |
      | Escalate | <Status Before> | <Status After> | Escalate |
    And I am on Main Menu
    And I log out

#    Examples:
#      | User Role                    | Status Before       | Status After | Org Unit           | Outcome        | Check Reason        | Message ID | Match Type | 4-eyes |
#      | L1 TSS Investigator NO group | L1 New              | L2 Pending   | Nordea Bank Norway | Escalate to L2 | tss_g_sanc_ent_bic6 |            | Sanctions  | On     |
#      | L1 TSS Investigator NO group | L1 New              | L2 Pending   | Nordea Bank Norway | Escalate to L2 | tss_g_fraud_iban    |            | Fraud      | On     |
#      | L1 TSS Investigator NO group | L1 Review Requested | L2 Pending   | Nordea Bank Norway | Escalate to L2 | tss_g_sanc_ent_bic6 |            | Sanctions  | On     |

    @Sanity
    @Sanity20-27
    Examples:
      | User Role                    | Status Before       | Status After | Org Unit           | Outcome        | Check Reason        | Message ID | Match Type | 4-eyes |
      | L1 TSS Investigator NO group | L1 New              | L2 Pending   | Nordea Bank Norway | Escalate to L2 | tss_g_sanc_ent_bic6 |            | Sanctions  | Off    |
      | L1 TSS Investigator NO group | L1 New              | L2 Pending   | Nordea Bank Norway | Escalate to L2 | tss_g_fraud_iban    |            | Fraud      | Off    |
      | L1 TSS Investigator NO group | L1 Review Requested | L2 Pending   | Nordea Bank Norway | Escalate to L2 | tss_g_sanc_ent_bic6 |            | Sanctions  | Off    |

    @SWIFT_MX
    @EBE000320-5468
    Examples:
      | User Role                    | Status Before       | Status After | Org Unit           | Outcome        | Check Reason        | Message ID     | Match Type | 4-eyes |
#      | L1 TSS Investigator NO group | L1 New              | L2 Pending   | Nordea Bank Norway | Escalate to L2 | tss_sanc_loc_n_name | %SWIFT_MX_L1-N%  | Sanctions  | On     |
#      | L1 TSS Investigator NO group | L1 New              | L2 Pending   | Nordea Bank Norway | Escalate to L2 | tss_l_fraud_iban    | %SWIFT_MX_L1-N%  | Fraud      | On     |
#      | L1 TSS Investigator NO group | L1 Review Requested | L2 Pending   | Nordea Bank Norway | Escalate to L2 | tss_sanc_loc_n_name | %SWIFT_MX_L1-RR% | Sanctions  | On     |

      | L1 TSS Investigator NO group | L1 New              | L2 Pending   | Nordea Bank Norway | Escalate to L2 | tss_sanc_loc_n_name | %SWIFT_MX_L1-N%  | Sanctions  | Off    |
      | L1 TSS Investigator NO group | L1 New              | L2 Pending   | Nordea Bank Norway | Escalate to L2 | tss_l_fraud_iban    | %SWIFT_MX_L1-N%  | Fraud      | Off    |
      | L1 TSS Investigator NO group | L1 Review Requested | L2 Pending   | Nordea Bank Norway | Escalate to L2 | tss_sanc_loc_n_name | %SWIFT_MX_L1-RR% | Sanctions  | Off    |

