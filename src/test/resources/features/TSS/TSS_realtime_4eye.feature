#
#    @20-27
#        @WLM
#        @Sepa
#        @Permissions
#        @TssLevel1
#        @Workflows
#        @Positive
#        @ActionEscalate
#        @ChangingStatus
#        @EBE000320-1823
#        @EBE000320-1617
#        @EBE000320-2269
#    Scenario Outline: 20-27 Verify that a user with the <User Role> role can perform the Escalate action on level 1 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
#        When I log into NetReveal as "<User Role>"
#        And I am on Main Menu
#        And I open menu item: "Group Work->All Alerts"
#        And I switch All Alerts screen view to "Watch List Manager"
#        And I provide and submit a search criteria on All Alerts screen:
#            | field                  | value                  |
#            | Created Between (From) | 01/01/2018             |
#            | Alert Source           | Real Time              |
#            | Type/Sub-Type          | Filtering Transactions |
#            | Organization Unit      | <Org Unit>             |
#            | Check Reason           | <Check Reason>         |
#            | Active/Inactive        | Active                 |
#            | Status                 | <Status Before>        |
#            | Message ID             | <Message ID>           |
#        And I filter results by "Number of Matches From" column with "1" value
#        And I filter results by "Number of Matches To" column with "1" value
#        And I open the first not locked not confirmed alert from the search results list on All Alerts screen
#        And I provide outcome "<Outcome>" for all matches
#        And I confirm the review if the alert is in the Review Requested status on the WLM SEPA RT Alert Details screen
#        And I perform the "Escalate" key action on the WLM SEPA RT Alert Details screen
#        Then I assert that following options are displayed on the EIM Action Comment screen
#            | Stay on this alert |
#            | Get next alert     |
#        When I add a comment and select the Stay on this alert option on the EIM Action Comment screen
#        Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
#        When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
#        Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
#            | Action   | From Status     | To Status      | Reason   |
#            | Escalate | <Status Before> | <Status After> | Escalate |
#        And I am on Main Menu
#        And I log out
#
#        Examples:
#            | User Role                    | Status Before       | Status After | Org Unit           | Outcome        | Check Reason        | Message ID | Match Type | 4-eyes |
#            | L1 TSS Investigator NO group | L1 New              | L2 Pending   | Nordea Bank Norway | Escalate to L2 | tss_g_sanc_ent_bic6 |            | Sanctions  | On     |
#            | L1 TSS Investigator NO group | L1 New              | L2 Pending   | Nordea Bank Norway | Escalate to L2 | tss_g_fraud_iban    |            | Fraud      | On     |
#            | L1 TSS Investigator NO group | L1 Review Requested | L2 Pending   | Nordea Bank Norway | Escalate to L2 | tss_g_sanc_ent_bic6 |            | Sanctions  | On     |
#
#        @SWIFT_MX
#        @EBE000320-5468
#        Examples:
#            | User Role                    | Status Before       | Status After | Org Unit           | Outcome        | Check Reason        | Message ID     | Match Type | 4-eyes |
#            | L1 TSS Investigator NO group | L1 New              | L2 Pending   | Nordea Bank Norway | Escalate to L2 | tss_sanc_loc_n_name | %SWIFT_MX_L1-N%  | Sanctions  | On     |
#            | L1 TSS Investigator NO group | L1 New              | L2 Pending   | Nordea Bank Norway | Escalate to L2 | tss_l_fraud_iban    | %SWIFT_MX_L1-N%  | Fraud      | On     |
#            | L1 TSS Investigator NO group | L1 Review Requested | L2 Pending   | Nordea Bank Norway | Escalate to L2 | tss_sanc_loc_n_name | %SWIFT_MX_L1-RR% | Sanctions  | On     |
#
#    @20-28
#    @WLM
#    @Sepa
#    @Permissions
#    @TssLevel2
#    @Workflows
#    @Positive
#    @ActionEscalate
#    @ChangingStatus
#    @EBE000320-1823
#    @EBE000320-1618
#    @EBE000320-2269
#    Scenario Outline: 20-28 Verify that a user with the <User Role> role can perform the Escalate action on level 2 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Watch List Manager"
#    And I provide and submit a search criteria on All Alerts screen:
#    | field                  | value                  |
#    | Created Between (From) | 01/01/2018             |
#    | Alert Source           | Real Time              |
#    | Type/Sub-Type          | Filtering Transactions |
#    | Organization Unit      | <Org Unit>             |
#    | Check Reason           | <Check Reason>         |
#    | Active/Inactive        | Active                 |
#    | Status                 | <Status Before>        |
#    | Message ID             | <Message ID>           |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I open the first not locked not confirmed alert from the search results list on All Alerts screen
#    And I provide outcome "<Outcome>" for all matches
#    And I confirm the review if the alert is in the Review Requested status on the WLM SEPA RT Alert Details screen
#    And I perform the "Escalate" key action on the WLM SEPA RT Alert Details screen
#    Then I assert that following options are displayed on the EIM Action Comment screen
#    | Stay on this alert |
#    | Get next alert     |
#    When I add a comment and select the Stay on this alert option on the EIM Action Comment screen
#    Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
#    When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
#    Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
#    | Action   | From Status     | To Status      | Reason   |
#    | Escalate | <Status Before> | <Status After> | Escalate |
#    And I am on Main Menu
#    And I log out
#
#    Examples:
#    | User Role                    | Status Before           | Org Unit           | Status After | Outcome        | Check Reason        | Message ID | Match Type | 4-eyes |
#    | L2 TSS Investigator NO group | L2 Pending              | Nordea Bank Norway | L3 Pending   | Escalate to L3 | tss_g_sanc_ent_bic6 |            | Sanctions  | On     |
#    | L2 TSS Investigator NO group | L2 Pending              | Nordea Bank Norway | L3 Pending   | Escalate to L3 | tss_g_fraud_iban    |            | Fraud      | On     |
#    | L2 TSS Investigator NO group | L2 Review Requested     | Nordea Bank Norway | L3 Pending   | Escalate to L3 | tss_g_sanc_ent_bic6 |            | Sanctions  | On     |
#    | L2 TSS Investigator NO group | L2 Awaiting Information | Nordea Bank Norway | L3 Pending   | Escalate to L3 | tss_g_sanc_ent_bic6 |            | Sanctions  | On     |
#    | L2 TSS Investigator NO group | L2 Information Received | Nordea Bank Norway | L3 Pending   | Escalate to L3 | tss_g_sanc_ent_bic6 |            | Sanctions  | On     |
#
#    @SWIFT_MX
#    @EBE000320-5468
#    Examples:
#    | User Role                    | Status Before           | Org Unit           | Status After | Outcome        | Check Reason        | Message ID     | Match Type | 4-eyes |
#    | L2 TSS Investigator NO group | L2 Pending              | Nordea Bank Norway | L3 Pending   | Escalate to L3 | tss_sanc_loc_n_name | %SWIFT_MX_L2-P%  | Sanctions  | On     |
#    | L2 TSS Investigator NO group | L2 Pending              | Nordea Bank Norway | L3 Pending   | Escalate to L3 | tss_l_fraud_iban    | %SWIFT_MX_L2-P%  | Fraud      | On     |
#    | L2 TSS Investigator NO group | L2 Review Requested     | Nordea Bank Norway | L3 Pending   | Escalate to L3 | tss_sanc_loc_n_name | %SWIFT_MX_L2-RR% | Sanctions  | On     |
#    | L2 TSS Investigator NO group | L2 Awaiting Information | Nordea Bank Norway | L3 Pending   | Escalate to L3 | tss_sanc_loc_n_name | %SWIFT_MX_L2-AI% | Sanctions  | On     |
#    | L2 TSS Investigator NO group | L2 Information Received | Nordea Bank Norway | L3 Pending   | Escalate to L3 | tss_sanc_loc_n_name | %SWIFT_MX_L2-IR% | Sanctions  | On     |
#
#    @20-29
#    @WLM
#    @Sepa
#    @Permissions
#    @TssLevel1
#    @Workflows
#    @Positive
#    @ActionRequestReview
#    @ChangingStatus
#    @EBE000320-1823
#    @EBE000320-1617
#    @EBE000320-2269
#    Scenario Outline: 20-29 Verify that a user with the <User Role> role can perform the Request Review action on level 1 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Watch List Manager"
#    And I provide and submit a search criteria on All Alerts screen:
#    | field                  | value                  |
#    | Created Between (From) | 01/01/2018             |
#    | Alert Source           | Real Time              |
#    | Type/Sub-Type          | Filtering Transactions |
#    | Organization Unit      | <Org Unit>             |
#    | Check Reason           | <Check Reason>         |
#    | Active/Inactive        | Active                 |
#    | Status                 | <Status Before>        |
#    | Message ID             | <Message ID>           |
#    And I open the first not locked not confirmed alert from the search results list on All Alerts screen
#    And I provide outcome "<Outcome>" for all matches
#    And I perform the "Request Review" key action on the WLM SEPA RT Alert Details screen
#    Then I assert that following options are displayed on the EIM Action Comment screen
#    | Stay on this alert |
#    | Get next alert     |
#    When I add a comment and select the Stay on this alert option on the EIM Action Comment screen
#    Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
#    When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
#    Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
#    | Action         | From Status     | To Status      | Reason         |
#    | Request Review | <Status Before> | <Status After> | Request Review |
#    And I am on Main Menu
#    And I log out
#
#    Examples:
#    | User Role                    | Status Before | Status After        | Org Unit           | Outcome                     | Check Reason        | Message ID | Match Type | 4-eyes |
#    | L1 TSS Investigator NO group | L1 New        | L1 Review Requested | Nordea Bank Norway | NSI - Vessel not Individual | tss_g_sanc_ent_bic6 |            | Sanctions  | On     |
#    | L1 TSS Trainee NO group      | L1 New        | L1 Review Requested | Nordea Bank Norway | NSI - Vessel not Individual | tss_g_sanc_ent_bic6 |            | Sanctions  | On     |
#
#    @SWIFT_MX
#    @EBE000320-5468
#    Examples:
#    | User Role                    | Status Before | Status After        | Org Unit           | Outcome                     | Check Reason        | Message ID      | Match Type | 4-eyes |
#    | L1 TSS Investigator NO group | L1 New        | L1 Review Requested | Nordea Bank Norway | NSI - Vessel not Individual | tss_sanc_loc_n_name | %SWIFT_MX_L1-N% | Sanctions  | On     |
#    | L1 TSS Trainee NO group      | L1 New        | L1 Review Requested | Nordea Bank Norway | NSI - Vessel not Individual | tss_sanc_loc_n_name | %SWIFT_MX_L1-N% | Sanctions  | On     |
#
#    @20-30
#    @WLM
#    @Sepa
#    @Permissions
#    @TssLevel2
#    @Workflows
#    @Positive
#    @ActionRequestReview
#    @ChangingStatus
#    @EBE000320-1823
#    @EBE000320-1618
#    @EBE000320-2269
#    Scenario Outline: 20-30 Verify that a user with the <User Role> role can perform the Request Review action on level 2 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Watch List Manager"
#    And I provide and submit a search criteria on All Alerts screen:
#    | field                  | value                  |
#    | Created Between (From) | 01/01/2018             |
#    | Alert Source           | Real Time              |
#    | Type/Sub-Type          | Filtering Transactions |
#    | Organization Unit      | <Org Unit>             |
#    | Check Reason           | <Check Reason>         |
#    | Active/Inactive        | Active                 |
#    | Status                 | <Status Before>        |
#    | Message ID             | <Message ID>           |
#    And I open the first not locked not confirmed alert from the search results list on All Alerts screen
#    And I provide outcome "<Outcome>" for all matches
#    And I perform the "Request Review" key action on the WLM SEPA RT Alert Details screen
#    Then I assert that following options are displayed on the EIM Action Comment screen
#    | Stay on this alert |
#    | Get next alert     |
#    When I add a comment and select the Stay on this alert option on the EIM Action Comment screen
#    Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
#    When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
#    Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
#    | Action         | From Status     | To Status      | Reason         |
#    | Request Review | <Status Before> | <Status After> | Request Review |
#    And I am on Main Menu
#    And I log out
#
#    Examples:
#    | User Role                    | Status Before           | Status After        | Org Unit           | Outcome                     | Check Reason        | Message ID | Match Type | 4-eyes |
#    | L2 TSS Investigator NO group | L2 Pending              | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 |            | Sanctions  | On     |
#    | L2 TSS Investigator NO group | L2 Awaiting Information | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 |            | Sanctions  | On     |
#    | L2 TSS Investigator NO group | L2 Information Received | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 |            | Sanctions  | On     |
#    | L2 TSS Trainee NO group      | L2 Pending              | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 |            | Sanctions  | On     |
#    | L2 TSS Trainee NO group      | L2 Awaiting Information | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 |            | Sanctions  | On     |
#    | L2 TSS Trainee NO group      | L2 Information Received | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 |            | Sanctions  | On     |
#
#    @SWIFT_MX
#    @EBE000320-5468
#    Examples:
#    | User Role                    | Status Before           | Status After        | Org Unit           | Outcome                     | Check Reason        | Message ID       | Match Type | 4-eyes |
#    | L2 TSS Investigator NO group | L2 Pending              | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_sanc_loc_n_name | %SWIFT_MX_L2-P%  | Sanctions  | On     |
#    | L2 TSS Investigator NO group | L2 Awaiting Information | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_sanc_loc_n_name | %SWIFT_MX_L2-AI% | Sanctions  | On     |
#    | L2 TSS Investigator NO group | L2 Information Received | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_sanc_loc_n_name | %SWIFT_MX_L2-IR% | Sanctions  | On     |
#    | L2 TSS Trainee NO group      | L2 Pending              | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_sanc_loc_n_name | %SWIFT_MX_L2-P%  | Sanctions  | On     |
#    | L2 TSS Trainee NO group      | L2 Awaiting Information | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_sanc_loc_n_name | %SWIFT_MX_L2-AI% | Sanctions  | On     |
#    | L2 TSS Trainee NO group      | L2 Information Received | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_sanc_loc_n_name | %SWIFT_MX_L2-IR% | Sanctions  | On     |
#
#    @20-31
#    @WLM
#    @Sepa
#    @Permissions
#    @TssLevel3
#    @Workflows
#    @Positive
#    @ActionRequestReview
#    @ChangingStatus
#    @EBE000320-1823
#    @EBE000320-1619
#    @EBE000320-2269
#    Scenario Outline: 20-31 Verify that a user with the <User Role> role can perform the Request Review action on level 3 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Watch List Manager"
#    And I provide and submit a search criteria on All Alerts screen:
#    | field                  | value                  |
#    | Created Between (From) | 01/01/2018             |
#    | Alert Source           | Real Time              |
#    | Type/Sub-Type          | Filtering Transactions |
#    | Organization Unit      | <Org Unit>             |
#    | Check Reason           | <Check Reason>         |
#    | Active/Inactive        | Active                 |
#    | Status                 | <Status Before>        |
#    | Message ID             | <Message ID>           |
#    And I open the first not locked not confirmed alert from the search results list on All Alerts screen
#    And I provide outcome "<Outcome>" for all matches
#    And I perform the "Request Review" key action on the WLM SEPA RT Alert Details screen
#    Then I assert that following options are not displayed on the EIM Action Comment screen
#    | Stay on this alert |
#    | Get next alert     |
#    And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
#    Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
#    When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
#    Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
#    | Action         | From Status     | To Status      | Reason         |
#    | Request Review | <Status Before> | <Status After> | Request Review |
#    And I am on Main Menu
#    And I log out
#
#    Examples:
#    | User Role                             | Status Before           | Status After        | Org Unit           | Outcome                          | Message ID | Check Reason        | Match Type | 4-eyes |
#    | L3 TSS Sanction Investigator NO group | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive |            | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#    | L3 TSS Sanction Investigator NO group | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive |            | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#    | L3 TSS Sanction Investigator NO group | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive |            | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#    | L3 TSS Sanction Investigator NO group | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive |            | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#    | L3 TSS Fraud Investigator NO group    | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     |            | tss_g_fraud_iban    | Fraud      | On     |
#    | L3 TSS Fraud Investigator NO group    | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     |            | tss_g_fraud_iban    | Fraud      | On     |
#    | L3 TSS Fraud Investigator NO group    | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     |            | tss_g_fraud_iban    | Fraud      | On     |
#    | L3 TSS Fraud Investigator NO group    | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     |            | tss_g_fraud_iban    | Fraud      | On     |
#    | L3 TSS Sanction Trainee NO group      | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive |            | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#    | L3 TSS Sanction Trainee NO group      | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive |            | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#    | L3 TSS Sanction Trainee NO group      | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive |            | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#    | L3 TSS Sanction Trainee NO group      | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive |            | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#    | L3 TSS Fraud Trainee NO group         | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     |            | tss_g_fraud_iban    | Fraud      | On     |
#    | L3 TSS Fraud Trainee NO group         | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     |            | tss_g_fraud_iban    | Fraud      | On     |
#    | L3 TSS Fraud Trainee NO group         | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     |            | tss_g_fraud_iban    | Fraud      | On     |
#    | L3 TSS Fraud Trainee NO group         | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     |            | tss_g_fraud_iban    | Fraud      | On     |
#
#    @SWIFT_MX
#    @EBE000320-5468
#    Examples:
#    | User Role                             | Status Before           | Status After        | Org Unit           | Outcome                          | Message ID       | Check Reason        | Match Type | 4-eyes |
#    | L3 TSS Sanction Investigator NO group | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | %SWIFT_MX_L3-P%  | tss_sanc_loc_n_name | Sanctions  | On     |
#    | L3 TSS Sanction Investigator NO group | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | %SWIFT_MX_L3-AI% | tss_sanc_loc_n_name | Sanctions  | On     |
#    | L3 TSS Sanction Investigator NO group | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | %SWIFT_MX_L3-AR% | tss_sanc_loc_n_name | Sanctions  | On     |
#    | L3 TSS Sanction Investigator NO group | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | %SWIFT_MX_L3-IR% | tss_sanc_loc_n_name | Sanctions  | On     |
#    | L3 TSS Fraud Investigator NO group    | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | %SWIFT_MX_L3-P%  | tss_l_fraud_iban    | Fraud      | On     |
#    | L3 TSS Fraud Investigator NO group    | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | %SWIFT_MX_L3-AI% | tss_l_fraud_iban    | Fraud      | On     |
#    | L3 TSS Fraud Investigator NO group    | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | %SWIFT_MX_L3-AR% | tss_l_fraud_iban    | Fraud      | On     |
#    | L3 TSS Fraud Investigator NO group    | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | %SWIFT_MX_L3-IR% | tss_l_fraud_iban    | Fraud      | On     |
#    | L3 TSS Sanction Trainee NO group      | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | %SWIFT_MX_L3-P%  | tss_sanc_loc_n_name | Sanctions  | On     |
#    | L3 TSS Sanction Trainee NO group      | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | %SWIFT_MX_L3-AI% | tss_sanc_loc_n_name | Sanctions  | On     |
#    | L3 TSS Sanction Trainee NO group      | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | %SWIFT_MX_L3-AR% | tss_sanc_loc_n_name | Sanctions  | On     |
#    | L3 TSS Sanction Trainee NO group      | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | %SWIFT_MX_L3-IR% | tss_sanc_loc_n_name | Sanctions  | On     |
#    | L3 TSS Fraud Trainee NO group         | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | %SWIFT_MX_L3-P%  | tss_l_fraud_iban    | Fraud      | On     |
#    | L3 TSS Fraud Trainee NO group         | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | %SWIFT_MX_L3-AI% | tss_l_fraud_iban    | Fraud      | On     |
#    | L3 TSS Fraud Trainee NO group         | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | %SWIFT_MX_L3-AR% | tss_l_fraud_iban    | Fraud      | On     |
#    | L3 TSS Fraud Trainee NO group         | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | %SWIFT_MX_L3-IR% | tss_l_fraud_iban    | Fraud      | On     |
#
#    @20-32
#    @WLM
#    @Sepa
#    @Permissions
#    @TssLevel1
#    @Workflows
#    @Positive
#    @ActionRelease
#    @ChangingStatus
#    @EBE000320-1823
#    @EBE000320-1617
#    @EBE000320-2269
#    Scenario Outline: 20-32 Verify that a user with the <User Role> role can perform the Release action on level 1 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Watch List Manager"
#    And I provide and submit a search criteria on All Alerts screen:
#    | field                  | value                  |
#    | Created Between (From) | 01/01/2018             |
#    | Alert Source           | Real Time              |
#    | Type/Sub-Type          | Filtering Transactions |
#    | Organization Unit      | <Org Unit>             |
#    | Check Reason           | <Check Reason>         |
#    | Active/Inactive        | Active                 |
#    | Status                 | <Status Before>        |
#    | Message ID             | <Message ID>           |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I open the first not locked not confirmed alert from the search results list on All Alerts screen
#    And I provide outcome "<Outcome>" for all matches
#    And I confirm the review if the alert is in the Review Requested status on the WLM SEPA RT Alert Details screen
#    And I perform the "Release" key action on the WLM SEPA RT Alert Details screen
#    Then I assert that following options are displayed on the EIM Action Comment screen
#    | Stay on this alert |
#    | Get next alert     |
#    When I add a comment and select the Stay on this alert option on the EIM Action Comment screen
#    Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
#    When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
#    Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
#    | Action  | From Status     | To Status      | Reason  |
#    | Release | <Status Before> | <Status After> | Release |
#    And I am on Main Menu
#    And I log out
#
#    Examples:
#    | User Role                    | Status Before       | Status After | Org Unit           | Outcome                     | Message ID | Check Reason        | Match Type | 4-eyes |
#    | L1 TSS Investigator NO group | L1 Review Requested | L1 Released  | Nordea Bank Norway | NSI - Vessel not Individual |            | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#
#    @SWIFT_MX
#    @EBE000320-5468
#    Examples:
#    | User Role                    | Status Before       | Status After | Org Unit           | Outcome                     | Message ID       | Check Reason        | Match Type | 4-eyes |
#    | L1 TSS Investigator NO group | L1 Review Requested | L1 Released  | Nordea Bank Norway | NSI - Vessel not Individual | %SWIFT_MX_L1-RR% | tss_sanc_loc_n_name | Sanctions  | On     |
#
#
#    @20-33
#    @WLM
#    @Sepa
#    @Permissions
#    @TssLevel2
#    @Workflows
#    @Positive
#    @ActionRelease
#    @ChangingStatus
#    @EBE000320-1823
#    @EBE000320-1618
#    @EBE000320-2269
#    Scenario Outline: 20-33 Verify that a user with the <User Role> role can perform the Release action on level 2 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Watch List Manager"
#    And I provide and submit a search criteria on All Alerts screen:
#    | field                  | value                  |
#    | Created Between (From) | 01/01/2018             |
#    | Alert Source           | Real Time              |
#    | Type/Sub-Type          | Filtering Transactions |
#    | Organization Unit      | <Org Unit>             |
#    | Check Reason           | <Check Reason>         |
#    | Active/Inactive        | Active                 |
#    | Status                 | <Status Before>        |
#    | Message ID             | <Message ID>           |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I open the first not locked not confirmed alert from the search results list on All Alerts screen
#    And I provide outcome "<Outcome>" for all matches
#    And I confirm the review if the alert is in the Review Requested status on the WLM SEPA RT Alert Details screen
#    And I perform the "Release" key action on the WLM SEPA RT Alert Details screen
#    Then I assert that following options are displayed on the EIM Action Comment screen
#    | Stay on this alert |
#    | Get next alert     |
#    When I add a comment and select the Stay on this alert option on the EIM Action Comment screen
#    Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
#    When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
#    Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
#    | Action  | From Status     | To Status      | Reason  |
#    | Release | <Status Before> | <Status After> | Release |
#    And I am on Main Menu
#    And I log out
#
#    Examples:
#    | User Role                    | Status Before           | Status After | Org Unit           | Outcome                     | Message ID | Check Reason        | Match Type | 4-eyes |
#    | L2 TSS Investigator NO group | L2 Review Requested     | L2 Released  | Nordea Bank Norway | Pass - Permissible Sectoral |            | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#
#    @SWIFT_MX
#    @EBE000320-5468
#    Examples:
#    | User Role                    | Status Before           | Status After | Org Unit           | Outcome                     | Message ID       | Check Reason        | Match Type | 4-eyes |
#    | L2 TSS Investigator NO group | L2 Review Requested     | L2 Released  | Nordea Bank Norway | Pass - Permissible Sectoral | %SWIFT_MX_L2-RR% | tss_sanc_loc_n_name | Sanctions  | On     |
#
#    @20-34
#    @WLM
#    @Sepa
#    @Permissions
#    @TssLevel3
#    @Workflows
#    @Positive
#    @ActionRelease
#    @ChangingStatus
#    @EBE000320-1823
#    @EBE000320-1619
#    @EBE000320-2269
#    Scenario Outline: 20-34 Verify that a user with the <User Role> role can perform the Release action on level 3 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Watch List Manager"
#    And I provide and submit a search criteria on All Alerts screen:
#    | field                  | value                  |
#    | Created Between (From) | 01/01/2018             |
#    | Alert Source           | Real Time              |
#    | Type/Sub-Type          | Filtering Transactions |
#    | Organization Unit      | <Org Unit>             |
#    | Check Reason           | <Check Reason>         |
#    | Active/Inactive        | Active                 |
#    | Status                 | <Status Before>        |
#    | Message ID             | <Message ID>           |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I open the first not locked not confirmed alert from the search results list on All Alerts screen
#    And I provide outcome "<Outcome>" for all matches
#    And I confirm the review if the alert is in the Review Requested status on the WLM SEPA RT Alert Details screen
#    And I perform the "Release" key action on the WLM SEPA RT Alert Details screen
#    Then I assert that following options are not displayed on the EIM Action Comment screen
#    | Stay on this alert |
#    | Get next alert     |
#    When I add a comment and save changes on the EIM Action Comment screen
#    Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
#    When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
#    Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
#    | Action  | From Status     | To Status      | Reason  |
#    | Release | <Status Before> | <Status After> | Release |
#    And I am on Main Menu
#    And I log out
#
#    Examples:
#    | User Role                             | Status Before           | Status After | Org Unit           | Outcome                          | Message ID | Check Reason        | Match Type | 4-eyes |
#    | L3 TSS Sanction Investigator NO group | L3 Review Requested     | L3 Released  | Nordea Bank Norway | Sanctions: Pass - False Positive |            | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#    | L3 TSS Fraud Investigator NO group    | L3 Review Requested     | L3 Released  | Nordea Bank Norway | Fraud: Pass - False Positive     |            | tss_g_fraud_iban    | Fraud      | On     |
#
#    @SWIFT_MX
#    @EBE000320-5468
#    Examples:
#    | User Role                             | Status Before           | Status After | Org Unit           | Outcome                          | Message ID       | Check Reason        | Match Type | 4-eyes |
#    | L3 TSS Sanction Investigator NO group | L3 Review Requested     | L3 Released  | Nordea Bank Norway | Sanctions: Pass - False Positive | %SWIFT_MX_L3-RR% | tss_sanc_loc_n_name | Sanctions  | On     |
#    | L3 TSS Fraud Investigator NO group    | L3 Review Requested     | L3 Released  | Nordea Bank Norway | Fraud: Pass - False Positive     | %SWIFT_MX_L3-RR% | tss_l_fraud_iban    | Fraud      | On     |
#
#    @20-35
#    @WLM
#    @Sepa
#    @Permissions
#    @TssLevel2
#    @Workflows
#    @Positive
#    @ActionRequestTransactionInformation
#    @ChangingStatus
#    @EBE000320-1823
#    @EBE000320-1618
#    @EBE000320-2269
#    Scenario Outline: 20-35 Verify that a user with the <User Role> role can perform the Request Transaction Information action on level 2 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Watch List Manager"
#    And I provide and submit a search criteria on All Alerts screen:
#    | field                  | value                  |
#    | Created Between (From) | 01/01/2018             |
#    | Alert Source           | Real Time              |
#    | Type/Sub-Type          | Filtering Transactions |
#    | Organization Unit      | <Org Unit>             |
#    | Check Reason           | <Check Reason>         |
#    | Active/Inactive        | Active                 |
#    | Status                 | <Status Before>        |
#    | Message ID             | <Message ID>           |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I open the first not locked not confirmed alert from the search results list on All Alerts screen
#    And I provide outcome "<Outcome>" for all matches
#    And I perform the "Request Transaction Information" key action on the WLM SEPA RT Alert Details screen
#    Then I assert that following options are displayed on the EIM Action Comment screen
#    | Stay on this alert |
#    | Get next alert     |
#    When I add a comment and select the Stay on this alert and Don't Send Email options on the EIM Action Comment screen
#    Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
#    When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
#    Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
#    | Action                          | From Status     | To Status      | Reason                           |
#    | Request Transaction Information | <Status Before> | <Status After> | Transaction Information Required |
#    And I am on Main Menu
#    And I log out
#
#    Examples:
#    | User Role                    | Status Before           | Status After            | Outcome             | Org Unit           | Message ID | Check Reason        | Match Type | 4-eyes |
#    | L2 TSS Investigator NO group | L2 Pending              | L2 Awaiting Information | Request Information | Nordea Bank Norway |            | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#    | L2 TSS Investigator NO group | L2 Review Requested     | L2 Awaiting Information | Request Information | Nordea Bank Norway |            | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#    | L2 TSS Investigator NO group | L2 Information Received | L2 Awaiting Information | Request Information | Nordea Bank Norway |            | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#    | L2 TSS Trainee NO group      | L2 Pending              | L2 Awaiting Information | Request Information | Nordea Bank Norway |            | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#    | L2 TSS Trainee NO group      | L2 Information Received | L2 Awaiting Information | Request Information | Nordea Bank Norway |            | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#
#    @SWIFT_MX
#    @EBE000320-5468
#    Examples:
#    | User Role                    | Status Before           | Status After            | Outcome             | Org Unit           | Message ID       | Check Reason        | Match Type | 4-eyes |
#    | L2 TSS Investigator NO group | L2 Pending              | L2 Awaiting Information | Request Information | Nordea Bank Norway | %SWIFT_MX_L2-P%  | tss_sanc_loc_n_name | Sanctions  | On     |
#    | L2 TSS Investigator NO group | L2 Review Requested     | L2 Awaiting Information | Request Information | Nordea Bank Norway | %SWIFT_MX_L2-RR% | tss_sanc_loc_n_name | Sanctions  | On     |
#    | L2 TSS Investigator NO group | L2 Information Received | L2 Awaiting Information | Request Information | Nordea Bank Norway | %SWIFT_MX_L2-IR% | tss_sanc_loc_n_name | Sanctions  | On     |
#    | L2 TSS Trainee NO group      | L2 Pending              | L2 Awaiting Information | Request Information | Nordea Bank Norway | %SWIFT_MX_L2-P%  | tss_sanc_loc_n_name | Sanctions  | On     |
#    | L2 TSS Trainee NO group      | L2 Information Received | L2 Awaiting Information | Request Information | Nordea Bank Norway | %SWIFT_MX_L2-IR% | tss_sanc_loc_n_name | Sanctions  | On     |
#
#    @20-36
#    @WLM
#    @Sepa
#    @Permissions
#    @TssLevel3
#    @Workflows
#    @Positive
#    @ActionRequestTransactionInformation
#    @ChangingStatus
#    @EBE000320-1823
#    @EBE000320-1619
#    @EBE000320-2269
#    Scenario Outline: 20-36 Verify that a user with the <User Role> role can perform the Request Transaction Information action on level 3 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Watch List Manager"
#    And I provide and submit a search criteria on All Alerts screen:
#    | field                  | value                  |
#    | Created Between (From) | 01/01/2018             |
#    | Alert Source           | Real Time              |
#    | Type/Sub-Type          | Filtering Transactions |
#    | Organization Unit      | <Org Unit>             |
#    | Check Reason           | <Check Reason>         |
#    | Active/Inactive        | Active                 |
#    | Status                 | <Status Before>        |
#    | Message ID             | <Message ID>           |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I open the first not locked not confirmed alert from the search results list on All Alerts screen
#    And I provide outcome "<Outcome>" for all matches
#    And I perform the "Request Transaction Information" key action on the WLM SEPA RT Alert Details screen
#    Then I assert that following options are not displayed on the EIM Action Comment screen
#    | Stay on this alert |
#    | Get next alert     |
#    And I assert that following options are displayed on the EIM Action Comment screen
#    | Send Email       |
#    | Don't Send Email |
#    When I add a comment and select the Don't Send Email option on the EIM Action Comment screen
#    Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
#    When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
#    Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
#    | Action                          | From Status     | To Status      | Reason                           |
#    | Request Transaction Information | <Status Before> | <Status After> | Transaction Information Required |
#    And I am on Main Menu
#    And I log out
#
#    Examples:
#    | User Role                             | Status Before           | Status After            | Org Unit           | Outcome             | Message ID | Check Reason        | Match Type | 4-eyes |
#    | L3 TSS Sanction Investigator NO group | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information |            | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#    | L3 TSS Sanction Investigator NO group | L3 Review Requested     | L3 Awaiting Information | Nordea Bank Norway | Request Information |            | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#    | L3 TSS Sanction Investigator NO group | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information |            | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#    | L3 TSS Sanction Investigator NO group | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information |            | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#    | L3 TSS Fraud Investigator NO group    | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information |            | tss_g_fraud_iban    | Fraud      | On     |
#    | L3 TSS Fraud Investigator NO group    | L3 Review Requested     | L3 Awaiting Information | Nordea Bank Norway | Request Information |            | tss_g_fraud_iban    | Fraud      | On     |
#    | L3 TSS Fraud Investigator NO group    | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information |            | tss_g_fraud_iban    | Fraud      | On     |
#    | L3 TSS Fraud Investigator NO group    | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information |            | tss_g_fraud_iban    | Fraud      | On     |
#    | L3 TSS Sanction Trainee NO group      | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information |            | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#    | L3 TSS Sanction Trainee NO group      | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information |            | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#    | L3 TSS Sanction Trainee NO group      | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information |            | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#    | L3 TSS Fraud Trainee NO group         | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information |            | tss_g_fraud_iban    | Fraud      | On     |
#    | L3 TSS Fraud Trainee NO group         | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information |            | tss_g_fraud_iban    | Fraud      | On     |
#    | L3 TSS Fraud Trainee NO group         | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information |            | tss_g_fraud_iban    | Fraud      | On     |
#
#    @SWIFT_MX
#    @EBE000320-5468
#    Examples:
#    | User Role                             | Status Before           | Status After            | Org Unit           | Outcome             | Message ID       | Check Reason        | Match Type | 4-eyes |
#    | L3 TSS Sanction Investigator NO group | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information | %SWIFT_MX_L3-P%  | tss_sanc_loc_n_name | Sanctions  | On     |
#    | L3 TSS Sanction Investigator NO group | L3 Review Requested     | L3 Awaiting Information | Nordea Bank Norway | Request Information | %SWIFT_MX_L3-RR% | tss_sanc_loc_n_name | Sanctions  | On     |
#    | L3 TSS Sanction Investigator NO group | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information | %SWIFT_MX_L3-AR% | tss_sanc_loc_n_name | Sanctions  | On     |
#    | L3 TSS Sanction Investigator NO group | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information | %SWIFT_MX_L3-IR% | tss_sanc_loc_n_name | Sanctions  | On     |
#    | L3 TSS Fraud Investigator NO group    | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information | %SWIFT_MX_L3-P%  | tss_l_fraud_iban    | Fraud      | On     |
#    | L3 TSS Fraud Investigator NO group    | L3 Review Requested     | L3 Awaiting Information | Nordea Bank Norway | Request Information | %SWIFT_MX_L3-RR% | tss_l_fraud_iban    | Fraud      | On     |
#    | L3 TSS Fraud Investigator NO group    | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information | %SWIFT_MX_L3-AR% | tss_l_fraud_iban    | Fraud      | On     |
#    | L3 TSS Fraud Investigator NO group    | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information | %SWIFT_MX_L3-IR% | tss_l_fraud_iban    | Fraud      | On     |
#    | L3 TSS Sanction Trainee NO group      | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information | %SWIFT_MX_L3-P%  | tss_sanc_loc_n_name | Sanctions  | On     |
#    | L3 TSS Sanction Trainee NO group      | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information | %SWIFT_MX_L3-AR% | tss_sanc_loc_n_name | Sanctions  | On     |
#    | L3 TSS Sanction Trainee NO group      | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information | %SWIFT_MX_L3-IR% | tss_sanc_loc_n_name | Sanctions  | On     |
#    | L3 TSS Fraud Trainee NO group         | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information | %SWIFT_MX_L3-P%  | tss_l_fraud_iban    | Fraud      | On     |
#    | L3 TSS Fraud Trainee NO group         | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information | %SWIFT_MX_L3-AR% | tss_l_fraud_iban    | Fraud      | On     |
#    | L3 TSS Fraud Trainee NO group         | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information | %SWIFT_MX_L3-IR% | tss_l_fraud_iban    | Fraud      | On     |
#
#    @20-37
#    @WLM
#    @Sepa
#    @Permissions
#    @TssLevel2
#    @Workflows
#    @Positive
#    @ActionInfoReceived
#    @ChangingStatus
#    @EBE000320-1823
#    @EBE000320-1618
#    @EBE000320-2269
#    Scenario Outline: 20-37 Verify that a user with the <User Role> role can perform the Info Received action on level 2 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Watch List Manager"
#    And I provide and submit a search criteria on All Alerts screen:
#    | field                  | value                  |
#    | Created Between (From) | 01/01/2018             |
#    | Alert Source           | Real Time              |
#    | Type/Sub-Type          | Filtering Transactions |
#    | Organization Unit      | <Org Unit>             |
#    | Check Reason           | <Check Reason>         |
#    | Active/Inactive        | Active                 |
#    | Status                 | <Status Before>        |
#    | Message ID             | <Message ID>           |
#    And I open the first not locked not confirmed alert from the search results list on All Alerts screen
#    And I perform the "Info Received" key action on the WLM SEPA RT Alert Details screen
#    And I add a comment and save changes on the EIM Action Comment screen
#    Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
#    When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
#    Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
#    | Action        | From Status     | To Status      | Reason        |
#    | Info Received | <Status Before> | <Status After> | Info Received |
#    And I am on Main Menu
#    And I log out
#
#    Examples:
#    | User Role                    | Status Before           | Status After            | Org Unit           | Message ID | Check Reason        | Match Type | 4-eyes |
#    | L2 TSS Investigator NO group | L2 Awaiting Information | L2 Information Received | Nordea Bank Norway |            | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#    | L2 TSS Trainee NO group      | L2 Awaiting Information | L2 Information Received | Nordea Bank Norway |            | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#
#    @SWIFT_MX
#    @EBE000320-5468
#    Examples:
#    | User Role                    | Status Before           | Status After            | Org Unit           | Message ID       | Check Reason        | Match Type | 4-eyes |
#    | L2 TSS Investigator NO group | L2 Awaiting Information | L2 Information Received | Nordea Bank Norway | %SWIFT_MX_L2-AI% | tss_sanc_loc_n_name | Sanctions  | On     |
#    | L2 TSS Trainee NO group      | L2 Awaiting Information | L2 Information Received | Nordea Bank Norway | %SWIFT_MX_L2-AI% | tss_sanc_loc_n_name | Sanctions  | On     |
#
#    @20-38
#    @WLM
#    @Sepa
#    @Permissions
#    @TssLevel3
#    @Workflows
#    @Positive
#    @ActionInfoReceived
#    @ChangingStatus
#    @EBE000320-1823
#    @EBE000320-1619
#    @EBE000320-2269
#    Scenario Outline: 20-38 Verify that a user with the <User Role> role can perform the Info Received action on level 3 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Watch List Manager"
#    And I provide and submit a search criteria on All Alerts screen:
#    | field                  | value                  |
#    | Created Between (From) | 01/01/2018             |
#    | Alert Source           | Real Time              |
#    | Type/Sub-Type          | Filtering Transactions |
#    | Organization Unit      | <Org Unit>             |
#    | Check Reason           | <Check Reason>         |
#    | Active/Inactive        | Active                 |
#    | Status                 | <Status Before>        |
#    | Message ID             | <Message ID>           |
#    And I open the first not locked not confirmed alert from the search results list on All Alerts screen
#    And I perform the "Info Received" key action on the WLM SEPA RT Alert Details screen
#    Then I assert that following options are not displayed on the EIM Action Comment screen
#    | Stay on this alert |
#    | Get next alert     |
#    When I add a comment and save changes on the EIM Action Comment screen
#    Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
#    When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
#    Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
#    | Action        | From Status     | To Status      | Reason        |
#    | Info Received | <Status Before> | <Status After> | Info Received |
#    And I am on Main Menu
#    And I log out
#
#    Examples:
#    | User Role                             | Status Before           | Status After            | Org Unit           | Message ID | Check Reason        | Match Type | 4-eyes |
#    | L3 TSS Sanction Investigator NO group | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway |            | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#    | L3 TSS Sanction Investigator NO group | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway |            | tss_g_fraud_iban    | Fraud      | On     |
#    | L3 TSS Fraud Investigator NO group    | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway |            | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#    | L3 TSS Fraud Investigator NO group    | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway |            | tss_g_fraud_iban    | Fraud      | On     |
#    | L3 TSS Sanction Trainee NO group      | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway |            | tss_g_sanc_ent_bic6 | Sanctions  | On     |
#    | L3 TSS Fraud Trainee NO group         | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway |            | tss_g_fraud_iban    | Fraud      | On     |
#
#    @SWIFT_MX
#    @EBE000320-5468
#    Examples:
#    | User Role                             | Status Before           | Status After            | Org Unit           | Message ID       | Check Reason        | Match Type | 4-eyes |
#    | L3 TSS Sanction Investigator NO group | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | %SWIFT_MX_L3-AI% | tss_sanc_loc_n_name | Sanctions  | On     |
#    | L3 TSS Sanction Investigator NO group | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | %SWIFT_MX_L3-AI% | tss_l_fraud_iban    | Fraud      | On     |
#    | L3 TSS Fraud Investigator NO group    | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | %SWIFT_MX_L3-AI% | tss_sanc_loc_n_name | Sanctions  | On     |
#    | L3 TSS Fraud Investigator NO group    | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | %SWIFT_MX_L3-AI% | tss_l_fraud_iban    | Fraud      | On     |
#    | L3 TSS Sanction Trainee NO group      | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | %SWIFT_MX_L3-AI% | tss_sanc_loc_n_name | Sanctions  | On     |
#    | L3 TSS Fraud Trainee NO group         | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | %SWIFT_MX_L3-AI% | tss_l_fraud_iban    | Fraud      | On     |
#
#    @20-39
#    @WLM
#    @Sepa
#    @Permissions
#    @TssLevel3
#    @Workflows
#    @Positive
#    @ActionRequestAdvice
#    @ChangingStatus
#    @EBE000320-1823
#    @EBE000320-1619
#    @EBE000320-2269
#    Scenario Outline: 20-39 Verify that a user with the <User Role> role can perform the Request Advice action on level 3 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Watch List Manager"
#    And I provide and submit a search criteria on All Alerts screen:
#    | field                  | value                  |
#    | Created Between (From) | 01/01/2018             |
#    | Alert Source           | Real Time              |
#    | Type/Sub-Type          | Filtering Transactions |
#    | Organization Unit      | <Org Unit>             |
#    | Check Reason           | <Check Reason>         |
#    | Active/Inactive        | Active                 |
#    | Status                 | <Status Before>        |
#    | Message ID             | <Message ID>           |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I open the first not locked not confirmed alert from the search results list on All Alerts screen
#    And I provide outcome "<Outcome>" for all matches
#    And I perform the "Request Advice" key action on the WLM SEPA RT Alert Details screen
#    Then I assert that following options are not displayed on the EIM Action Comment screen
#    | Stay on this alert |
#    | Get next alert     |
#    When I add a comment and select the Don't Send Email option on the EIM Action Comment screen
#    Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
#    When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
#    Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
#    | Action         | From Status     | To Status      | Reason          |
#    | Request Advice | <Status Before> | <Status After> | Advice Required |
#    And I am on Main Menu
#    And I log out
#
#    Examples:
#    | User Role                             | Status Before           | Status After       | Outcome        | Message ID | Check Reason        | Org Unit           | Match Type | 4-eyes |
#    | L3 TSS Sanction Investigator NO group | L3 Pending              | L3 Awaiting Advice | Request Advice |            | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | On     |
#    | L3 TSS Sanction Investigator NO group | L3 Review Requested     | L3 Awaiting Advice | Request Advice |            | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | On     |
#    | L3 TSS Sanction Investigator NO group | L3 Awaiting Information | L3 Awaiting Advice | Request Advice |            | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | On     |
#    | L3 TSS Sanction Investigator NO group | L3 Advice Received      | L3 Awaiting Advice | Request Advice |            | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | On     |
#    | L3 TSS Sanction Investigator NO group | L3 Information Received | L3 Awaiting Advice | Request Advice |            | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | On     |
#    | L3 TSS Fraud Investigator NO group    | L3 Pending              | L3 Awaiting Advice | Request Advice |            | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | On     |
#    | L3 TSS Fraud Investigator NO group    | L3 Review Requested     | L3 Awaiting Advice | Request Advice |            | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | On     |     | L3 TSS Fraud Investigator NO group    | L3 Awaiting Information | L3 Awaiting Advice | Request Advice |            | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | On     |
#    | L3 TSS Fraud Investigator NO group    | L3 Advice Received      | L3 Awaiting Advice | Request Advice |            | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | On     |
#    | L3 TSS Fraud Investigator NO group    | L3 Information Received | L3 Awaiting Advice | Request Advice |            | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | On     |     | L3 TSS Sanction Trainee NO group      | L3 Pending              | L3 Awaiting Advice | Request Advice |            | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | On     |
#    | L3 TSS Sanction Trainee NO group      | L3 Awaiting Information | L3 Awaiting Advice | Request Advice |            | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | On     |
#    | L3 TSS Sanction Trainee NO group      | L3 Advice Received      | L3 Awaiting Advice | Request Advice |            | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | On     |
#    | L3 TSS Sanction Trainee NO group      | L3 Information Received | L3 Awaiting Advice | Request Advice |            | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | On     |
#    | L3 TSS Fraud Trainee NO group         | L3 Pending              | L3 Awaiting Advice | Request Advice |            | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | On     |
#    | L3 TSS Fraud Trainee NO group         | L3 Awaiting Information | L3 Awaiting Advice | Request Advice |            | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | On     |
#    | L3 TSS Fraud Trainee NO group         | L3 Advice Received      | L3 Awaiting Advice | Request Advice |            | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | On     |
#    | L3 TSS Fraud Trainee NO group         | L3 Information Received | L3 Awaiting Advice | Request Advice |            | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | On     |
#
#    @SWIFT_MX
#    @EBE000320-5468
#    Examples:
#    | User Role                             | Status Before           | Status After       | Outcome        | Message ID       | Check Reason        | Org Unit           | Match Type | 4-eyes |
#    | L3 TSS Sanction Investigator NO group | L3 Pending              | L3 Awaiting Advice | Request Advice | %SWIFT_MX_L3-P%  | tss_sanc_loc_n_name | Nordea Bank Norway | Sanctions  | On     |
#    | L3 TSS Sanction Investigator NO group | L3 Review Requested     | L3 Awaiting Advice | Request Advice | %SWIFT_MX_L3-RR% | tss_sanc_loc_n_name | Nordea Bank Norway | Sanctions  | On     |
#    | L3 TSS Sanction Investigator NO group | L3 Awaiting Information | L3 Awaiting Advice | Request Advice | %SWIFT_MX_L3-AI% | tss_sanc_loc_n_name | Nordea Bank Norway | Sanctions  | On     |
#    | L3 TSS Sanction Investigator NO group | L3 Advice Received      | L3 Awaiting Advice | Request Advice | %SWIFT_MX_L3-AR% | tss_sanc_loc_n_name | Nordea Bank Norway | Sanctions  | On     |
#    | L3 TSS Sanction Investigator NO group | L3 Information Received | L3 Awaiting Advice | Request Advice | %SWIFT_MX_L3-IR% | tss_sanc_loc_n_name | Nordea Bank Norway | Sanctions  | On     |
#    | L3 TSS Fraud Investigator NO group    | L3 Pending              | L3 Awaiting Advice | Request Advice | %SWIFT_MX_L3-P%  | tss_l_fraud_iban    | Nordea Bank Norway | Fraud      | On     |
#    | L3 TSS Fraud Investigator NO group    | L3 Review Requested     | L3 Awaiting Advice | Request Advice | %SWIFT_MX_L3-RR% | tss_l_fraud_iban    | Nordea Bank Norway | Fraud      | On     |
#    | L3 TSS Fraud Investigator NO group    | L3 Awaiting Information | L3 Awaiting Advice | Request Advice | %SWIFT_MX_L3-AI% | tss_l_fraud_iban    | Nordea Bank Norway | Fraud      | On     |
#    | L3 TSS Fraud Investigator NO group    | L3 Advice Received      | L3 Awaiting Advice | Request Advice | %SWIFT_MX_L3-AR% | tss_l_fraud_iban    | Nordea Bank Norway | Fraud      | On     |
#    | L3 TSS Fraud Investigator NO group    | L3 Information Received | L3 Awaiting Advice | Request Advice | %SWIFT_MX_L3-IR% | tss_l_fraud_iban    | Nordea Bank Norway | Fraud      | On     |
#    | L3 TSS Sanction Trainee NO group      | L3 Pending              | L3 Awaiting Advice | Request Advice | %SWIFT_MX_L3-P%  | tss_sanc_loc_n_name | Nordea Bank Norway | Sanctions  | On     |
#    | L3 TSS Sanction Trainee NO group      | L3 Awaiting Information | L3 Awaiting Advice | Request Advice | %SWIFT_MX_L3-AI% | tss_sanc_loc_n_name | Nordea Bank Norway | Sanctions  | On     |
#    | L3 TSS Sanction Trainee NO group      | L3 Advice Received      | L3 Awaiting Advice | Request Advice | %SWIFT_MX_L3-AR% | tss_sanc_loc_n_name | Nordea Bank Norway | Sanctions  | On     |
#    | L3 TSS Sanction Trainee NO group      | L3 Information Received | L3 Awaiting Advice | Request Advice | %SWIFT_MX_L3-IR% | tss_sanc_loc_n_name | Nordea Bank Norway | Sanctions  | On     |
#    | L3 TSS Fraud Trainee NO group         | L3 Pending              | L3 Awaiting Advice | Request Advice | %SWIFT_MX_L3-P%  | tss_l_fraud_iban    | Nordea Bank Norway | Fraud      | On     |
#    | L3 TSS Fraud Trainee NO group         | L3 Awaiting Information | L3 Awaiting Advice | Request Advice | %SWIFT_MX_L3-AI% | tss_l_fraud_iban    | Nordea Bank Norway | Fraud      | On     |
#    | L3 TSS Fraud Trainee NO group         | L3 Advice Received      | L3 Awaiting Advice | Request Advice | %SWIFT_MX_L3-AR% | tss_l_fraud_iban    | Nordea Bank Norway | Fraud      | On     |
#    | L3 TSS Fraud Trainee NO group         | L3 Information Received | L3 Awaiting Advice | Request Advice | %SWIFT_MX_L3-IR% | tss_l_fraud_iban    | Nordea Bank Norway | Fraud      | On     |
#
#    @20-40
#    @WLM
#    @Sepa
#    @Permissions
#    @TssLevel3
#    @Workflows
#    @Positive
#    @ActionAdviceReceived
#    @ChangingStatus
#    @EBE000320-1823
#    @EBE000320-1619
#    @EBE000320-2269
#    Scenario Outline: 20-40 Verify that a user with the <User Role> role can perform the Advice Received action on level 3 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Watch List Manager"
#    And I provide and submit a search criteria on All Alerts screen:
#    | field                  | value                  |
#    | Created Between (From) | 01/01/2018             |
#    | Alert Source           | Real Time              |
#    | Type/Sub-Type          | Filtering Transactions |
#    | Organization Unit      | <Org Unit>             |
#    | Check Reason           | <Check Reason>         |
#    | Active/Inactive        | Active                 |
#    | Status                 | <Status Before>        |
#    | Message ID             | <Message ID>           |
#    And I open the first not locked not confirmed alert from the search results list on All Alerts screen
#    And I perform the "Advice Received" key action on the WLM SEPA RT Alert Details screen
#    Then I assert that following options are not displayed on the EIM Action Comment screen
#    | Stay on this alert |
#    | Get next alert     |
#    When I add a comment and save changes on the EIM Action Comment screen
#    Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
#    When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
#    Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
#    | Action          | From Status     | To Status      | Reason          |
#    | Advice Received | <Status Before> | <Status After> | Advice Received |
#    And I am on Main Menu
#    And I log out
#
#    Examples:
#    | User Role                             | Status Before      | Status After       | Message ID | Check Reason        | Org Unit           | Match Type | 4-eyes |
#    | L3 TSS Sanction Investigator NO group | L3 Awaiting Advice | L3 Advice Received |            | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | On     |
#    | L3 TSS Sanction Investigator NO group | L3 Awaiting Advice | L3 Advice Received |            | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | On     |
#    | L3 TSS Fraud Investigator NO group    | L3 Awaiting Advice | L3 Advice Received |            | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | On     |
#    | L3 TSS Fraud Investigator NO group    | L3 Awaiting Advice | L3 Advice Received |            | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | On     |
#    | L3 TSS Sanction Trainee NO group      | L3 Awaiting Advice | L3 Advice Received |            | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | On     |
#    | L3 TSS Fraud Trainee NO group         | L3 Awaiting Advice | L3 Advice Received |            | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | On     |
#
#    @SWIFT_MX
#    @EBE000320-5468
#    Examples:
#    | User Role                             | Status Before      | Status After       | Message ID       | Check Reason        | Org Unit           | Match Type | 4-eyes |
#    | L3 TSS Sanction Investigator NO group | L3 Awaiting Advice | L3 Advice Received | %SWIFT_MX_L3-AA% | tss_sanc_loc_n_name | Nordea Bank Norway | Sanctions  | On     |
#    | L3 TSS Sanction Investigator NO group | L3 Awaiting Advice | L3 Advice Received | %SWIFT_MX_L3-AA% | tss_l_fraud_iban    | Nordea Bank Norway | Fraud      | On     |
#    | L3 TSS Fraud Investigator NO group    | L3 Awaiting Advice | L3 Advice Received | %SWIFT_MX_L3-AA% | tss_sanc_loc_n_name | Nordea Bank Norway | Sanctions  | On     |
#    | L3 TSS Fraud Investigator NO group    | L3 Awaiting Advice | L3 Advice Received | %SWIFT_MX_L3-AA% | tss_l_fraud_iban    | Nordea Bank Norway | Fraud      | On     |
#    | L3 TSS Sanction Trainee NO group      | L3 Awaiting Advice | L3 Advice Received | %SWIFT_MX_L3-AA% | tss_sanc_loc_n_name | Nordea Bank Norway | Sanctions  | On     |
#    | L3 TSS Fraud Trainee NO group         | L3 Awaiting Advice | L3 Advice Received | %SWIFT_MX_L3-AA% | tss_l_fraud_iban    | Nordea Bank Norway | Fraud      | On     |
#
#    @20-41
#    @WLM
#    @Sepa
#    @Permissions
#    @TssLevel3
#    @Workflows
#    @Positive
#    @ActionCancel
#    @ChangingStatus
#    @EBE000320-1823
#    @EBE000320-1619
#    @EBE000320-2269
#    Scenario Outline: 20-41 Verify that a user with the <User Role> role can perform the Cancel action on level 3 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Watch List Manager"
#    And I provide and submit a search criteria on All Alerts screen:
#    | field                  | value                  |
#    | Created Between (From) | 01/01/2018             |
#    | Alert Source           | Real Time              |
#    | Type/Sub-Type          | Filtering Transactions |
#    | Organization Unit      | <Org Unit>             |
#    | Check Reason           | <Check Reason>         |
#    | Active/Inactive        | Active                 |
#    | Status                 | <Status Before>        |
#    | Message ID             | <Message ID>           |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I open the first not locked not confirmed alert from the search results list on All Alerts screen
#    And I provide outcome "<Outcome>" for all matches
#    And I confirm the review if the alert is in the Review Requested status on the WLM SEPA RT Alert Details screen
#    And I perform the "Cancel" key action on the WLM SEPA RT Alert Details screen
#    Then I assert that following options are not displayed on the EIM Action Comment screen
#    | Stay on this alert |
#    | Get next alert     |
#    When I add a comment and select the Stay on this alert option on the EIM Action Comment screen
#    Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
#    When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
#    Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
#    | Action | From Status     | To Status      | Reason |
#    | Cancel | <Status Before> | <Status After> | Cancel |
#    And I am on Main Menu
#    And I log out
#
#    Examples:
#    | User Role                             | Status Before           | Status After | Outcome                            | Message ID | Check Reason        | Org Unit           | Match Type | 4-eyes |
#    | L3 TSS Sanction Investigator NO group | L3 Review Requested     | L3 Cancelled | Sanctions: Cancel - Company Policy |            | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | On     |
#    | L3 TSS Fraud Investigator NO group    | L3 Review Requested     | L3 Cancelled | Fraud: Cancel - Fraud Concern      |            | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | On     |
#
#    @SWIFT_MX
#    @EBE000320-5468
#    Examples:
#    | User Role                             | Status Before           | Status After | Outcome                            | Message ID       | Check Reason        | Org Unit           | Match Type | 4-eyes |
#    | L3 TSS Sanction Investigator NO group | L3 Review Requested     | L3 Cancelled | Sanctions: Cancel - Company Policy | %SWIFT_MX_L3-RR% | tss_sanc_loc_n_name | Nordea Bank Norway | Sanctions  | On     |
#    | L3 TSS Fraud Investigator NO group    | L3 Review Requested     | L3 Cancelled | Fraud: Cancel - Fraud Concern      | %SWIFT_MX_L3-RR% | tss_l_fraud_iban    | Nordea Bank Norway | Fraud      | On     |
#
#    @20-42
#    @WLM
#    @Sepa
#    @Permissions
#    @TssLevel3
#    @Workflows
#    @Positive
#    @ActionFreeze
#    @ChangingStatus
#    @EBE000320-1823
#    @EBE000320-1619
#    @EBE000320-2269
#    Scenario Outline: 20-42 Verify that a user with the <User Role> role can perform the Freeze action on level 3 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Watch List Manager"
#    And I provide and submit a search criteria on All Alerts screen:
#    | field                  | value                  |
#    | Created Between (From) | 01/01/2018             |
#    | Alert Source           | Real Time              |
#    | Type/Sub-Type          | Filtering Transactions |
#    | Organization Unit      | <Org Unit>             |
#    | Check Reason           | <Check Reason>         |
#    | Active/Inactive        | Active                 |
#    | Status                 | <Status Before>        |
#    | Message ID             | <Message ID>           |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I open the first not locked not confirmed alert from the search results list on All Alerts screen
#    And I provide outcome "<Outcome>" for all matches
#    And I confirm the review if the alert is in the Review Requested status on the WLM SEPA RT Alert Details screen
#    And I perform the "Freeze" key action on the WLM SEPA RT Alert Details screen
#    Then I assert that following options are not displayed on the EIM Action Comment screen
#    | Stay on this alert |
#    | Get next alert     |
#    When I add a comment and select the Stay on this alert option on the EIM Action Comment screen
#    Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
#    When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
#    Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
#    | Action | From Status     | To Status      | Reason |
#    | Freeze | <Status Before> | <Status After> | Freeze |
#    And I am on Main Menu
#    And I log out
#
#    Examples:
#    | User Role                             | Status Before           | Status After | Outcome           | Message ID | Check Reason        | Org Unit           | Match Type | 4-eyes |
#    | L3 TSS Sanction Investigator NO group | L3 Review Requested     | L3 Frozen    | Sanctions: Freeze |            | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | On     |
#
#    @SWIFT_MX
#    @EBE000320-5468
#    Examples:
#    | User Role                             | Status Before           | Status After | Outcome           | Message ID       | Check Reason        | Org Unit           | Match Type | 4-eyes |
#    | L3 TSS Sanction Investigator NO group | L3 Review Requested     | L3 Frozen    | Sanctions: Freeze | %SWIFT_MX_L3-RR% | tss_sanc_loc_n_name | Nordea Bank Norway | Sanctions  | On     |
#
#    @20-43
#    @WLM
#    @Sepa
#    @Permissions
#    @TssLevel3
#    @Workflows
#    @Positive
#    @ActionSeize
#    @ChangingStatus
#    @EBE000320-1823
#    @EBE000320-1619
#    @EBE000320-2269
#    Scenario Outline: 20-43 Verify that a user with the <User Role> role can perform the Seize action on level 3 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Watch List Manager"
#    And I provide and submit a search criteria on All Alerts screen:
#    | field                  | value                  |
#    | Created Between (From) | 01/01/2018             |
#    | Alert Source           | Real Time              |
#    | Type/Sub-Type          | Filtering Transactions |
#    | Organization Unit      | <Org Unit>             |
#    | Check Reason           | <Check Reason>         |
#    | Active/Inactive        | Active                 |
#    | Status                 | <Status Before>        |
#    | Message ID             | <Message ID>           |
#    And I filter results by "Number of Matches From" column with "1" value
#    And I filter results by "Number of Matches To" column with "1" value
#    And I open the first not locked not confirmed alert from the search results list on All Alerts screen
#    And I provide outcome "<Outcome>" for all matches
#    And I confirm the review if the alert is in the Review Requested status on the WLM SEPA RT Alert Details screen
#    And I perform the "Seize" key action on the WLM SEPA RT Alert Details screen
#    Then I assert that following options are not displayed on the EIM Action Comment screen
#    | Stay on this alert |
#    | Get next alert     |
#    When I add a comment and select the Stay on this alert option on the EIM Action Comment screen
#    Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
#    When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
#    Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
#    | Action | From Status     | To Status      | Reason |
#    | Seize  | <Status Before> | <Status After> | Seize  |
#    And I am on Main Menu
#    And I log out
#
#    Examples:
#    | User Role                          | Status Before           | Status After | Org Unit           | Outcome      | Message ID | Check Reason     | Match Type | 4-eyes |
#    | L3 TSS Fraud Investigator NO group | L3 Review Requested     | L3 Seized    | Nordea Bank Norway | Fraud: Seize |            | tss_g_fraud_iban | Fraud      | On     |
#
#    @SWIFT_MX
#    @EBE000320-5468
#    Examples:
#    | User Role                          | Status Before           | Status After | Org Unit           | Outcome      | Message ID       | Check Reason     | Match Type | 4-eyes |
#    | L3 TSS Fraud Investigator NO group | L3 Review Requested     | L3 Seized    | Nordea Bank Norway | Fraud: Seize | %SWIFT_MX_L3-RR% | tss_l_fraud_iban | Fraud      | On     |
#
#    @20-44
#    @WLM
#    @Sepa
#    @Permissions
#    @TssLevel1
#    @Workflows
#    @Negative
#    @NotChangingStatus
#    @EBE000320-1823
#    @EBE000320-1617
#    Scenario Outline: 20-44 Verify that a user with the <User Role> role cannot perform the <Action> action from the <Status Before> status on level 1 (4-eyes: <4-eyes>)
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Watch List Manager"
#    And I provide and submit a search criteria on All Alerts screen:
#    | field                  | value                  |
#    | Created Between (From) | 01/01/2018             |
#    | Alert Source           | Real Time              |
#    | Type/Sub-Type          | Filtering Transactions |
#    | Organization Unit      | Nordea Bank Norway     |
#    | Check Reason           | <Check Reason>         |
#    | Active/Inactive        | Active                 |
#    | Status                 | <Status Before>        |
#    | Message ID             | <Message ID>           |
#    And I open the first not locked alert from the search results list on All Alerts screen
#    Then I assert that the "<Action>" action button is not available in the Key Actions section on the WLM SEPA RT Alert Details screen
#    And I am on Main Menu
#    And I log out
#
#    Examples:
#    | User Role                    | Action   | Status Before       | Message ID | Check Reason        | 4-eyes |
#    | L1 TSS Trainee NO group      | Escalate | L1 New              |            | tss_g_sanc_ent_bic6 | On     |
#    | L1 TSS Trainee NO group      | Escalate | L1 Review Requested |            | tss_g_sanc_ent_bic6 | On     |
#    | L1 TSS Trainee NO group      | Release  | L1 New              |            | tss_g_sanc_ent_bic6 | On     |
#    | L1 TSS Trainee NO group      | Release  | L1 Review Requested |            | tss_g_sanc_ent_bic6 | On     |
#    | L1 TSS Investigator NO group | Release  | L1 New              |            | tss_g_sanc_ent_bic6 | On     |
#
#    @SWIFT_MX
#    @EBE000320-5468
#    Examples:
#    | User Role                    | Action   | Status Before       | Message ID       | Check Reason        | 4-eyes |
#    | L1 TSS Trainee NO group      | Escalate | L1 New              | %SWIFT_MX_L1-N%  | tss_sanc_loc_n_name | On     |
#    | L1 TSS Trainee NO group      | Escalate | L1 Review Requested | %SWIFT_MX_L1-RR% | tss_sanc_loc_n_name | On     |
#    | L1 TSS Trainee NO group      | Release  | L1 New              | %SWIFT_MX_L1-N%  | tss_sanc_loc_n_name | On     |
#    | L1 TSS Trainee NO group      | Release  | L1 Review Requested | %SWIFT_MX_L1-RR% | tss_sanc_loc_n_name | On     |
#    | L1 TSS Investigator NO group | Release  | L1 New              | %SWIFT_MX_L1-N%  | tss_sanc_loc_n_name | On     |
#
#    @20-45
#    @WLM
#    @Sepa
#    @Permissions
#    @TssLevel2
#    @Workflows
#    @Negative
#    @NotChangingStatus
#    @EBE000320-1823
#    @EBE000320-1618
#    Scenario Outline: 20-45 Verify that a user with the <User Role> role cannot perform the <Action> action from the <Status Before> status on level 2 (4-eyes: <4-eyes>)
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Watch List Manager"
#    And I provide and submit a search criteria on All Alerts screen:
#    | field                  | value                  |
#    | Created Between (From) | 01/01/2018             |
#    | Alert Source           | Real Time              |
#    | Type/Sub-Type          | Filtering Transactions |
#    | Organization Unit      | Nordea Bank Norway     |
#    | Check Reason           | <Check Reason>         |
#    | Active/Inactive        | Active                 |
#    | Status                 | <Status Before>        |
#    | Message ID             | <Message ID>           |
#    And I open the first not locked alert from the search results list on All Alerts screen
#    Then I assert that the "<Action>" action button is not available in the Key Actions section on the WLM SEPA RT Alert Details screen
#    And I am on Main Menu
#    And I log out
#
#    Examples:
#    | User Role                    | Action   | Status Before           | Message ID | Check Reason        | 4-eyes |
#    | L2 TSS Trainee NO group      | Escalate | L2 Pending              |            | tss_g_sanc_ent_bic6 | On     |
#    | L2 TSS Trainee NO group      | Escalate | L2 Review Requested     |            | tss_g_sanc_ent_bic6 | On     |
#    | L2 TSS Trainee NO group      | Escalate | L2 Awaiting Information |            | tss_g_sanc_ent_bic6 | On     |
#    | L2 TSS Trainee NO group      | Escalate | L2 Information Received |            | tss_g_sanc_ent_bic6 | On     |
#    | L2 TSS Trainee NO group      | Release  | L2 Pending              |            | tss_g_sanc_ent_bic6 | On     |
#    | L2 TSS Trainee NO group      | Release  | L2 Review Requested     |            | tss_g_sanc_ent_bic6 | On     |
#    | L2 TSS Trainee NO group      | Release  | L2 Awaiting Information |            | tss_g_sanc_ent_bic6 | On     |
#    | L2 TSS Trainee NO group      | Release  | L2 Information Received |            | tss_g_sanc_ent_bic6 | On     |
#    | L2 TSS Investigator NO group | Release  | L2 Pending              |            | tss_g_sanc_ent_bic6 | On     |
#    | L2 TSS Investigator NO group | Release  | L2 Awaiting Information |            | tss_g_sanc_ent_bic6 | On     |
#    | L2 TSS Investigator NO group | Release  | L2 Information Received |            | tss_g_sanc_ent_bic6 | On     |
#
#    @SWIFT_MX
#    @EBE000320-5468
#    Examples:
#    | User Role                    | Action   | Status Before           | Message ID       | Check Reason        | 4-eyes |
#    | L2 TSS Trainee NO group      | Escalate | L2 Pending              | %SWIFT_MX_L2-P%  | tss_sanc_loc_n_name | On     |
#    | L2 TSS Trainee NO group      | Escalate | L2 Review Requested     | %SWIFT_MX_L2-RR% | tss_sanc_loc_n_name | On     |
#    | L2 TSS Trainee NO group      | Escalate | L2 Awaiting Information | %SWIFT_MX_L2-AI% | tss_sanc_loc_n_name | On     |
#    | L2 TSS Trainee NO group      | Escalate | L2 Information Received | %SWIFT_MX_L2-IR% | tss_sanc_loc_n_name | On     |
#    | L2 TSS Trainee NO group      | Release  | L2 Pending              | %SWIFT_MX_L2-P%  | tss_sanc_loc_n_name | On     |
#    | L2 TSS Trainee NO group      | Release  | L2 Review Requested     | %SWIFT_MX_L2-RR% | tss_sanc_loc_n_name | On     |
#    | L2 TSS Trainee NO group      | Release  | L2 Awaiting Information | %SWIFT_MX_L2-AI% | tss_sanc_loc_n_name | On     |
#    | L2 TSS Trainee NO group      | Release  | L2 Information Received | %SWIFT_MX_L2-IR% | tss_sanc_loc_n_name | On     |
#    | L2 TSS Investigator NO group | Release  | L2 Pending              | %SWIFT_MX_L2-P%  | tss_sanc_loc_n_name | On     |
#    | L2 TSS Investigator NO group | Release  | L2 Awaiting Information | %SWIFT_MX_L2-AI% | tss_sanc_loc_n_name | On     |
#    | L2 TSS Investigator NO group | Release  | L2 Information Received | %SWIFT_MX_L2-IR% | tss_sanc_loc_n_name | On     |
#
#    @20-46
#    @WLM
#    @Sepa
#    @Permissions
#    @TssLevel3
#    @Workflows
#    @Negative
#    @NotChangingStatus
#    @EBE000320-1823
#    @EBE000320-1619
#    Scenario Outline: 20-46 Verify that a user with the <User Role> role cannot perform the <Action> action from the <Status Before> status on level 3 (4-eyes: <4-eyes>)
#    When I log into NetReveal as "<User Role>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Watch List Manager"
#    And I provide and submit a search criteria on All Alerts screen:
#    | field                  | value                  |
#    | Created Between (From) | 01/01/2018             |
#    | Alert Source           | Real Time              |
#    | Type/Sub-Type          | Filtering Transactions |
#    | Organization Unit      | Nordea Bank Norway     |
#    | Check Reason           | <Check Reason>         |
#    | Active/Inactive        | Active                 |
#    | Status                 | <Status Before>        |
#    | Message ID             | <Message ID>           |
#    And I open the first not locked alert from the search results list on All Alerts screen
#    Then I assert that the "<Action>" action button is not available in the Key Actions section on the WLM SEPA RT Alert Details screen
#    And I am on Main Menu
#    And I log out
#
#    @EBE000320-1823
#    @EBE000320-1619
#    Examples:
#    | User Role                             | Action  | Status Before           | Message ID | Check Reason        | 4-eyes |
#    | L3 TSS Sanction Trainee NO group      | Release | L3 Pending              |            | tss_g_sanc_ent_bic6 | On     |
#    | L3 TSS Sanction Trainee NO group      | Release | L3 Review Requested     |            | tss_g_sanc_ent_bic6 | On     |
#    | L3 TSS Sanction Trainee NO group      | Release | L3 Awaiting Information |            | tss_g_sanc_ent_bic6 | On     |
#    | L3 TSS Sanction Trainee NO group      | Release | L3 Information Received |            | tss_g_sanc_ent_bic6 | On     |
#    | L3 TSS Sanction Trainee NO group      | Release | L3 Advice Received      |            | tss_g_sanc_ent_bic6 | On     |
#    | L3 TSS Sanction Trainee NO group      | Cancel  | L3 Pending              |            | tss_g_sanc_ent_bic6 | On     |
#    | L3 TSS Sanction Trainee NO group      | Cancel  | L3 Review Requested     |            | tss_g_sanc_ent_bic6 | On     |
#    | L3 TSS Sanction Trainee NO group      | Cancel  | L3 Awaiting Information |            | tss_g_sanc_ent_bic6 | On     |
#    | L3 TSS Sanction Trainee NO group      | Cancel  | L3 Information Received |            | tss_g_sanc_ent_bic6 | On     |
#    | L3 TSS Sanction Trainee NO group      | Cancel  | L3 Advice Received      |            | tss_g_sanc_ent_bic6 | On     |
#    | L3 TSS Sanction Trainee NO group      | Freeze  | L3 Pending              |            | tss_g_sanc_ent_bic6 | On     |
#    | L3 TSS Sanction Trainee NO group      | Freeze  | L3 Review Requested     |            | tss_g_sanc_ent_bic6 | On     |
#    | L3 TSS Sanction Trainee NO group      | Freeze  | L3 Awaiting Information |            | tss_g_sanc_ent_bic6 | On     |
#    | L3 TSS Sanction Trainee NO group      | Freeze  | L3 Information Received |            | tss_g_sanc_ent_bic6 | On     |
#    | L3 TSS Sanction Trainee NO group      | Freeze  | L3 Advice Received      |            | tss_g_sanc_ent_bic6 | On     |
#    | L3 TSS Fraud Trainee NO group         | Release | L3 Pending              |            | tss_g_fraud_iban    | On     |
#    | L3 TSS Fraud Trainee NO group         | Release | L3 Review Requested     |            | tss_g_fraud_iban    | On     |
#    | L3 TSS Fraud Trainee NO group         | Release | L3 Awaiting Information |            | tss_g_fraud_iban    | On     |
#    | L3 TSS Fraud Trainee NO group         | Release | L3 Information Received |            | tss_g_fraud_iban    | On     |
#    | L3 TSS Fraud Trainee NO group         | Release | L3 Advice Received      |            | tss_g_fraud_iban    | On     |
#    | L3 TSS Fraud Trainee NO group         | Cancel  | L3 Pending              |            | tss_g_fraud_iban    | On     |
#    | L3 TSS Fraud Trainee NO group         | Cancel  | L3 Review Requested     |            | tss_g_fraud_iban    | On     |
#    | L3 TSS Fraud Trainee NO group         | Cancel  | L3 Awaiting Information |            | tss_g_fraud_iban    | On     |
#    | L3 TSS Fraud Trainee NO group         | Cancel  | L3 Information Received |            | tss_g_fraud_iban    | On     |
#    | L3 TSS Fraud Trainee NO group         | Cancel  | L3 Advice Received      |            | tss_g_fraud_iban    | On     |
#    | L3 TSS Fraud Trainee NO group         | Seize   | L3 Pending              |            | tss_g_fraud_iban    | On     |
#    | L3 TSS Fraud Trainee NO group         | Seize   | L3 Review Requested     |            | tss_g_fraud_iban    | On     |
#    | L3 TSS Fraud Trainee NO group         | Seize   | L3 Awaiting Information |            | tss_g_fraud_iban    | On     |
#    | L3 TSS Fraud Trainee NO group         | Seize   | L3 Information Received |            | tss_g_fraud_iban    | On     |
#    | L3 TSS Fraud Trainee NO group         | Seize   | L3 Advice Received      |            | tss_g_fraud_iban    | On     |
#
#    | L3 TSS Sanction Investigator NO group | Release | L3 Pending              |            | tss_g_sanc_ent_bic6 | On     |
#    | L3 TSS Sanction Investigator NO group | Release | L3 Awaiting Information |            | tss_g_sanc_ent_bic6 | On     |
#    | L3 TSS Sanction Investigator NO group | Release | L3 Information Received |            | tss_g_sanc_ent_bic6 | On     |
#    | L3 TSS Sanction Investigator NO group | Release | L3 Advice Received      |            | tss_g_sanc_ent_bic6 | On     |
#    | L3 TSS Sanction Investigator NO group | Cancel  | L3 Pending              |            | tss_g_sanc_ent_bic6 | On     |
#    | L3 TSS Sanction Investigator NO group | Cancel  | L3 Awaiting Information |            | tss_g_sanc_ent_bic6 | On     |
#    | L3 TSS Sanction Investigator NO group | Cancel  | L3 Information Received |            | tss_g_sanc_ent_bic6 | On     |
#    | L3 TSS Sanction Investigator NO group | Cancel  | L3 Advice Received      |            | tss_g_sanc_ent_bic6 | On     |
#    | L3 TSS Sanction Investigator NO group | Freeze  | L3 Pending              |            | tss_g_sanc_ent_bic6 | On     |
#    | L3 TSS Sanction Investigator NO group | Freeze  | L3 Awaiting Information |            | tss_g_sanc_ent_bic6 | On     |
#    | L3 TSS Sanction Investigator NO group | Freeze  | L3 Information Received |            | tss_g_sanc_ent_bic6 | On     |
#    | L3 TSS Sanction Investigator NO group | Freeze  | L3 Advice Received      |            | tss_g_sanc_ent_bic6 | On     |
#    | L3 TSS Fraud Investigator NO group    | Release | L3 Pending              |            | tss_g_fraud_iban    | On     |
#    | L3 TSS Fraud Investigator NO group    | Release | L3 Awaiting Information |            | tss_g_fraud_iban    | On     |
#    | L3 TSS Fraud Investigator NO group    | Release | L3 Information Received |            | tss_g_fraud_iban    | On     |
#    | L3 TSS Fraud Investigator NO group    | Release | L3 Advice Received      |            | tss_g_fraud_iban    | On     |
#    | L3 TSS Fraud Investigator NO group    | Cancel  | L3 Pending              |            | tss_g_fraud_iban    | On     |
#    | L3 TSS Fraud Investigator NO group    | Cancel  | L3 Awaiting Information |            | tss_g_fraud_iban    | On     |
#    | L3 TSS Fraud Investigator NO group    | Cancel  | L3 Information Received |            | tss_g_fraud_iban    | On     |
#    | L3 TSS Fraud Investigator NO group    | Cancel  | L3 Advice Received      |            | tss_g_fraud_iban    | On     |
#    | L3 TSS Fraud Investigator NO group    | Seize   | L3 Pending              |            | tss_g_fraud_iban    | On     |
#    | L3 TSS Fraud Investigator NO group    | Seize   | L3 Awaiting Information |            | tss_g_fraud_iban    | On     |
#    | L3 TSS Fraud Investigator NO group    | Seize   | L3 Information Received |            | tss_g_fraud_iban    | On     |
#    | L3 TSS Fraud Investigator NO group    | Seize   | L3 Advice Received      |            | tss_g_fraud_iban    | On     |
#
#    @SWIFT_MX
#    @EBE000320-5468
#    Examples:
#    | User Role                             | Action  | Status Before           | Message ID       | Check Reason        | 4-eyes |
#    | L3 TSS Sanction Trainee NO group      | Release | L3 Pending              | %SWIFT_MX_L3-P%  | tss_sanc_loc_n_name | On     |
#    | L3 TSS Sanction Trainee NO group      | Release | L3 Review Requested     | %SWIFT_MX_L3-RR% | tss_sanc_loc_n_name | On     |
#    | L3 TSS Sanction Trainee NO group      | Release | L3 Awaiting Information | %SWIFT_MX_L3-AI% | tss_sanc_loc_n_name | On     |
#    | L3 TSS Sanction Trainee NO group      | Release | L3 Information Received | %SWIFT_MX_L3-IR% | tss_sanc_loc_n_name | On     |
#    | L3 TSS Sanction Trainee NO group      | Release | L3 Advice Received      | %SWIFT_MX_L3-AR% | tss_sanc_loc_n_name | On     |
#    | L3 TSS Sanction Trainee NO group      | Cancel  | L3 Pending              | %SWIFT_MX_L3-P%  | tss_sanc_loc_n_name | On     |
#    | L3 TSS Sanction Trainee NO group      | Cancel  | L3 Review Requested     | %SWIFT_MX_L3-RR% | tss_sanc_loc_n_name | On     |
#    | L3 TSS Sanction Trainee NO group      | Cancel  | L3 Awaiting Information | %SWIFT_MX_L3-AI% | tss_sanc_loc_n_name | On     |
#    | L3 TSS Sanction Trainee NO group      | Cancel  | L3 Information Received | %SWIFT_MX_L3-IR% | tss_sanc_loc_n_name | On     |
#    | L3 TSS Sanction Trainee NO group      | Cancel  | L3 Advice Received      | %SWIFT_MX_L3-AR% | tss_sanc_loc_n_name | On     |
#    | L3 TSS Sanction Trainee NO group      | Freeze  | L3 Pending              | %SWIFT_MX_L3-P%  | tss_sanc_loc_n_name | On     |
#    | L3 TSS Sanction Trainee NO group      | Freeze  | L3 Review Requested     | %SWIFT_MX_L3-RR% | tss_sanc_loc_n_name | On     |
#    | L3 TSS Sanction Trainee NO group      | Freeze  | L3 Awaiting Information | %SWIFT_MX_L3-AI% | tss_sanc_loc_n_name | On     |
#    | L3 TSS Sanction Trainee NO group      | Freeze  | L3 Information Received | %SWIFT_MX_L3-IR% | tss_sanc_loc_n_name | On     |
#    | L3 TSS Sanction Trainee NO group      | Freeze  | L3 Advice Received      | %SWIFT_MX_L3-AR% | tss_sanc_loc_n_name | On     |
#    | L3 TSS Fraud Trainee NO group         | Release | L3 Pending              | %SWIFT_MX_L3-P%  | tss_l_fraud_iban    | On     |
#    | L3 TSS Fraud Trainee NO group         | Release | L3 Review Requested     | %SWIFT_MX_L3-RR% | tss_l_fraud_iban    | On     |
#    | L3 TSS Fraud Trainee NO group         | Release | L3 Awaiting Information | %SWIFT_MX_L3-AI% | tss_l_fraud_iban    | On     |
#    | L3 TSS Fraud Trainee NO group         | Release | L3 Information Received | %SWIFT_MX_L3-IR% | tss_l_fraud_iban    | On     |
#    | L3 TSS Fraud Trainee NO group         | Release | L3 Advice Received      | %SWIFT_MX_L3-AR% | tss_l_fraud_iban    | On     |
#    | L3 TSS Fraud Trainee NO group         | Cancel  | L3 Pending              | %SWIFT_MX_L3-P%  | tss_l_fraud_iban    | On     |
#    | L3 TSS Fraud Trainee NO group         | Cancel  | L3 Review Requested     | %SWIFT_MX_L3-RR% | tss_l_fraud_iban    | On     |
#    | L3 TSS Fraud Trainee NO group         | Cancel  | L3 Awaiting Information | %SWIFT_MX_L3-AI% | tss_l_fraud_iban    | On     |
#    | L3 TSS Fraud Trainee NO group         | Cancel  | L3 Information Received | %SWIFT_MX_L3-IR% | tss_l_fraud_iban    | On     |
#    | L3 TSS Fraud Trainee NO group         | Cancel  | L3 Advice Received      | %SWIFT_MX_L3-AR% | tss_l_fraud_iban    | On     |
#    | L3 TSS Fraud Trainee NO group         | Seize   | L3 Pending              | %SWIFT_MX_L3-P%  | tss_l_fraud_iban    | On     |
#    | L3 TSS Fraud Trainee NO group         | Seize   | L3 Review Requested     | %SWIFT_MX_L3-RR% | tss_l_fraud_iban    | On     |
#    | L3 TSS Fraud Trainee NO group         | Seize   | L3 Awaiting Information | %SWIFT_MX_L3-AI% | tss_l_fraud_iban    | On     |
#    | L3 TSS Fraud Trainee NO group         | Seize   | L3 Information Received | %SWIFT_MX_L3-IR% | tss_l_fraud_iban    | On     |
#    | L3 TSS Fraud Trainee NO group         | Seize   | L3 Advice Received      | %SWIFT_MX_L3-AR% | tss_l_fraud_iban    | On     |
#
#    | L3 TSS Sanction Investigator NO group | Release | L3 Pending              | %SWIFT_MX_L3-P%  | tss_sanc_loc_n_name | On     |
#    | L3 TSS Sanction Investigator NO group | Release | L3 Awaiting Information | %SWIFT_MX_L3-AI% | tss_sanc_loc_n_name | On     |
#    | L3 TSS Sanction Investigator NO group | Release | L3 Information Received | %SWIFT_MX_L3-IR% | tss_sanc_loc_n_name | On     |
#    | L3 TSS Sanction Investigator NO group | Release | L3 Advice Received      | %SWIFT_MX_L3-AR% | tss_sanc_loc_n_name | On     |
#    | L3 TSS Sanction Investigator NO group | Cancel  | L3 Pending              | %SWIFT_MX_L3-P%  | tss_sanc_loc_n_name | On     |
#    | L3 TSS Sanction Investigator NO group | Cancel  | L3 Awaiting Information | %SWIFT_MX_L3-AI% | tss_sanc_loc_n_name | On     |
#    | L3 TSS Sanction Investigator NO group | Cancel  | L3 Information Received | %SWIFT_MX_L3-IR% | tss_sanc_loc_n_name | On     |
#    | L3 TSS Sanction Investigator NO group | Cancel  | L3 Advice Received      | %SWIFT_MX_L3-AR% | tss_sanc_loc_n_name | On     |
#    | L3 TSS Sanction Investigator NO group | Freeze  | L3 Pending              | %SWIFT_MX_L3-P%  | tss_sanc_loc_n_name | On     |
#    | L3 TSS Sanction Investigator NO group | Freeze  | L3 Awaiting Information | %SWIFT_MX_L3-AI% | tss_sanc_loc_n_name | On     |
#    | L3 TSS Sanction Investigator NO group | Freeze  | L3 Information Received | %SWIFT_MX_L3-IR% | tss_sanc_loc_n_name | On     |
#    | L3 TSS Sanction Investigator NO group | Freeze  | L3 Advice Received      | %SWIFT_MX_L3-AR% | tss_sanc_loc_n_name | On     |
#    | L3 TSS Fraud Investigator NO group    | Release | L3 Pending              | %SWIFT_MX_L3-P%  | tss_l_fraud_iban    | On     |
#    | L3 TSS Fraud Investigator NO group    | Release | L3 Awaiting Information | %SWIFT_MX_L3-AI% | tss_l_fraud_iban    | On     |
#    | L3 TSS Fraud Investigator NO group    | Release | L3 Information Received | %SWIFT_MX_L3-IR% | tss_l_fraud_iban    | On     |
#    | L3 TSS Fraud Investigator NO group    | Release | L3 Advice Received      | %SWIFT_MX_L3-AR% | tss_l_fraud_iban    | On     |
#    | L3 TSS Fraud Investigator NO group    | Cancel  | L3 Pending              | %SWIFT_MX_L3-P%  | tss_l_fraud_iban    | On     |
#    | L3 TSS Fraud Investigator NO group    | Cancel  | L3 Awaiting Information | %SWIFT_MX_L3-AI% | tss_l_fraud_iban    | On     |
#    | L3 TSS Fraud Investigator NO group    | Cancel  | L3 Information Received | %SWIFT_MX_L3-IR% | tss_l_fraud_iban    | On     |
#    | L3 TSS Fraud Investigator NO group    | Cancel  | L3 Advice Received      | %SWIFT_MX_L3-AR% | tss_l_fraud_iban    | On     |
#    | L3 TSS Fraud Investigator NO group    | Seize   | L3 Pending              | %SWIFT_MX_L3-P%  | tss_l_fraud_iban    | On     |
#    | L3 TSS Fraud Investigator NO group    | Seize   | L3 Awaiting Information | %SWIFT_MX_L3-AI% | tss_l_fraud_iban    | On     |
#    | L3 TSS Fraud Investigator NO group    | Seize   | L3 Information Received | %SWIFT_MX_L3-IR% | tss_l_fraud_iban    | On     |
#    | L3 TSS Fraud Investigator NO group    | Seize   | L3 Advice Received      | %SWIFT_MX_L3-AR% | tss_l_fraud_iban    | On     |
#
#    @20-115
#    @Functional
#    @Positive
#    @Workflows
#    @BasePlat
#    @Permissions
#    @WLM
#    @SWIFT
#    @ChangingStatus
#    Scenario Outline: 20-115 Verify that "<User>" user can perform "<Action>" action on WLM SWIFT <Source> Alert Details screen (<Status Before> -> <Status After>, match: <Match>, org unit: <Org Unit>, 4-eyes: <4-eyes>)
#    When I log into NetReveal as "<User>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Watch List Manager"
#    And I provide and submit a search criteria on All Alerts screen:
#    | field                  | value           |
#    | Created Between (From) | 01/01/2018      |
#    | Alert Source           | <Source>        |
#    | Message ID             | <Message ID>    |
#    | Organization Unit      | <Org Unit>      |
#    | Check Reason           | <Check Reason>  |
#    | Active/Inactive        | Active          |
#    | Status                 | <Status Before> |
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide outcome "<Outcome>" for all matches
#    And I perform the "<Action>" key action on the WLM SWIFT Alert Details screen
#    And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
#    Then I assert that the alert workflow status is "<Status After>" on the WLM SWIFT Alert Details screen
#    And I am on Main Menu
#    And I log out
#
#    @EBE000320-4315_ON
#    Examples:
#    | User                                  | Action         | Status Before           | Status After        | Org Unit           | Outcome                          | Check Reason        | Message ID | Source    | Match     | 4-eyes |
#    | L1 TSS Investigator NO group          | Escalate       | L1 New                  | L2 Pending          | Nordea Bank Norway | Escalate to L2                   | tss_g_sanc_ind_name | %L1-N%     | Real Time | Sanctions | On     |
#    | L1 TSS Investigator NO group          | Escalate       | L1 New                  | L2 Pending          | Nordea Bank Norway | Escalate to L2                   | tss_g_fraud_iban    | %L1-N%     | Real Time | Fraud     | On     |
#    | L1 TSS Investigator NO group          | Request Review | L1 New                  | L1 Review Requested | Nordea Bank Norway | NSI - Vessel not Individual      | tss_g_sanc_ind_name | %L1-N%     | Real Time | Sanctions | On     |
#    | L1 TSS Trainee NO group               | Request Review | L1 New                  | L1 Review Requested | Nordea Bank Norway | NSI - Vessel not Individual      | tss_g_sanc_ind_name | %L1-N%     | Real Time | Sanctions | On     |
#
#    | L2 TSS Investigator NO group          | Escalate       | L2 Pending              | L3 Pending          | Nordea Bank Norway | Escalate to L3                   | tss_g_sanc_ind_name | %L2-P%     | Real Time | Sanctions | On     |
#    | L2 TSS Investigator NO group          | Escalate       | L2 Pending              | L3 Pending          | Nordea Bank Norway | Escalate to L3                   | tss_g_fraud_iban    | %L2-P%     | Real Time | Fraud     | On     |
#    | L2 TSS Investigator NO group          | Escalate       | L2 Awaiting Information | L3 Pending          | Nordea Bank Norway | Escalate to L3                   | tss_g_sanc_ind_name | %L2-AI%    | Real Time | Sanctions | On     |
#    | L2 TSS Investigator NO group          | Escalate       | L2 Information Received | L3 Pending          | Nordea Bank Norway | Escalate to L3                   | tss_g_sanc_ind_name | %L2-IR%    | Real Time | Sanctions | On     |
#    | L2 TSS Investigator NO group          | Request Review | L2 Pending              | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral      | tss_g_sanc_ind_name | %L2-P%     | Real Time | Sanctions | On     |
#    | L2 TSS Investigator NO group          | Request Review | L2 Awaiting Information | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral      | tss_g_sanc_ind_name | %L2-AI%    | Real Time | Sanctions | On     |
#    | L2 TSS Investigator NO group          | Request Review | L2 Information Received | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral      | tss_g_sanc_ind_name | %L2-IR%    | Real Time | Sanctions | On     |
#    | L2 TSS Trainee NO group               | Request Review | L2 Pending              | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral      | tss_g_sanc_ind_name | %L2-P%     | Real Time | Sanctions | On     |
#    | L2 TSS Trainee NO group               | Request Review | L2 Awaiting Information | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral      | tss_g_sanc_ind_name | %L2-AI%    | Real Time | Sanctions | On     |
#    | L2 TSS Trainee NO group               | Request Review | L2 Information Received | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral      | tss_g_sanc_ind_name | %L2-IR%    | Real Time | Sanctions | On     |
#
#    | L3 TSS Sanction Investigator NO group | Request Review | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ind_name | %L3-P%     | Real Time | Sanctions | On     |
#    | L3 TSS Sanction Investigator NO group | Request Review | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Sanctions | On     |
#    | L3 TSS Sanction Investigator NO group | Request Review | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Sanctions | On     |
#    | L3 TSS Sanction Investigator NO group | Request Review | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Sanctions | On     |
#    | L3 TSS Fraud Investigator NO group    | Request Review | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | %L3-P%     | Real Time | Fraud     | On     |
#    | L3 TSS Fraud Investigator NO group    | Request Review | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | %L3-AI%    | Real Time | Fraud     | On     |
#    | L3 TSS Fraud Investigator NO group    | Request Review | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | %L3-AR%    | Real Time | Fraud     | On     |
#    | L3 TSS Fraud Investigator NO group    | Request Review | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | %L3-IR%    | Real Time | Fraud     | On     |
#    | L3 TSS Sanction Trainee NO group      | Request Review | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ind_name | %L3-P%     | Real Time | Sanctions | On     |
#    | L3 TSS Sanction Trainee NO group      | Request Review | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Sanctions | On     |
#    | L3 TSS Sanction Trainee NO group      | Request Review | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Sanctions | On     |
#    | L3 TSS Sanction Trainee NO group      | Request Review | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Sanctions | On     |
#    | L3 TSS Fraud Trainee NO group         | Request Review | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | %L3-P%     | Real Time | Fraud     | On     |
#    | L3 TSS Fraud Trainee NO group         | Request Review | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | %L3-AI%    | Real Time | Fraud     | On     |
#    | L3 TSS Fraud Trainee NO group         | Request Review | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | %L3-AR%    | Real Time | Fraud     | On     |
#    | L3 TSS Fraud Trainee NO group         | Request Review | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | tss_g_fraud_iban    | %L3-IR%    | Real Time | Fraud     | On     |
#
#
#    @20-116
#    @Functional
#    @Positive
#    @Workflows
#    @BasePlat
#    @Permissions
#    @WLM
#    @SWIFT
#    @ChangingStatus
#    Scenario Outline: 20-116 Verify that "<User>" user can perform "<Action>" action on WLM SWIFT <Source> Alert Details screen (<Status Before> -> <Status After>, match: <Match>, org unit: <Org Unit>, 4-eyes: <4-eyes>)
#    When I log into NetReveal as "<User>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Watch List Manager"
#    And I provide and submit a search criteria on All Alerts screen:
#    | field                  | value           |
#    | Created Between (From) | 01/01/2018      |
#    | Alert Source           | <Source>        |
#    | Message ID             | <Message ID>    |
#    | Organization Unit      | <Org Unit>      |
#    | Check Reason           | <Check Reason>  |
#    | Active/Inactive        | Active          |
#    | Status                 | <Status Before> |
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide outcome "<Outcome>" for all matches
#    And I confirm the review for all matches on the WLM SWIFT Alert Details screen
#    And I perform the "<Action>" key action on the WLM SWIFT Alert Details screen
#    And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
#    Then I assert that the alert workflow status is "<Status After>" on the WLM SWIFT Alert Details screen
#    And I am on Main Menu
#    And I log out
#
#    @EBE000320-4315_ON
#    Examples:
#    | User                                  | Action   | Status Before       | Status After | Org Unit           | Outcome                            | Check Reason        | Message ID | Source    | Match     | 4-eyes |
#    | L1 TSS Investigator NO group          | Escalate | L1 Review Requested | L2 Pending   | Nordea Bank Norway | Escalate to L2                     | tss_g_sanc_ind_name | %L1-RR%    | Real Time | Sanctions | On     |
#    | L1 TSS Investigator NO group          | Release  | L1 Review Requested | L1 Released  | Nordea Bank Norway | NSI - Vessel not Individual        | tss_g_sanc_ind_name | %L1-RR%    | Real Time | Sanctions | On     |
#
#    | L2 TSS Investigator NO group          | Escalate | L2 Review Requested | L3 Pending   | Nordea Bank Norway | Escalate to L3                     | tss_g_sanc_ind_name | %L2-RR%    | Real Time | Sanctions | On     |
#    | L2 TSS Investigator NO group          | Release  | L2 Review Requested | L2 Released  | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-RR%    | Real Time | Sanctions | On     |
#
#    | L3 TSS Sanction Investigator NO group | Cancel   | L3 Review Requested | L3 Cancelled | Nordea Bank Norway | Sanctions: Cancel - Company Policy | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Sanctions | On     |
#    | L3 TSS Fraud Investigator NO group    | Cancel   | L3 Review Requested | L3 Cancelled | Nordea Bank Norway | Fraud: Cancel - Fraud Concern      | tss_g_fraud_iban    | %L3-RR%    | Real Time | Fraud     | On     |
#    | L3 TSS Sanction Investigator NO group | Freeze   | L3 Review Requested | L3 Frozen    | Nordea Bank Norway | Sanctions: Freeze                  | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Sanctions | On     |
#    | L3 TSS Fraud Investigator NO group    | Seize    | L3 Review Requested | L3 Seized    | Nordea Bank Norway | Fraud: Seize                       | tss_g_fraud_iban    | %L3-RR%    | Real Time | Fraud     | On     |
#
#
#    @20-118
#    @Functional
#    @Positive
#    @Workflows
#    @BasePlat
#    @Permissions
#    @WLM
#    @SWIFT
#    @ChangingStatus
#    Scenario Outline: 20-118 Verify that "<User>" user can perform "<Action>" action on WLM SWIFT <Source> Alert Details screen (<Status Before> -> <Status After>, match: <Match>,org unit: <Org Unit>, 4-eyes: <4-eyes>)
#    When I log into NetReveal as "<User>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Watch List Manager"
#    And I provide and submit a search criteria on All Alerts screen:
#    | field                  | value           |
#    | Created Between (From) | 01/01/2018      |
#    | Alert Source           | <Source>        |
#    | Message ID             | <Message ID>    |
#    | Organization Unit      | <Org Unit>      |
#    | Check Reason           | <Check Reason>  |
#    | Active/Inactive        | Active          |
#    | Status                 | <Status Before> |
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide outcome "<Outcome>" for all matches
#    And I confirm the review for all matches on the WLM SWIFT Alert Details screen
#    And I perform the "<Action>" key action on the WLM SWIFT Alert Details screen
#    And I add a comment and save changes on the EIM Action Comment screen
#    Then I assert that the alert workflow status is "<Status After>" on the WLM SWIFT Alert Details screen
#    And I am on Main Menu
#    And I log out
#
#
#    @EBE000320-4315_ON
#    Examples:
#    | User                                  | Action  | Status Before       | Status After | Org Unit           | Outcome                             | Check Reason        | Message ID | Source    | Match     | 4-eyes |
#    | L3 TSS Sanction Investigator NO group | Release | L3 Review Requested | L3 Released  | Nordea Bank Norway | Sanctions: Pass - False Positive    | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Sanctions | On     |
#    | L3 TSS Fraud Investigator NO group    | Release | L3 Review Requested | L3 Released  | Nordea Bank Norway | Fraud: Pass - False Positive        | tss_g_fraud_iban    | %L3-RR%    | Real Time | Fraud     | On     |
#
#    @20-119
#    @Functional
#    @Positive
#    @Workflows
#    @BasePlat
#    @Permissions
#    @WLM
#    @SWIFT
#    @ChangingStatus
#    Scenario Outline: 20-119 Verify that "<User>" user can perform "<Action>" action on WLM SWIFT <Source> Alert Details screen (<Status Before> -> <Status After>, match: <Match>, org unit: <Org Unit>, 4-eyes: <4-eyes>)
#    When I log into NetReveal as "<User>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Watch List Manager"
#    And I provide and submit a search criteria on All Alerts screen:
#    | field                  | value           |
#    | Created Between (From) | 01/01/2018      |
#    | Alert Source           | <Source>        |
#    | Message ID             | <Message ID>    |
#    | Organization Unit      | <Org Unit>      |
#    | Check Reason           | <Check Reason>  |
#    | Active/Inactive        | Active          |
#    | Status                 | <Status Before> |
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide outcome "<Outcome>" for all matches
#    And I perform the "<Action>" key action on the WLM SWIFT Alert Details screen
#    And I add a comment and select the Stay on this alert and Don't Send Email options on the EIM Action Comment screen
#    Then I assert that the alert workflow status is "<Status After>" on the WLM SWIFT Alert Details screen
#    And I am on Main Menu
#    And I log out
#
#    @EBE000320-4315_ON
#    Examples:
#    | User                         | Action                          | Status Before           | Status After            | Org Unit           | Outcome             | Check Reason        | Message ID | Source    | Match     | 4-eyes |
#    | L2 TSS Investigator NO group | Request Transaction Information | L2 Pending              | L2 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L2-P%     | Real Time | Sanctions | On     |
#    | L2 TSS Investigator NO group | Request Transaction Information | L2 Information Received | L2 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L2-IR%    | Real Time | Sanctions | On     |
#    | L2 TSS Investigator NO group | Request Transaction Information | L2 Review Requested     | L2 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L2-RR%    | Real Time | Sanctions | On     |
#    | L2 TSS Trainee NO group      | Request Transaction Information | L2 Pending              | L2 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L2-P%     | Real Time | Sanctions | On     |
#    | L2 TSS Trainee NO group      | Request Transaction Information | L2 Information Received | L2 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L2-IR%    | Real Time | Sanctions | On     |
#
#
#    @20-120
#    @Functional
#    @Positive
#    @Workflows
#    @BasePlat
#    @Permissions
#    @WLM
#    @SWIFT
#    @ChangingStatus
#    Scenario Outline: 20-120 Verify that "<User>" user can perform "<Action>" action on WLM SWIFT <Source> Alert Details screen (<Status Before> -> <Status After>, match: <Match>, org unit: <Org Unit>, 4-eyes: <4-eyes>)
#    When I log into NetReveal as "<User>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Watch List Manager"
#    And I provide and submit a search criteria on All Alerts screen:
#    | field                  | value           |
#    | Created Between (From) | 01/01/2018      |
#    | Alert Source           | <Source>        |
#    | Message ID             | <Message ID>    |
#    | Organization Unit      | <Org Unit>      |
#    | Check Reason           | <Check Reason>  |
#    | Active/Inactive        | Active          |
#    | Status                 | <Status Before> |
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I provide outcome "<Outcome>" for all matches
#    And I perform the "<Action>" key action on the WLM SWIFT Alert Details screen
#    And I add a comment and select the Don't Send Email option on the EIM Action Comment screen
#    Then I assert that the alert workflow status is "<Status After>" on the WLM SWIFT Alert Details screen
#    And I am on Main Menu
#    And I log out
#
#    @EBE000320-4315_ON
#    Examples:
#    | User                                  | Action                          | Status Before           | Status After            | Org Unit           | Outcome             | Check Reason        | Message ID | Source    | Match     | 4-eyes |
#    | L3 TSS Sanction Investigator NO group | Request Transaction Information | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L3-P%     | Real Time | Sanctions | On     |
#    | L3 TSS Sanction Investigator NO group | Request Transaction Information | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Sanctions | On     |
#    | L3 TSS Sanction Investigator NO group | Request Transaction Information | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Sanctions | On     |
#    | L3 TSS Sanction Investigator NO group | Request Transaction Information | L3 Review Requested     | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Sanctions | On     |
#    | L3 TSS Fraud Investigator NO group    | Request Transaction Information | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | %L3-P%     | Real Time | Fraud     | On     |
#    | L3 TSS Fraud Investigator NO group    | Request Transaction Information | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | %L3-AR%    | Real Time | Fraud     | On     |
#    | L3 TSS Fraud Investigator NO group    | Request Transaction Information | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | %L3-IR%    | Real Time | Fraud     | On     |
#    | L3 TSS Fraud Investigator NO group    | Request Transaction Information | L3 Review Requested     | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | %L3-RR%    | Real Time | Fraud     | On     |
#    | L3 TSS Sanction Trainee NO group      | Request Transaction Information | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L3-P%     | Real Time | Sanctions | On     |
#    | L3 TSS Sanction Trainee NO group      | Request Transaction Information | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Sanctions | On     |
#    | L3 TSS Sanction Trainee NO group      | Request Transaction Information | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Sanctions | On     |
#    | L3 TSS Fraud Trainee NO group         | Request Transaction Information | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | %L3-P%     | Real Time | Fraud     | On     |
#    | L3 TSS Fraud Trainee NO group         | Request Transaction Information | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | %L3-AR%    | Real Time | Fraud     | On     |
#    | L3 TSS Fraud Trainee NO group         | Request Transaction Information | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | %L3-IR%    | Real Time | Fraud     | On     |
#    | L3 TSS Sanction Investigator NO group | Request Advice                  | L3 Pending              | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-P%     | Real Time | Sanctions | On     |
#    | L3 TSS Sanction Investigator NO group | Request Advice                  | L3 Awaiting Information | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Sanctions | On     |
#    | L3 TSS Sanction Investigator NO group | Request Advice                  | L3 Advice Received      | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Sanctions | On     |
#    | L3 TSS Sanction Investigator NO group | Request Advice                  | L3 Information Received | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Sanctions | On     |
#    | L3 TSS Sanction Investigator NO group | Request Advice                  | L3 Review Requested     | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Sanctions | On     |
#    | L3 TSS Fraud Investigator NO group    | Request Advice                  | L3 Pending              | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-P%     | Real Time | Fraud     | On     |
#    | L3 TSS Fraud Investigator NO group    | Request Advice                  | L3 Awaiting Information | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-AI%    | Real Time | Fraud     | On     |
#    | L3 TSS Fraud Investigator NO group    | Request Advice                  | L3 Advice Received      | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-AR%    | Real Time | Fraud     | On     |
#    | L3 TSS Fraud Investigator NO group    | Request Advice                  | L3 Information Received | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-IR%    | Real Time | Fraud     | On     |
#    | L3 TSS Fraud Investigator NO group    | Request Advice                  | L3 Review Requested     | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-RR%    | Real Time | Fraud     | On     |
#    | L3 TSS Sanction Trainee NO group      | Request Advice                  | L3 Pending              | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-P%     | Real Time | Sanctions | On     |
#    | L3 TSS Sanction Trainee NO group      | Request Advice                  | L3 Awaiting Information | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Sanctions | On     |
#    | L3 TSS Sanction Trainee NO group      | Request Advice                  | L3 Advice Received      | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Sanctions | On     |
#    | L3 TSS Sanction Trainee NO group      | Request Advice                  | L3 Information Received | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Sanctions | On     |
#    | L3 TSS Fraud Trainee NO group         | Request Advice                  | L3 Pending              | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-P%     | Real Time | Fraud     | On     |
#    | L3 TSS Fraud Trainee NO group         | Request Advice                  | L3 Awaiting Information | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-AI%    | Real Time | Fraud     | On     |
#    | L3 TSS Fraud Trainee NO group         | Request Advice                  | L3 Advice Received      | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-AR%    | Real Time | Fraud     | On     |
#    | L3 TSS Fraud Trainee NO group         | Request Advice                  | L3 Information Received | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-IR%    | Real Time | Fraud     | On     |
#
#    @20-121
#    @Functional
#    @Positive
#    @Workflows
#    @BasePlat
#    @Permissions
#    @WLM
#    @SWIFT
#    @ChangingStatus
#    Scenario Outline: 20-121 Verify that "<User>" user can perform "<Action>" action on WLM SWIFT <Source> Alert Details screen (<Status Before> -> <Status After>, match: <Match>, org unit: <Org Unit>, 4-eyes: <4-eyes>)
#    When I log into NetReveal as "<User>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Watch List Manager"
#    And I provide and submit a search criteria on All Alerts screen:
#    | field                  | value           |
#    | Created Between (From) | 01/01/2018      |
#    | Alert Source           | <Source>        |
#    | Message ID             | <Message ID>    |
#    | Organization Unit      | <Org Unit>      |
#    | Check Reason           | <Check Reason>  |
#    | Active/Inactive        | Active          |
#    | Status                 | <Status Before> |
#    And I open the first not locked alert from the search results list on All Alerts screen
#    And I perform the "<Action>" key action on the WLM SWIFT Alert Details screen
#    And I add a comment and save changes on the EIM Action Comment screen
#    Then I assert that the alert workflow status is "<Status After>" on the WLM SWIFT Alert Details screen
#    And I am on Main Menu
#    And I log out
#
#    @EBE000320-4315_ON
#    Examples:
#    | User                                  | Action          | Status Before           | Status After            | Org Unit           | Check Reason        | Message ID | Source    | Match     | 4-eyes |
#    | L2 TSS Investigator NO group          | Info Received   | L2 Awaiting Information | L2 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-AI%    | Real Time | Sanctions | On     |
#    | L2 TSS Trainee NO group               | Info Received   | L2 Awaiting Information | L2 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-AI%    | Real Time | Sanctions | On     |
#
#    | L3 TSS Sanction Investigator NO group | Info Received   | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Sanctions | On     |
#    | L3 TSS Fraud Investigator NO group    | Info Received   | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Real Time | Fraud     | On     |
#    | L3 TSS Sanction Trainee NO group      | Info Received   | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Sanctions | On     |
#    | L3 TSS Fraud Trainee NO group         | Info Received   | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Real Time | Fraud     | On     |
#    | L3 TSS Sanction Investigator NO group | Advice Received | L3 Awaiting Advice      | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AA%    | Real Time | Sanctions | On     |
#    | L3 TSS Fraud Investigator NO group    | Advice Received | L3 Awaiting Advice      | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AA%    | Real Time | Fraud     | On     |
#    | L3 TSS Sanction Trainee NO group      | Advice Received | L3 Awaiting Advice      | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AA%    | Real Time | Sanctions | On     |
#    | L3 TSS Fraud Trainee NO group         | Advice Received | L3 Awaiting Advice      | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AA%    | Real Time | Fraud     | On     |
#
#    @20-122
#    @Functional
#    @Negative
#    @Workflows
#    @BasePlat
#    @Permissions
#    @WLM
#    @SWIFT
#    @ActionUnavailable
#    Scenario Outline: 20-122 Verify that "<User>" user cannot perform "<Action>" action from "<Status Before>" status on WLM SWIFT <Source> Alert Details screen (org unit: <Org Unit>, 4-eyes: <4-eyes>)
#    When I log into NetReveal as "<User>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Watch List Manager"
#    And I provide and submit a search criteria on All Alerts screen:
#    | field                  | value           |
#    | Created Between (From) | 01/01/2018      |
#    | Alert Source           | <Source>        |
#    | Message ID             | <Message ID>    |
#    | Organization Unit      | <Org Unit>      |
#    | Check Reason           | <Check Reason>  |
#    | Active/Inactive        | Active          |
#    | Status                 | <Status Before> |
#    And I open the first not locked alert from the search results list on All Alerts screen
#    Then I assert that I cannot see the "<Action>" key action button on the WLM SWIFT Alert Details screen
#    And I am on Main Menu
#    And I log out
#
#    @EBE000320-4315_ON
#    Examples:
#    | User                                  | Action   | Status Before           | Org Unit           | Check Reason        | Message ID | Source    | 4-eyes |
#    | L1 TSS Trainee NO group               | Escalate | L1 New                  | Nordea Bank Norway | tss_g_sanc_ind_name | %L1-N%     | Real Time | On     |
#    | L1 TSS Trainee NO group               | Escalate | L1 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L1-RR%    | Real Time | On     |
#    | L1 TSS Trainee NO group               | Release  | L1 New                  | Nordea Bank Norway | tss_g_sanc_ind_name | %L1-N%     | Real Time | On     |
#    | L1 TSS Trainee NO group               | Release  | L1 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L1-RR%    | Real Time | On     |
#    | L1 TSS Investigator NO group          | Release  | L1 New                  | Nordea Bank Norway | tss_g_sanc_ind_name | %L1-N%     | Real Time | On     |
#   #
#    | L2 TSS Trainee NO group               | Escalate | L2 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-P%     | Real Time | On     |
#    | L2 TSS Trainee NO group               | Escalate | L2 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-RR%    | Real Time | On     |
#    | L2 TSS Trainee NO group               | Escalate | L2 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-AI%    | Real Time | On     |
#    | L2 TSS Trainee NO group               | Escalate | L2 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-IR%    | Real Time | On     |
#    | L2 TSS Trainee NO group               | Release  | L2 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-P%     | Real Time | On     |
#    | L2 TSS Trainee NO group               | Release  | L2 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-RR%    | Real Time | On     |
#    | L2 TSS Trainee NO group               | Release  | L2 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-AI%    | Real Time | On     |
#    | L2 TSS Trainee NO group               | Release  | L2 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-IR%    | Real Time | On     |
#    | L2 TSS Investigator NO group          | Release  | L2 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-P%     | Real Time | On     |
#    | L2 TSS Investigator NO group          | Release  | L2 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-AI%    | Real Time | On     |
#    | L2 TSS Investigator NO group          | Release  | L2 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-IR%    | Real Time | On     |
#    #
#    | L3 TSS Sanction Trainee NO group      | Release  | L3 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-P%     | Real Time | On     |
#    | L3 TSS Sanction Trainee NO group      | Release  | L3 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-RR%    | Real Time | On     |
#    | L3 TSS Sanction Trainee NO group      | Release  | L3 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Real Time | On     |
#    | L3 TSS Sanction Trainee NO group      | Release  | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-IR%    | Real Time | On     |
#    | L3 TSS Sanction Trainee NO group      | Release  | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AR%    | Real Time | On     |
#    | L3 TSS Fraud Trainee NO group         | Release  | L3 Pending              | Nordea Bank Norway | tss_g_fraud_iban    | %L3-P%     | Real Time | On     |
#    | L3 TSS Fraud Trainee NO group         | Release  | L3 Review Requested     | Nordea Bank Norway | tss_g_fraud_iban    | %L3-RR%    | Real Time | On     |
#    | L3 TSS Fraud Trainee NO group         | Release  | L3 Awaiting Information | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Real Time | On     |
#    | L3 TSS Fraud Trainee NO group         | Release  | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-IR%    | Real Time | On     |
#    | L3 TSS Fraud Trainee NO group         | Release  | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AR%    | Real Time | On     |
#    | L3 TSS Sanction Investigator NO group | Release  | L3 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-P%     | Real Time | On     |
#    | L3 TSS Sanction Investigator NO group | Release  | L3 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Real Time | On     |
#    | L3 TSS Sanction Investigator NO group | Release  | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-IR%    | Real Time | On     |
#    | L3 TSS Sanction Investigator NO group | Release  | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AR%    | Real Time | On     |
#    | L3 TSS Fraud Investigator NO group    | Release  | L3 Pending              | Nordea Bank Norway | tss_g_fraud_iban    | %L3-P%     | Real Time | On     |
#    | L3 TSS Fraud Investigator NO group    | Release  | L3 Awaiting Information | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Real Time | On     |
#    | L3 TSS Fraud Investigator NO group    | Release  | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-IR%    | Real Time | On     |
#    | L3 TSS Fraud Investigator NO group    | Release  | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AR%    | Real Time | On     |
#    | L3 TSS Sanction Trainee NO group      | Cancel   | L3 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-P%     | Real Time | On     |
#    | L3 TSS Sanction Trainee NO group      | Cancel   | L3 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-RR%    | Real Time | On     |
#    | L3 TSS Sanction Trainee NO group      | Cancel   | L3 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Real Time | On     |
#    | L3 TSS Sanction Trainee NO group      | Cancel   | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-IR%    | Real Time | On     |
#    | L3 TSS Sanction Trainee NO group      | Cancel   | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AR%    | Real Time | On     |
#    | L3 TSS Fraud Trainee NO group         | Cancel   | L3 Pending              | Nordea Bank Norway | tss_g_fraud_iban    | %L3-P%     | Real Time | On     |
#    | L3 TSS Fraud Trainee NO group         | Cancel   | L3 Review Requested     | Nordea Bank Norway | tss_g_fraud_iban    | %L3-RR%    | Real Time | On     |
#    | L3 TSS Fraud Trainee NO group         | Cancel   | L3 Awaiting Information | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Real Time | On     |
#    | L3 TSS Fraud Trainee NO group         | Cancel   | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-IR%    | Real Time | On     |
#    | L3 TSS Fraud Trainee NO group         | Cancel   | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AR%    | Real Time | On     |
#    | L3 TSS Sanction Investigator NO group | Cancel   | L3 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-P%     | Real Time | On     |
#    | L3 TSS Sanction Investigator NO group | Cancel   | L3 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Real Time | On     |
#    | L3 TSS Sanction Investigator NO group | Cancel   | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-IR%    | Real Time | On     |
#    | L3 TSS Sanction Investigator NO group | Cancel   | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AR%    | Real Time | On     |
#    | L3 TSS Fraud Investigator NO group    | Cancel   | L3 Pending              | Nordea Bank Norway | tss_g_fraud_iban    | %L3-P%     | Real Time | On     |
#    | L3 TSS Fraud Investigator NO group    | Cancel   | L3 Awaiting Information | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Real Time | On     |
#    | L3 TSS Fraud Investigator NO group    | Cancel   | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-IR%    | Real Time | On     |
#    | L3 TSS Fraud Investigator NO group    | Cancel   | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AR%    | Real Time | On     |
#    | L3 TSS Sanction Trainee NO group      | Freeze   | L3 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-P%     | Real Time | On     |
#    | L3 TSS Sanction Trainee NO group      | Freeze   | L3 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-RR%    | Real Time | On     |
#    | L3 TSS Sanction Trainee NO group      | Freeze   | L3 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Real Time | On     |
#    | L3 TSS Sanction Trainee NO group      | Freeze   | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-IR%    | Real Time | On     |
#    | L3 TSS Sanction Trainee NO group      | Freeze   | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AR%    | Real Time | On     |
#    | L3 TSS Sanction Investigator NO group | Freeze   | L3 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-P%     | Real Time | On     |
#    | L3 TSS Sanction Investigator NO group | Freeze   | L3 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Real Time | On     |
#    | L3 TSS Sanction Investigator NO group | Freeze   | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-IR%    | Real Time | On     |
#    | L3 TSS Sanction Investigator NO group | Freeze   | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AR%    | Real Time | On     |
#    | L3 TSS Fraud Trainee NO group         | Seize    | L3 Pending              | Nordea Bank Norway | tss_g_fraud_iban    | %L3-P%     | Real Time | On     |
#    | L3 TSS Fraud Trainee NO group         | Seize    | L3 Review Requested     | Nordea Bank Norway | tss_g_fraud_iban    | %L3-RR%    | Real Time | On     |
#    | L3 TSS Fraud Trainee NO group         | Seize    | L3 Awaiting Information | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Real Time | On     |
#    | L3 TSS Fraud Trainee NO group         | Seize    | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-IR%    | Real Time | On     |
#    | L3 TSS Fraud Trainee NO group         | Seize    | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AR%    | Real Time | On     |
#    | L3 TSS Fraud Investigator NO group    | Seize    | L3 Pending              | Nordea Bank Norway | tss_g_fraud_iban    | %L3-P%     | Real Time | On     |
#    | L3 TSS Fraud Investigator NO group    | Seize    | L3 Awaiting Information | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Real Time | On     |
#    | L3 TSS Fraud Investigator NO group    | Seize    | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-IR%    | Real Time | On     |
#    | L3 TSS Fraud Investigator NO group    | Seize    | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AR%    | Real Time | On     |
#    |