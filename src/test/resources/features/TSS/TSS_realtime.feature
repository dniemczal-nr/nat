#mvn clean verify -Dtags="@20" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

# You can use AlertStatusUpdater.feature to generate alerts in required status

@20

Feature: 20 Alert Details Screen

Background:
    Given I open NetReveal Environment


    @20-27
        @WLM
        @Sepa
        @Permissions
        @TssLevel1
        @Workflows
        @Positive
        @ActionEscalate
        @ChangingStatus
        @EBE000320-1823
        @EBE000320-1617
        @EBE000320-2269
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

        @Sanity
        @Sanity20-27
        Examples:
            | User Role                    | Status Before       | Status After | Org Unit           | Outcome        | Check Reason        | Message ID        | Match Type | 4-eyes |
            | L1 TSS Investigator NO group | L1 New              | L2 Pending   | Nordea Bank Norway | Escalate to L2 | tss_g_sanc_ent_bic6 |                   | Sanctions  | Off    |
            | L1 TSS Investigator NO group | L1 New              | L2 Pending   | Nordea Bank Norway | Escalate to L2 | tss_g_fraud_iban    |                   | Fraud      | Off    |
            | L1 TSS Investigator NO group | L1 Review Requested | L2 Pending   | Nordea Bank Norway | Escalate to L2 | tss_g_sanc_ent_bic6 |                   | Sanctions  | Off    |
            | L1 TSS Investigator NO group | L1 New              | L2 Pending   | Nordea Bank Norway | Escalate to L2 | tss_sanc_loc_n_name | %SWIFT_MX_L1-N%   | Sanctions  | Off    |
            | L1 TSS Investigator NO group | L1 New              | L2 Pending   | Nordea Bank Norway | Escalate to L2 | tss_l_fraud_iban    | %SWIFT_MX_L1-N%   | Fraud      | Off    |
            | L1 TSS Investigator NO group | L1 Review Requested | L2 Pending   | Nordea Bank Norway | Escalate to L2 | tss_sanc_loc_n_name | %SWIFT_MX_L1-RR%  | Sanctions  | Off    |

    @20-28
        @WLM
        @Sepa
        @Permissions
        @TssLevel2
        @Workflows
        @Positive
        @ActionEscalate
        @ChangingStatus
        @EBE000320-1823
        @EBE000320-1618
        @EBE000320-2269
    Scenario Outline: 20-28 Verify that a user with the <User Role> role can perform the Escalate action on level 2 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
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

        Examples:
            | User Role                    | Status Before           | Org Unit           | Status After | Outcome        | Check Reason        | Message ID | Match Type | 4-eyes |
            | L2 TSS Investigator NO group | L2 Pending              | Nordea Bank Norway | L3 Pending   | Escalate to L3 | tss_g_sanc_ent_bic6 |            | Sanctions  | Off    |
            | L2 TSS Investigator NO group | L2 Pending              | Nordea Bank Norway | L3 Pending   | Escalate to L3 | tss_g_fraud_iban    |            | Fraud      | Off    |
            | L2 TSS Investigator NO group | L2 Review Requested     | Nordea Bank Norway | L3 Pending   | Escalate to L3 | tss_g_sanc_ent_bic6 |            | Sanctions  | Off    |
            | L2 TSS Investigator NO group | L2 Awaiting Information | Nordea Bank Norway | L3 Pending   | Escalate to L3 | tss_g_sanc_ent_bic6 |            | Sanctions  | Off    |
            | L2 TSS Investigator NO group | L2 Information Received | Nordea Bank Norway | L3 Pending   | Escalate to L3 | tss_g_sanc_ent_bic6 |            | Sanctions  | Off    |

        @SWIFT_MX
        @EBE000320-5468
        Examples:
            | User Role                    | Status Before           | Org Unit           | Status After | Outcome        | Check Reason        | Message ID     | Match Type | 4-eyes |
            | L2 TSS Investigator NO group | L2 Pending              | Nordea Bank Norway | L3 Pending   | Escalate to L3 | tss_sanc_loc_n_name | %SWIFT_MX_L2-P%  | Sanctions  | Off    |
            | L2 TSS Investigator NO group | L2 Pending              | Nordea Bank Norway | L3 Pending   | Escalate to L3 | tss_l_fraud_iban    | %SWIFT_MX_L2-P%  | Fraud      | Off    |
            | L2 TSS Investigator NO group | L2 Review Requested     | Nordea Bank Norway | L3 Pending   | Escalate to L3 | tss_sanc_loc_n_name | %SWIFT_MX_L2-RR% | Sanctions  | Off    |
            | L2 TSS Investigator NO group | L2 Awaiting Information | Nordea Bank Norway | L3 Pending   | Escalate to L3 | tss_sanc_loc_n_name | %SWIFT_MX_L2-AI% | Sanctions  | Off    |
            | L2 TSS Investigator NO group | L2 Information Received | Nordea Bank Norway | L3 Pending   | Escalate to L3 | tss_sanc_loc_n_name | %SWIFT_MX_L2-IR% | Sanctions  | Off    |

        @20-29
        @WLM
        @Sepa
        @Permissions
        @TssLevel1
        @Workflows
        @Positive
        @ActionRequestReview
        @ChangingStatus
        @EBE000320-1823
        @EBE000320-1617
        @EBE000320-2269
    Scenario Outline: 20-29 Verify that a user with the <User Role> role can perform the Request Review action on level 1 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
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
        And I open the first not locked not confirmed alert from the search results list on All Alerts screen
        And I provide outcome "<Outcome>" for all matches
        And I perform the "Request Review" key action on the WLM SEPA RT Alert Details screen
        Then I assert that following options are displayed on the EIM Action Comment screen
            | Stay on this alert |
            | Get next alert     |
        When I add a comment and select the Stay on this alert option on the EIM Action Comment screen
        Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
        When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
        Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
            | Action         | From Status     | To Status      | Reason         |
            | Request Review | <Status Before> | <Status After> | Request Review |
        And I am on Main Menu
        And I log out

        Examples:
            | User Role                    | Status Before | Status After        | Org Unit           | Outcome                     | Check Reason        | Message ID | Match Type | 4-eyes |
            | L1 TSS Investigator NO group | L1 New        | L1 Review Requested | Nordea Bank Norway | NSI - Vessel not Individual | tss_g_sanc_ent_bic6 |            | Sanctions  | Off    |
            | L1 TSS Trainee NO group      | L1 New        | L1 Review Requested | Nordea Bank Norway | NSI - Vessel not Individual | tss_g_sanc_ent_bic6 |            | Sanctions  | Off    |

        @SWIFT_MX
        @EBE000320-5468
        Examples:
            | User Role                    | Status Before | Status After        | Org Unit           | Outcome                     | Check Reason        | Message ID      | Match Type | 4-eyes |
            | L1 TSS Investigator NO group | L1 New        | L1 Review Requested | Nordea Bank Norway | NSI - Vessel not Individual | tss_sanc_loc_n_name | %SWIFT_MX_L1-N% | Sanctions  | Off    |
            | L1 TSS Trainee NO group      | L1 New        | L1 Review Requested | Nordea Bank Norway | NSI - Vessel not Individual | tss_sanc_loc_n_name | %SWIFT_MX_L1-N% | Sanctions  | Off    |

    @20-30
        @WLM
        @Sepa
        @Permissions
        @TssLevel2
        @Workflows
        @Positive
        @ActionRequestReview
        @ChangingStatus
        @EBE000320-1823
        @EBE000320-1618
        @EBE000320-2269
    Scenario Outline: 20-30 Verify that a user with the <User Role> role can perform the Request Review action on level 2 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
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
        And I open the first not locked not confirmed alert from the search results list on All Alerts screen
        And I provide outcome "<Outcome>" for all matches
        And I perform the "Request Review" key action on the WLM SEPA RT Alert Details screen
        Then I assert that following options are displayed on the EIM Action Comment screen
            | Stay on this alert |
            | Get next alert     |
        When I add a comment and select the Stay on this alert option on the EIM Action Comment screen
        Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
        When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
        Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
            | Action         | From Status     | To Status      | Reason         |
            | Request Review | <Status Before> | <Status After> | Request Review |
        And I am on Main Menu
        And I log out

        Examples:
            | User Role                    | Status Before           | Status After        | Org Unit           | Outcome                     | Check Reason        | Message ID | Match Type | 4-eyes |
            | L2 TSS Investigator NO group | L2 Pending              | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 |            | Sanctions  | Off    |
            | L2 TSS Investigator NO group | L2 Awaiting Information | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 |            | Sanctions  | Off    |
            | L2 TSS Investigator NO group | L2 Information Received | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 |            | Sanctions  | Off    |
            | L2 TSS Trainee NO group      | L2 Pending              | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 |            | Sanctions  | Off    |
            | L2 TSS Trainee NO group      | L2 Awaiting Information | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 |            | Sanctions  | Off    |
            | L2 TSS Trainee NO group      | L2 Information Received | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_g_sanc_ent_bic6 |            | Sanctions  | Off    |

        @SWIFT_MX
        @EBE000320-5468
        Examples:
            | User Role                    | Status Before           | Status After        | Org Unit           | Outcome                     | Check Reason        | Message ID       | Match Type | 4-eyes |
            | L2 TSS Investigator NO group | L2 Pending              | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_sanc_loc_n_name | %SWIFT_MX_L2-P%  | Sanctions  | Off    |
            | L2 TSS Investigator NO group | L2 Awaiting Information | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_sanc_loc_n_name | %SWIFT_MX_L2-AI% | Sanctions  | Off    |
            | L2 TSS Investigator NO group | L2 Information Received | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_sanc_loc_n_name | %SWIFT_MX_L2-IR% | Sanctions  | Off    |
            | L2 TSS Trainee NO group      | L2 Pending              | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_sanc_loc_n_name | %SWIFT_MX_L2-P%  | Sanctions  | Off    |
            | L2 TSS Trainee NO group      | L2 Awaiting Information | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_sanc_loc_n_name | %SWIFT_MX_L2-AI% | Sanctions  | Off    |
            | L2 TSS Trainee NO group      | L2 Information Received | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral | tss_sanc_loc_n_name | %SWIFT_MX_L2-IR% | Sanctions  | Off    |

    @20-31
        @WLM
        @Sepa
        @Permissions
        @TssLevel3
        @Workflows
        @Positive
        @ActionRequestReview
        @ChangingStatus
        @EBE000320-1823
        @EBE000320-1619
        @EBE000320-2269
    Scenario Outline: 20-31 Verify that a user with the <User Role> role can perform the Request Review action on level 3 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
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
        And I open the first not locked not confirmed alert from the search results list on All Alerts screen
        And I provide outcome "<Outcome>" for all matches
        And I perform the "Request Review" key action on the WLM SEPA RT Alert Details screen
        Then I assert that following options are not displayed on the EIM Action Comment screen
            | Stay on this alert |
            | Get next alert     |
        And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
        Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
        When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
        Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
            | Action         | From Status     | To Status      | Reason         |
            | Request Review | <Status Before> | <Status After> | Request Review |
        And I am on Main Menu
        And I log out

        Examples:
            | User Role                             | Status Before           | Status After        | Org Unit           | Outcome                          | Message ID | Check Reason        | Match Type | 4-eyes |
            | L3 TSS Sanction Investigator NO group | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive |            | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive |            | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive |            | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive |            | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     |            | tss_g_fraud_iban    | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     |            | tss_g_fraud_iban    | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     |            | tss_g_fraud_iban    | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     |            | tss_g_fraud_iban    | Fraud      | Off    |
            | L3 TSS Sanction Trainee NO group      | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive |            | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
            | L3 TSS Sanction Trainee NO group      | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive |            | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
            | L3 TSS Sanction Trainee NO group      | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive |            | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
            | L3 TSS Sanction Trainee NO group      | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive |            | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
            | L3 TSS Fraud Trainee NO group         | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     |            | tss_g_fraud_iban    | Fraud      | Off    |
            | L3 TSS Fraud Trainee NO group         | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     |            | tss_g_fraud_iban    | Fraud      | Off    |
            | L3 TSS Fraud Trainee NO group         | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     |            | tss_g_fraud_iban    | Fraud      | Off    |
            | L3 TSS Fraud Trainee NO group         | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     |            | tss_g_fraud_iban    | Fraud      | Off    |

        @SWIFT_MX
        @EBE000320-5468
        Examples:
            | User Role                             | Status Before           | Status After        | Org Unit           | Outcome                          | Message ID       | Check Reason        | Match Type | 4-eyes |
            | L3 TSS Sanction Investigator NO group | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | %SWIFT_MX_L3-P%  | tss_sanc_loc_n_name | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | %SWIFT_MX_L3-AI% | tss_sanc_loc_n_name | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | %SWIFT_MX_L3-AR% | tss_sanc_loc_n_name | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | %SWIFT_MX_L3-IR% | tss_sanc_loc_n_name | Sanctions  | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | %SWIFT_MX_L3-P%  | tss_l_fraud_iban    | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | %SWIFT_MX_L3-AI% | tss_l_fraud_iban    | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | %SWIFT_MX_L3-AR% | tss_l_fraud_iban    | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | %SWIFT_MX_L3-IR% | tss_l_fraud_iban    | Fraud      | Off    |
            | L3 TSS Sanction Trainee NO group      | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | %SWIFT_MX_L3-P%  | tss_sanc_loc_n_name | Sanctions  | Off    |
            | L3 TSS Sanction Trainee NO group      | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | %SWIFT_MX_L3-AI% | tss_sanc_loc_n_name | Sanctions  | Off    |
            | L3 TSS Sanction Trainee NO group      | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | %SWIFT_MX_L3-AR% | tss_sanc_loc_n_name | Sanctions  | Off    |
            | L3 TSS Sanction Trainee NO group      | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive | %SWIFT_MX_L3-IR% | tss_sanc_loc_n_name | Sanctions  | Off    |
            | L3 TSS Fraud Trainee NO group         | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | %SWIFT_MX_L3-P%  | tss_l_fraud_iban    | Fraud      | Off    |
            | L3 TSS Fraud Trainee NO group         | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | %SWIFT_MX_L3-AI% | tss_l_fraud_iban    | Fraud      | Off    |
            | L3 TSS Fraud Trainee NO group         | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | %SWIFT_MX_L3-AR% | tss_l_fraud_iban    | Fraud      | Off    |
            | L3 TSS Fraud Trainee NO group         | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive     | %SWIFT_MX_L3-IR% | tss_l_fraud_iban    | Fraud      | Off    |

    @20-32
        @WLM
        @Sepa
        @Permissions
        @TssLevel1
        @Workflows
        @Positive
        @ActionRelease
        @ChangingStatus
        @EBE000320-1823
        @EBE000320-1617
        @EBE000320-2269
    Scenario Outline: 20-32 Verify that a user with the <User Role> role can perform the Release action on level 1 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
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
        And I perform the "Release" key action on the WLM SEPA RT Alert Details screen
        Then I assert that following options are displayed on the EIM Action Comment screen
            | Stay on this alert |
            | Get next alert     |
        When I add a comment and select the Stay on this alert option on the EIM Action Comment screen
        Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
        When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
        Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
            | Action  | From Status     | To Status      | Reason  |
            | Release | <Status Before> | <Status After> | Release |
        And I am on Main Menu
        And I log out

        Examples:
            | User Role                    | Status Before       | Status After | Org Unit           | Outcome                     | Message ID | Check Reason        | Match Type | 4-eyes |
            | L1 TSS Investigator NO group | L1 New              | L1 Released  | Nordea Bank Norway | NSI - Vessel not Individual |            | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
            | L1 TSS Investigator NO group | L1 Review Requested | L1 Released  | Nordea Bank Norway | NSI - Vessel not Individual |            | tss_g_sanc_ent_bic6 | Sanctions  | Off    |

        @SWIFT_MX
        @EBE000320-5468
        Examples:
            | User Role                    | Status Before       | Status After | Org Unit           | Outcome                     | Message ID       | Check Reason        | Match Type | 4-eyes |
            | L1 TSS Investigator NO group | L1 New              | L1 Released  | Nordea Bank Norway | NSI - Vessel not Individual | %SWIFT_MX_L1-N%  | tss_sanc_loc_n_name | Sanctions  | Off    |
            | L1 TSS Investigator NO group | L1 Review Requested | L1 Released  | Nordea Bank Norway | NSI - Vessel not Individual | %SWIFT_MX_L1-RR% | tss_sanc_loc_n_name | Sanctions  | Off    |

    @20-33
        @WLM
        @Sepa
        @Permissions
        @TssLevel2
        @Workflows
        @Positive
        @ActionRelease
        @ChangingStatus
        @EBE000320-1823
        @EBE000320-1618
        @EBE000320-2269
    Scenario Outline: 20-33 Verify that a user with the <User Role> role can perform the Release action on level 2 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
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
        And I perform the "Release" key action on the WLM SEPA RT Alert Details screen
        Then I assert that following options are displayed on the EIM Action Comment screen
            | Stay on this alert |
            | Get next alert     |
        When I add a comment and select the Stay on this alert option on the EIM Action Comment screen
        Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
        When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
        Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
            | Action  | From Status     | To Status      | Reason  |
            | Release | <Status Before> | <Status After> | Release |
        And I am on Main Menu
        And I log out

        Examples:
            | User Role                    | Status Before           | Status After | Org Unit           | Outcome                     | Message ID | Check Reason        | Match Type | 4-eyes |
            | L2 TSS Investigator NO group | L2 Pending              | L2 Released  | Nordea Bank Norway | Pass - Permissible Sectoral |            | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
            | L2 TSS Investigator NO group | L2 Review Requested     | L2 Released  | Nordea Bank Norway | Pass - Permissible Sectoral |            | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
            | L2 TSS Investigator NO group | L2 Awaiting Information | L2 Released  | Nordea Bank Norway | Pass - Permissible Sectoral |            | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
            | L2 TSS Investigator NO group | L2 Information Received | L2 Released  | Nordea Bank Norway | Pass - Permissible Sectoral |            | tss_g_sanc_ent_bic6 | Sanctions  | Off    |

        @SWIFT_MX
        @EBE000320-5468
        Examples:
            | User Role                    | Status Before           | Status After | Org Unit           | Outcome                     | Message ID       | Check Reason        | Match Type | 4-eyes |
            | L2 TSS Investigator NO group | L2 Pending              | L2 Released  | Nordea Bank Norway | Pass - Permissible Sectoral | %SWIFT_MX_L2-P%  | tss_sanc_loc_n_name | Sanctions  | Off    |
            | L2 TSS Investigator NO group | L2 Review Requested     | L2 Released  | Nordea Bank Norway | Pass - Permissible Sectoral | %SWIFT_MX_L2-RR% | tss_sanc_loc_n_name | Sanctions  | Off    |
            | L2 TSS Investigator NO group | L2 Awaiting Information | L2 Released  | Nordea Bank Norway | Pass - Permissible Sectoral | %SWIFT_MX_L2-AI% | tss_sanc_loc_n_name | Sanctions  | Off    |
            | L2 TSS Investigator NO group | L2 Information Received | L2 Released  | Nordea Bank Norway | Pass - Permissible Sectoral | %SWIFT_MX_L2-IR% | tss_sanc_loc_n_name | Sanctions  | Off    |

    @20-34
        @WLM
        @Sepa
        @Permissions
        @TssLevel3
        @Workflows
        @Positive
        @ActionRelease
        @ChangingStatus
        @EBE000320-1823
        @EBE000320-1619
        @EBE000320-2269
    Scenario Outline: 20-34 Verify that a user with the <User Role> role can perform the Release action on level 3 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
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
        And I perform the "Release" key action on the WLM SEPA RT Alert Details screen
        Then I assert that following options are not displayed on the EIM Action Comment screen
            | Stay on this alert |
            | Get next alert     |
        When I add a comment and save changes on the EIM Action Comment screen
        Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
        When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
        Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
            | Action  | From Status     | To Status      | Reason  |
            | Release | <Status Before> | <Status After> | Release |
        And I am on Main Menu
        And I log out

        Examples:
            | User Role                             | Status Before           | Status After | Org Unit           | Outcome                          | Message ID | Check Reason        | Match Type | 4-eyes |
            | L3 TSS Sanction Investigator NO group | L3 Pending              | L3 Released  | Nordea Bank Norway | Sanctions: Pass - False Positive |            | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Review Requested     | L3 Released  | Nordea Bank Norway | Sanctions: Pass - False Positive |            | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Awaiting Information | L3 Released  | Nordea Bank Norway | Sanctions: Pass - False Positive |            | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Advice Received      | L3 Released  | Nordea Bank Norway | Sanctions: Pass - False Positive |            | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Information Received | L3 Released  | Nordea Bank Norway | Sanctions: Pass - False Positive |            | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Pending              | L3 Released  | Nordea Bank Norway | Fraud: Pass - False Positive     |            | tss_g_fraud_iban    | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Review Requested     | L3 Released  | Nordea Bank Norway | Fraud: Pass - False Positive     |            | tss_g_fraud_iban    | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Awaiting Information | L3 Released  | Nordea Bank Norway | Fraud: Pass - False Positive     |            | tss_g_fraud_iban    | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Advice Received      | L3 Released  | Nordea Bank Norway | Fraud: Pass - False Positive     |            | tss_g_fraud_iban    | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Information Received | L3 Released  | Nordea Bank Norway | Fraud: Pass - False Positive     |            | tss_g_fraud_iban    | Fraud      | Off    |

        @SWIFT_MX
        @EBE000320-5468
        Examples:
            | User Role                             | Status Before           | Status After | Org Unit           | Outcome                          | Message ID       | Check Reason        | Match Type | 4-eyes |
            | L3 TSS Sanction Investigator NO group | L3 Pending              | L3 Released  | Nordea Bank Norway | Sanctions: Pass - False Positive | %SWIFT_MX_L3-P%  | tss_sanc_loc_n_name | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Review Requested     | L3 Released  | Nordea Bank Norway | Sanctions: Pass - False Positive | %SWIFT_MX_L3-RR% | tss_sanc_loc_n_name | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Awaiting Information | L3 Released  | Nordea Bank Norway | Sanctions: Pass - False Positive | %SWIFT_MX_L3-AI% | tss_sanc_loc_n_name | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Advice Received      | L3 Released  | Nordea Bank Norway | Sanctions: Pass - False Positive | %SWIFT_MX_L3-AR% | tss_sanc_loc_n_name | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Information Received | L3 Released  | Nordea Bank Norway | Sanctions: Pass - False Positive | %SWIFT_MX_L3-IR% | tss_sanc_loc_n_name | Sanctions  | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Pending              | L3 Released  | Nordea Bank Norway | Fraud: Pass - False Positive     | %SWIFT_MX_L3-P%  | tss_l_fraud_iban    | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Review Requested     | L3 Released  | Nordea Bank Norway | Fraud: Pass - False Positive     | %SWIFT_MX_L3-RR% | tss_l_fraud_iban    | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Awaiting Information | L3 Released  | Nordea Bank Norway | Fraud: Pass - False Positive     | %SWIFT_MX_L3-AI% | tss_l_fraud_iban    | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Advice Received      | L3 Released  | Nordea Bank Norway | Fraud: Pass - False Positive     | %SWIFT_MX_L3-AR% | tss_l_fraud_iban    | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Information Received | L3 Released  | Nordea Bank Norway | Fraud: Pass - False Positive     | %SWIFT_MX_L3-IR% | tss_l_fraud_iban    | Fraud      | Off    |

    @20-35
        @WLM
        @Sepa
        @Permissions
        @TssLevel2
        @Workflows
        @Positive
        @ActionRequestTransactionInformation
        @ChangingStatus
        @EBE000320-1823
        @EBE000320-1618
        @EBE000320-2269
    Scenario Outline: 20-35 Verify that a user with the <User Role> role can perform the Request Transaction Information action on level 2 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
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
        And I perform the "Request Transaction Information" key action on the WLM SEPA RT Alert Details screen
        Then I assert that following options are displayed on the EIM Action Comment screen
            | Stay on this alert |
            | Get next alert     |
        When I add a comment and select the Stay on this alert and Don't Send Email options on the EIM Action Comment screen
        Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
        When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
        Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
            | Action                          | From Status     | To Status      | Reason                           |
            | Request Transaction Information | <Status Before> | <Status After> | Transaction Information Required |
        And I am on Main Menu
        And I log out

        Examples:
            | User Role                    | Status Before           | Status After            | Outcome             | Org Unit           | Message ID | Check Reason        | Match Type | 4-eyes |
            | L2 TSS Investigator NO group | L2 Pending              | L2 Awaiting Information | Request Information | Nordea Bank Norway |            | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
            | L2 TSS Investigator NO group | L2 Review Requested     | L2 Awaiting Information | Request Information | Nordea Bank Norway |            | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
            | L2 TSS Investigator NO group | L2 Information Received | L2 Awaiting Information | Request Information | Nordea Bank Norway |            | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
            | L2 TSS Trainee NO group      | L2 Pending              | L2 Awaiting Information | Request Information | Nordea Bank Norway |            | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
            | L2 TSS Trainee NO group      | L2 Information Received | L2 Awaiting Information | Request Information | Nordea Bank Norway |            | tss_g_sanc_ent_bic6 | Sanctions  | Off    |

        @SWIFT_MX
        @EBE000320-5468
        Examples:
            | User Role                    | Status Before           | Status After            | Outcome             | Org Unit           | Message ID       | Check Reason        | Match Type | 4-eyes |
            | L2 TSS Investigator NO group | L2 Pending              | L2 Awaiting Information | Request Information | Nordea Bank Norway | %SWIFT_MX_L2-P%  | tss_sanc_loc_n_name | Sanctions  | Off    |
            | L2 TSS Investigator NO group | L2 Review Requested     | L2 Awaiting Information | Request Information | Nordea Bank Norway | %SWIFT_MX_L2-RR% | tss_sanc_loc_n_name | Sanctions  | Off    |
            | L2 TSS Investigator NO group | L2 Information Received | L2 Awaiting Information | Request Information | Nordea Bank Norway | %SWIFT_MX_L2-IR% | tss_sanc_loc_n_name | Sanctions  | Off    |
            | L2 TSS Trainee NO group      | L2 Pending              | L2 Awaiting Information | Request Information | Nordea Bank Norway | %SWIFT_MX_L2-P%  | tss_sanc_loc_n_name | Sanctions  | Off    |
            | L2 TSS Trainee NO group      | L2 Information Received | L2 Awaiting Information | Request Information | Nordea Bank Norway | %SWIFT_MX_L2-IR% | tss_sanc_loc_n_name | Sanctions  | Off    |

    @20-36
        @WLM
        @Sepa
        @Permissions
        @TssLevel3
        @Workflows
        @Positive
        @ActionRequestTransactionInformation
        @ChangingStatus
        @EBE000320-1823
        @EBE000320-1619
        @EBE000320-2269
    Scenario Outline: 20-36 Verify that a user with the <User Role> role can perform the Request Transaction Information action on level 3 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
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
        And I perform the "Request Transaction Information" key action on the WLM SEPA RT Alert Details screen
        Then I assert that following options are not displayed on the EIM Action Comment screen
            | Stay on this alert |
            | Get next alert     |
        And I assert that following options are displayed on the EIM Action Comment screen
            | Send Email       |
            | Don't Send Email |
        When I add a comment and select the Don't Send Email option on the EIM Action Comment screen
        Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
        When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
        Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
            | Action                          | From Status     | To Status      | Reason                           |
            | Request Transaction Information | <Status Before> | <Status After> | Transaction Information Required |
        And I am on Main Menu
        And I log out

        Examples:
            | User Role                             | Status Before           | Status After            | Org Unit           | Outcome             | Message ID | Check Reason        | Match Type | 4-eyes |
            | L3 TSS Sanction Investigator NO group | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information |            | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Review Requested     | L3 Awaiting Information | Nordea Bank Norway | Request Information |            | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information |            | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information |            | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information |            | tss_g_fraud_iban    | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Review Requested     | L3 Awaiting Information | Nordea Bank Norway | Request Information |            | tss_g_fraud_iban    | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information |            | tss_g_fraud_iban    | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information |            | tss_g_fraud_iban    | Fraud      | Off    |

            | L3 TSS Sanction Trainee NO group      | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information |            | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
            | L3 TSS Sanction Trainee NO group      | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information |            | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
            | L3 TSS Sanction Trainee NO group      | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information |            | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
            | L3 TSS Fraud Trainee NO group         | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information |            | tss_g_fraud_iban    | Fraud      | Off    |
            | L3 TSS Fraud Trainee NO group         | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information |            | tss_g_fraud_iban    | Fraud      | Off    |
            | L3 TSS Fraud Trainee NO group         | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information |            | tss_g_fraud_iban    | Fraud      | Off    |

        @SWIFT_MX
        @EBE000320-5468
        Examples:
            | User Role                             | Status Before           | Status After            | Org Unit           | Outcome             | Message ID       | Check Reason        | Match Type | 4-eyes |
            | L3 TSS Sanction Investigator NO group | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information | %SWIFT_MX_L3-P%  | tss_sanc_loc_n_name | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Review Requested     | L3 Awaiting Information | Nordea Bank Norway | Request Information | %SWIFT_MX_L3-RR% | tss_sanc_loc_n_name | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information | %SWIFT_MX_L3-AR% | tss_sanc_loc_n_name | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information | %SWIFT_MX_L3-IR% | tss_sanc_loc_n_name | Sanctions  | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information | %SWIFT_MX_L3-P%  | tss_l_fraud_iban    | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Review Requested     | L3 Awaiting Information | Nordea Bank Norway | Request Information | %SWIFT_MX_L3-RR% | tss_l_fraud_iban    | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information | %SWIFT_MX_L3-AR% | tss_l_fraud_iban    | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information | %SWIFT_MX_L3-IR% | tss_l_fraud_iban    | Fraud      | Off    |

            | L3 TSS Sanction Trainee NO group      | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information | %SWIFT_MX_L3-P%  | tss_sanc_loc_n_name | Sanctions  | Off    |
            | L3 TSS Sanction Trainee NO group      | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information | %SWIFT_MX_L3-AR% | tss_sanc_loc_n_name | Sanctions  | Off    |
            | L3 TSS Sanction Trainee NO group      | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information | %SWIFT_MX_L3-IR% | tss_sanc_loc_n_name | Sanctions  | Off    |
            | L3 TSS Fraud Trainee NO group         | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information | %SWIFT_MX_L3-P%  | tss_l_fraud_iban    | Fraud      | Off    |
            | L3 TSS Fraud Trainee NO group         | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information | %SWIFT_MX_L3-AR% | tss_l_fraud_iban    | Fraud      | Off    |
            | L3 TSS Fraud Trainee NO group         | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information | %SWIFT_MX_L3-IR% | tss_l_fraud_iban    | Fraud      | Off    |

    @20-37
        @WLM
        @Sepa
        @Permissions
        @TssLevel2
        @Workflows
        @Positive
        @ActionInfoReceived
        @ChangingStatus
        @EBE000320-1823
        @EBE000320-1618
        @EBE000320-2269
    Scenario Outline: 20-37 Verify that a user with the <User Role> role can perform the Info Received action on level 2 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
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
        And I open the first not locked not confirmed alert from the search results list on All Alerts screen
        And I perform the "Info Received" key action on the WLM SEPA RT Alert Details screen
        And I add a comment and save changes on the EIM Action Comment screen
        Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
        When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
        Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
            | Action        | From Status     | To Status      | Reason        |
            | Info Received | <Status Before> | <Status After> | Info Received |
        And I am on Main Menu
        And I log out

        Examples:
            | User Role                    | Status Before           | Status After            | Org Unit           | Message ID | Check Reason        | Match Type | 4-eyes |
            | L2 TSS Investigator NO group | L2 Awaiting Information | L2 Information Received | Nordea Bank Norway |            | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
            | L2 TSS Trainee NO group      | L2 Awaiting Information | L2 Information Received | Nordea Bank Norway |            | tss_g_sanc_ent_bic6 | Sanctions  | Off    |

        @SWIFT_MX
        @EBE000320-5468
        Examples:
            | User Role                    | Status Before           | Status After            | Org Unit           | Message ID       | Check Reason        | Match Type | 4-eyes |
            | L2 TSS Investigator NO group | L2 Awaiting Information | L2 Information Received | Nordea Bank Norway | %SWIFT_MX_L2-AI% | tss_sanc_loc_n_name | Sanctions  | Off    |
            | L2 TSS Trainee NO group      | L2 Awaiting Information | L2 Information Received | Nordea Bank Norway | %SWIFT_MX_L2-AI% | tss_sanc_loc_n_name | Sanctions  | Off    |

    @20-38
        @WLM
        @Sepa
        @Permissions
        @TssLevel3
        @Workflows
        @Positive
        @ActionInfoReceived
        @ChangingStatus
        @EBE000320-1823
        @EBE000320-1619
        @EBE000320-2269
    Scenario Outline: 20-38 Verify that a user with the <User Role> role can perform the Info Received action on level 3 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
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
        And I open the first not locked not confirmed alert from the search results list on All Alerts screen
        And I perform the "Info Received" key action on the WLM SEPA RT Alert Details screen
        Then I assert that following options are not displayed on the EIM Action Comment screen
            | Stay on this alert |
            | Get next alert     |
        When I add a comment and save changes on the EIM Action Comment screen
        Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
        When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
        Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
            | Action        | From Status     | To Status      | Reason        |
            | Info Received | <Status Before> | <Status After> | Info Received |
        And I am on Main Menu
        And I log out

        Examples:
            | User Role                             | Status Before           | Status After            | Org Unit           | Message ID | Check Reason        | Match Type | 4-eyes |
            | L3 TSS Sanction Investigator NO group | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway |            | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway |            | tss_g_fraud_iban    | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway |            | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway |            | tss_g_fraud_iban    | Fraud      | Off    |
            | L3 TSS Sanction Trainee NO group      | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway |            | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
            | L3 TSS Fraud Trainee NO group         | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway |            | tss_g_fraud_iban    | Fraud      | Off    |

        @SWIFT_MX
        @EBE000320-5468
        Examples:
            | User Role                             | Status Before           | Status After            | Org Unit           | Message ID       | Check Reason        | Match Type | 4-eyes |
            | L3 TSS Sanction Investigator NO group | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | %SWIFT_MX_L3-AI% | tss_sanc_loc_n_name | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | %SWIFT_MX_L3-AI% | tss_l_fraud_iban    | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | %SWIFT_MX_L3-AI% | tss_sanc_loc_n_name | Sanctions  | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | %SWIFT_MX_L3-AI% | tss_l_fraud_iban    | Fraud      | Off    |
            | L3 TSS Sanction Trainee NO group      | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | %SWIFT_MX_L3-AI% | tss_sanc_loc_n_name | Sanctions  | Off    |
            | L3 TSS Fraud Trainee NO group         | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | %SWIFT_MX_L3-AI% | tss_l_fraud_iban    | Fraud      | Off    |

    @20-39
        @WLM
        @Sepa
        @Permissions
        @TssLevel3
        @Workflows
        @Positive
        @ActionRequestAdvice
        @ChangingStatus
        @EBE000320-1823
        @EBE000320-1619
        @EBE000320-2269
    Scenario Outline: 20-39 Verify that a user with the <User Role> role can perform the Request Advice action on level 3 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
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
        And I perform the "Request Advice" key action on the WLM SEPA RT Alert Details screen
        Then I assert that following options are not displayed on the EIM Action Comment screen
            | Stay on this alert |
            | Get next alert     |
        When I add a comment and select the Don't Send Email option on the EIM Action Comment screen
        Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
        When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
        Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
            | Action         | From Status     | To Status      | Reason          |
            | Request Advice | <Status Before> | <Status After> | Advice Required |
        And I am on Main Menu
        And I log out

        Examples:
            | User Role                             | Status Before           | Status After       | Outcome        | Message ID | Check Reason        | Org Unit           | Match Type | 4-eyes |
            | L3 TSS Sanction Investigator NO group | L3 Pending              | L3 Awaiting Advice | Request Advice |            | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Review Requested     | L3 Awaiting Advice | Request Advice |            | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Awaiting Information | L3 Awaiting Advice | Request Advice |            | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Advice Received      | L3 Awaiting Advice | Request Advice |            | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Information Received | L3 Awaiting Advice | Request Advice |            | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |

            | L3 TSS Fraud Investigator NO group    | L3 Pending              | L3 Awaiting Advice | Request Advice |            | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Review Requested     | L3 Awaiting Advice | Request Advice |            | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Awaiting Information | L3 Awaiting Advice | Request Advice |            | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Advice Received      | L3 Awaiting Advice | Request Advice |            | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Information Received | L3 Awaiting Advice | Request Advice |            | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |

            | L3 TSS Sanction Trainee NO group      | L3 Pending              | L3 Awaiting Advice | Request Advice |            | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
            | L3 TSS Sanction Trainee NO group      | L3 Awaiting Information | L3 Awaiting Advice | Request Advice |            | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
            | L3 TSS Sanction Trainee NO group      | L3 Advice Received      | L3 Awaiting Advice | Request Advice |            | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
            | L3 TSS Sanction Trainee NO group      | L3 Information Received | L3 Awaiting Advice | Request Advice |            | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
            | L3 TSS Fraud Trainee NO group         | L3 Pending              | L3 Awaiting Advice | Request Advice |            | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
            | L3 TSS Fraud Trainee NO group         | L3 Awaiting Information | L3 Awaiting Advice | Request Advice |            | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
            | L3 TSS Fraud Trainee NO group         | L3 Advice Received      | L3 Awaiting Advice | Request Advice |            | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
            | L3 TSS Fraud Trainee NO group         | L3 Information Received | L3 Awaiting Advice | Request Advice |            | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |

        @SWIFT_MX
        @EBE000320-5468
        Examples:
            | User Role                             | Status Before           | Status After       | Outcome        | Message ID       | Check Reason        | Org Unit           | Match Type | 4-eyes |
            | L3 TSS Sanction Investigator NO group | L3 Pending              | L3 Awaiting Advice | Request Advice | %SWIFT_MX_L3-P%  | tss_sanc_loc_n_name | Nordea Bank Norway | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Review Requested     | L3 Awaiting Advice | Request Advice | %SWIFT_MX_L3-RR% | tss_sanc_loc_n_name | Nordea Bank Norway | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Awaiting Information | L3 Awaiting Advice | Request Advice | %SWIFT_MX_L3-AI% | tss_sanc_loc_n_name | Nordea Bank Norway | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Advice Received      | L3 Awaiting Advice | Request Advice | %SWIFT_MX_L3-AR% | tss_sanc_loc_n_name | Nordea Bank Norway | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Information Received | L3 Awaiting Advice | Request Advice | %SWIFT_MX_L3-IR% | tss_sanc_loc_n_name | Nordea Bank Norway | Sanctions  | Off    |

            | L3 TSS Fraud Investigator NO group    | L3 Pending              | L3 Awaiting Advice | Request Advice | %SWIFT_MX_L3-P%  | tss_l_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Review Requested     | L3 Awaiting Advice | Request Advice | %SWIFT_MX_L3-RR% | tss_l_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Awaiting Information | L3 Awaiting Advice | Request Advice | %SWIFT_MX_L3-AI% | tss_l_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Advice Received      | L3 Awaiting Advice | Request Advice | %SWIFT_MX_L3-AR% | tss_l_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Information Received | L3 Awaiting Advice | Request Advice | %SWIFT_MX_L3-IR% | tss_l_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |

            | L3 TSS Sanction Trainee NO group      | L3 Pending              | L3 Awaiting Advice | Request Advice | %SWIFT_MX_L3-P%  | tss_sanc_loc_n_name | Nordea Bank Norway | Sanctions  | Off    |
            | L3 TSS Sanction Trainee NO group      | L3 Awaiting Information | L3 Awaiting Advice | Request Advice | %SWIFT_MX_L3-AI% | tss_sanc_loc_n_name | Nordea Bank Norway | Sanctions  | Off    |
            | L3 TSS Sanction Trainee NO group      | L3 Advice Received      | L3 Awaiting Advice | Request Advice | %SWIFT_MX_L3-AR% | tss_sanc_loc_n_name | Nordea Bank Norway | Sanctions  | Off    |
            | L3 TSS Sanction Trainee NO group      | L3 Information Received | L3 Awaiting Advice | Request Advice | %SWIFT_MX_L3-IR% | tss_sanc_loc_n_name | Nordea Bank Norway | Sanctions  | Off    |
            | L3 TSS Fraud Trainee NO group         | L3 Pending              | L3 Awaiting Advice | Request Advice | %SWIFT_MX_L3-P%  | tss_l_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
            | L3 TSS Fraud Trainee NO group         | L3 Awaiting Information | L3 Awaiting Advice | Request Advice | %SWIFT_MX_L3-AI% | tss_l_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
            | L3 TSS Fraud Trainee NO group         | L3 Advice Received      | L3 Awaiting Advice | Request Advice | %SWIFT_MX_L3-AR% | tss_l_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
            | L3 TSS Fraud Trainee NO group         | L3 Information Received | L3 Awaiting Advice | Request Advice | %SWIFT_MX_L3-IR% | tss_l_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |

    @20-40
        @WLM
        @Sepa
        @Permissions
        @TssLevel3
        @Workflows
        @Positive
        @ActionAdviceReceived
        @ChangingStatus
        @EBE000320-1823
        @EBE000320-1619
        @EBE000320-2269
    Scenario Outline: 20-40 Verify that a user with the <User Role> role can perform the Advice Received action on level 3 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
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
        And I open the first not locked not confirmed alert from the search results list on All Alerts screen
        And I perform the "Advice Received" key action on the WLM SEPA RT Alert Details screen
        Then I assert that following options are not displayed on the EIM Action Comment screen
            | Stay on this alert |
            | Get next alert     |
        When I add a comment and save changes on the EIM Action Comment screen
        Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
        When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
        Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
            | Action          | From Status     | To Status      | Reason          |
            | Advice Received | <Status Before> | <Status After> | Advice Received |
        And I am on Main Menu
        And I log out

        Examples:
            | User Role                             | Status Before      | Status After       | Message ID | Check Reason        | Org Unit           | Match Type | 4-eyes |
            | L3 TSS Sanction Investigator NO group | L3 Awaiting Advice | L3 Advice Received |            | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Awaiting Advice | L3 Advice Received |            | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Awaiting Advice | L3 Advice Received |            | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Awaiting Advice | L3 Advice Received |            | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
            | L3 TSS Sanction Trainee NO group      | L3 Awaiting Advice | L3 Advice Received |            | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
            | L3 TSS Fraud Trainee NO group         | L3 Awaiting Advice | L3 Advice Received |            | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |

        @SWIFT_MX
        @EBE000320-5468
        Examples:
            | User Role                             | Status Before      | Status After       | Message ID       | Check Reason        | Org Unit           | Match Type | 4-eyes |
            | L3 TSS Sanction Investigator NO group | L3 Awaiting Advice | L3 Advice Received | %SWIFT_MX_L3-AA% | tss_sanc_loc_n_name | Nordea Bank Norway | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Awaiting Advice | L3 Advice Received | %SWIFT_MX_L3-AA% | tss_l_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Awaiting Advice | L3 Advice Received | %SWIFT_MX_L3-AA% | tss_sanc_loc_n_name | Nordea Bank Norway | Sanctions  | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Awaiting Advice | L3 Advice Received | %SWIFT_MX_L3-AA% | tss_l_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
            | L3 TSS Sanction Trainee NO group      | L3 Awaiting Advice | L3 Advice Received | %SWIFT_MX_L3-AA% | tss_sanc_loc_n_name | Nordea Bank Norway | Sanctions  | Off    |
            | L3 TSS Fraud Trainee NO group         | L3 Awaiting Advice | L3 Advice Received | %SWIFT_MX_L3-AA% | tss_l_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |

    @20-41
        @WLM
        @Sepa
        @Permissions
        @TssLevel3
        @Workflows
        @Positive
        @ActionCancel
        @ChangingStatus
        @EBE000320-1823
        @EBE000320-1619
        @EBE000320-2269
    Scenario Outline: 20-41 Verify that a user with the <User Role> role can perform the Cancel action on level 3 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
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
        And I perform the "Cancel" key action on the WLM SEPA RT Alert Details screen
        Then I assert that following options are not displayed on the EIM Action Comment screen
            | Stay on this alert |
            | Get next alert     |
        When I add a comment and select the Stay on this alert option on the EIM Action Comment screen
        Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
        When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
        Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
            | Action | From Status     | To Status      | Reason |
            | Cancel | <Status Before> | <Status After> | Cancel |
        And I am on Main Menu
        And I log out

        Examples:
            | User Role                             | Status Before           | Status After | Outcome                            | Message ID | Check Reason        | Org Unit           | Match Type | 4-eyes |
            | L3 TSS Sanction Investigator NO group | L3 Pending              | L3 Cancelled | Sanctions: Cancel - Company Policy |            | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Review Requested     | L3 Cancelled | Sanctions: Cancel - Company Policy |            | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Awaiting Information | L3 Cancelled | Sanctions: Cancel - Company Policy |            | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Advice Received      | L3 Cancelled | Sanctions: Cancel - Company Policy |            | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Information Received | L3 Cancelled | Sanctions: Cancel - Company Policy |            | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Pending              | L3 Cancelled | Fraud: Cancel - Fraud Concern      |            | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Review Requested     | L3 Cancelled | Fraud: Cancel - Fraud Concern      |            | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Awaiting Information | L3 Cancelled | Fraud: Cancel - Fraud Concern      |            | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Advice Received      | L3 Cancelled | Fraud: Cancel - Fraud Concern      |            | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Information Received | L3 Cancelled | Fraud: Cancel - Fraud Concern      |            | tss_g_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |

        @SWIFT_MX
        @EBE000320-5468
        Examples:
            | User Role                             | Status Before           | Status After | Outcome                            | Message ID       | Check Reason        | Org Unit           | Match Type | 4-eyes |
            | L3 TSS Sanction Investigator NO group | L3 Pending              | L3 Cancelled | Sanctions: Cancel - Company Policy | %SWIFT_MX_L3-P%  | tss_sanc_loc_n_name | Nordea Bank Norway | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Review Requested     | L3 Cancelled | Sanctions: Cancel - Company Policy | %SWIFT_MX_L3-RR% | tss_sanc_loc_n_name | Nordea Bank Norway | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Awaiting Information | L3 Cancelled | Sanctions: Cancel - Company Policy | %SWIFT_MX_L3-AI% | tss_sanc_loc_n_name | Nordea Bank Norway | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Advice Received      | L3 Cancelled | Sanctions: Cancel - Company Policy | %SWIFT_MX_L3-AR% | tss_sanc_loc_n_name | Nordea Bank Norway | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Information Received | L3 Cancelled | Sanctions: Cancel - Company Policy | %SWIFT_MX_L3-IR% | tss_sanc_loc_n_name | Nordea Bank Norway | Sanctions  | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Pending              | L3 Cancelled | Fraud: Cancel - Fraud Concern      | %SWIFT_MX_L3-P%  | tss_l_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Review Requested     | L3 Cancelled | Fraud: Cancel - Fraud Concern      | %SWIFT_MX_L3-RR% | tss_l_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Awaiting Information | L3 Cancelled | Fraud: Cancel - Fraud Concern      | %SWIFT_MX_L3-AI% | tss_l_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Advice Received      | L3 Cancelled | Fraud: Cancel - Fraud Concern      | %SWIFT_MX_L3-AR% | tss_l_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group    | L3 Information Received | L3 Cancelled | Fraud: Cancel - Fraud Concern      | %SWIFT_MX_L3-IR% | tss_l_fraud_iban    | Nordea Bank Norway | Fraud      | Off    |

    @20-42
        @WLM
        @Sepa
        @Permissions
        @TssLevel3
        @Workflows
        @Positive
        @ActionFreeze
        @ChangingStatus
        @EBE000320-1823
        @EBE000320-1619
        @EBE000320-2269
    Scenario Outline: 20-42 Verify that a user with the <User Role> role can perform the Freeze action on level 3 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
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
        And I perform the "Freeze" key action on the WLM SEPA RT Alert Details screen
        Then I assert that following options are not displayed on the EIM Action Comment screen
            | Stay on this alert |
            | Get next alert     |
        When I add a comment and select the Stay on this alert option on the EIM Action Comment screen
        Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
        When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
        Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
            | Action | From Status     | To Status      | Reason |
            | Freeze | <Status Before> | <Status After> | Freeze |
        And I am on Main Menu
        And I log out

        Examples:
            | User Role                             | Status Before           | Status After | Outcome           | Message ID | Check Reason        | Org Unit           | Match Type | 4-eyes |
            | L3 TSS Sanction Investigator NO group | L3 Pending              | L3 Frozen    | Sanctions: Freeze |            | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Review Requested     | L3 Frozen    | Sanctions: Freeze |            | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Awaiting Information | L3 Frozen    | Sanctions: Freeze |            | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Advice Received      | L3 Frozen    | Sanctions: Freeze |            | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Information Received | L3 Frozen    | Sanctions: Freeze |            | tss_g_sanc_ent_bic6 | Nordea Bank Norway | Sanctions  | Off    |

        @SWIFT_MX
        @EBE000320-5468
        Examples:
            | User Role                             | Status Before           | Status After | Outcome           | Message ID       | Check Reason        | Org Unit           | Match Type | 4-eyes |
            | L3 TSS Sanction Investigator NO group | L3 Pending              | L3 Frozen    | Sanctions: Freeze | %SWIFT_MX_L3-P%  | tss_sanc_loc_n_name | Nordea Bank Norway | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Review Requested     | L3 Frozen    | Sanctions: Freeze | %SWIFT_MX_L3-RR% | tss_sanc_loc_n_name | Nordea Bank Norway | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Awaiting Information | L3 Frozen    | Sanctions: Freeze | %SWIFT_MX_L3-AI% | tss_sanc_loc_n_name | Nordea Bank Norway | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Advice Received      | L3 Frozen    | Sanctions: Freeze | %SWIFT_MX_L3-AR% | tss_sanc_loc_n_name | Nordea Bank Norway | Sanctions  | Off    |
            | L3 TSS Sanction Investigator NO group | L3 Information Received | L3 Frozen    | Sanctions: Freeze | %SWIFT_MX_L3-IR% | tss_sanc_loc_n_name | Nordea Bank Norway | Sanctions  | Off    |

    @20-43
        @WLM
        @Sepa
        @Permissions
        @TssLevel3
        @Workflows
        @Positive
        @ActionSeize
        @ChangingStatus
        @EBE000320-1823
        @EBE000320-1619
        @EBE000320-2269
    Scenario Outline: 20-43 Verify that a user with the <User Role> role can perform the Seize action on level 3 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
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
        And I perform the "Seize" key action on the WLM SEPA RT Alert Details screen
        Then I assert that following options are not displayed on the EIM Action Comment screen
            | Stay on this alert |
            | Get next alert     |
        When I add a comment and select the Stay on this alert option on the EIM Action Comment screen
        Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
        When I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
        Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
            | Action | From Status     | To Status      | Reason |
            | Seize  | <Status Before> | <Status After> | Seize  |
        And I am on Main Menu
        And I log out

        Examples:
            | User Role                          | Status Before           | Status After | Org Unit           | Outcome      | Message ID | Check Reason     | Match Type | 4-eyes |
            | L3 TSS Fraud Investigator NO group | L3 Pending              | L3 Seized    | Nordea Bank Norway | Fraud: Seize |            | tss_g_fraud_iban | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group | L3 Review Requested     | L3 Seized    | Nordea Bank Norway | Fraud: Seize |            | tss_g_fraud_iban | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group | L3 Awaiting Information | L3 Seized    | Nordea Bank Norway | Fraud: Seize |            | tss_g_fraud_iban | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group | L3 Advice Received      | L3 Seized    | Nordea Bank Norway | Fraud: Seize |            | tss_g_fraud_iban | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group | L3 Information Received | L3 Seized    | Nordea Bank Norway | Fraud: Seize |            | tss_g_fraud_iban | Fraud      | Off    |

        @SWIFT_MX
        @EBE000320-5468
        Examples:
            | User Role                          | Status Before           | Status After | Org Unit           | Outcome      | Message ID       | Check Reason     | Match Type | 4-eyes |
            | L3 TSS Fraud Investigator NO group | L3 Pending              | L3 Seized    | Nordea Bank Norway | Fraud: Seize | %SWIFT_MX_L3-P%  | tss_l_fraud_iban | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group | L3 Review Requested     | L3 Seized    | Nordea Bank Norway | Fraud: Seize | %SWIFT_MX_L3-RR% | tss_l_fraud_iban | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group | L3 Awaiting Information | L3 Seized    | Nordea Bank Norway | Fraud: Seize | %SWIFT_MX_L3-AI% | tss_l_fraud_iban | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group | L3 Advice Received      | L3 Seized    | Nordea Bank Norway | Fraud: Seize | %SWIFT_MX_L3-AR% | tss_l_fraud_iban | Fraud      | Off    |
            | L3 TSS Fraud Investigator NO group | L3 Information Received | L3 Seized    | Nordea Bank Norway | Fraud: Seize | %SWIFT_MX_L3-IR% | tss_l_fraud_iban | Fraud      | Off    |

    @20-44
        @WLM
        @Sepa
        @Permissions
        @TssLevel1
        @Workflows
        @Negative
        @NotChangingStatus
        @EBE000320-1823
        @EBE000320-1617
    Scenario Outline: 20-44 Verify that a user with the <User Role> role cannot perform the <Action> action from the <Status Before> status on level 1 (4-eyes: <4-eyes>)
        When I log into NetReveal as "<User Role>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field                  | value                  |
            | Created Between (From) | 01/01/2018             |
            | Alert Source           | Real Time              |
            | Type/Sub-Type          | Filtering Transactions |
            | Organization Unit      | Nordea Bank Norway     |
            | Check Reason           | <Check Reason>         |
            | Active/Inactive        | Active                 |
            | Status                 | <Status Before>        |
            | Message ID             | <Message ID>           |
        And I open the first not locked alert from the search results list on All Alerts screen
        Then I assert that the "<Action>" action button is not available in the Key Actions section on the WLM SEPA RT Alert Details screen
        And I am on Main Menu
        And I log out

        Examples:
            | User Role                    | Action   | Status Before       | Message ID | Check Reason        | 4-eyes |
            | L1 TSS Trainee NO group      | Escalate | L1 New              |            | tss_g_sanc_ent_bic6 | Off    |
            | L1 TSS Trainee NO group      | Escalate | L1 Review Requested |            | tss_g_sanc_ent_bic6 | Off    |
            | L1 TSS Trainee NO group      | Release  | L1 New              |            | tss_g_sanc_ent_bic6 | Off    |
            | L1 TSS Trainee NO group      | Release  | L1 Review Requested |            | tss_g_sanc_ent_bic6 | Off    |

        @SWIFT_MX
        @EBE000320-5468
        Examples:
            | User Role                    | Action   | Status Before       | Message ID       | Check Reason        | 4-eyes |
            | L1 TSS Trainee NO group      | Escalate | L1 New              | %SWIFT_MX_L1-N%  | tss_sanc_loc_n_name | Off    |
            | L1 TSS Trainee NO group      | Escalate | L1 Review Requested | %SWIFT_MX_L1-RR% | tss_sanc_loc_n_name | Off    |
            | L1 TSS Trainee NO group      | Release  | L1 New              | %SWIFT_MX_L1-N%  | tss_sanc_loc_n_name | Off    |
            | L1 TSS Trainee NO group      | Release  | L1 Review Requested | %SWIFT_MX_L1-RR% | tss_sanc_loc_n_name | Off    |

    @20-45
        @WLM
        @Sepa
        @Permissions
        @TssLevel2
        @Workflows
        @Negative
        @NotChangingStatus
        @EBE000320-1823
        @EBE000320-1618
    Scenario Outline: 20-45 Verify that a user with the <User Role> role cannot perform the <Action> action from the <Status Before> status on level 2 (4-eyes: <4-eyes>)
        When I log into NetReveal as "<User Role>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field                  | value                  |
            | Created Between (From) | 01/01/2018             |
            | Alert Source           | Real Time              |
            | Type/Sub-Type          | Filtering Transactions |
            | Organization Unit      | Nordea Bank Norway     |
            | Check Reason           | <Check Reason>         |
            | Active/Inactive        | Active                 |
            | Status                 | <Status Before>        |
            | Message ID             | <Message ID>           |
        And I open the first not locked alert from the search results list on All Alerts screen
        Then I assert that the "<Action>" action button is not available in the Key Actions section on the WLM SEPA RT Alert Details screen
        And I am on Main Menu
        And I log out

        Examples:
            | User Role                    | Action   | Status Before           | Message ID | Check Reason        | 4-eyes |
            | L2 TSS Trainee NO group      | Escalate | L2 Pending              |            | tss_g_sanc_ent_bic6 | Off    |
            | L2 TSS Trainee NO group      | Escalate | L2 Review Requested     |            | tss_g_sanc_ent_bic6 | Off    |
            | L2 TSS Trainee NO group      | Escalate | L2 Awaiting Information |            | tss_g_sanc_ent_bic6 | Off    |
            | L2 TSS Trainee NO group      | Escalate | L2 Information Received |            | tss_g_sanc_ent_bic6 | Off    |
            | L2 TSS Trainee NO group      | Release  | L2 Pending              |            | tss_g_sanc_ent_bic6 | Off    |
            | L2 TSS Trainee NO group      | Release  | L2 Review Requested     |            | tss_g_sanc_ent_bic6 | Off    |
            | L2 TSS Trainee NO group      | Release  | L2 Awaiting Information |            | tss_g_sanc_ent_bic6 | Off    |
            | L2 TSS Trainee NO group      | Release  | L2 Information Received |            | tss_g_sanc_ent_bic6 | Off    |

        @SWIFT_MX
        @EBE000320-5468
        Examples:
            | User Role                    | Action   | Status Before           | Message ID       | Check Reason        | 4-eyes |
            | L2 TSS Trainee NO group      | Escalate | L2 Pending              | %SWIFT_MX_L2-P%  | tss_sanc_loc_n_name | Off    |
            | L2 TSS Trainee NO group      | Escalate | L2 Review Requested     | %SWIFT_MX_L2-RR% | tss_sanc_loc_n_name | Off    |
            | L2 TSS Trainee NO group      | Escalate | L2 Awaiting Information | %SWIFT_MX_L2-AI% | tss_sanc_loc_n_name | Off    |
            | L2 TSS Trainee NO group      | Escalate | L2 Information Received | %SWIFT_MX_L2-IR% | tss_sanc_loc_n_name | Off    |
            | L2 TSS Trainee NO group      | Release  | L2 Pending              | %SWIFT_MX_L2-P%  | tss_sanc_loc_n_name | Off    |
            | L2 TSS Trainee NO group      | Release  | L2 Review Requested     | %SWIFT_MX_L2-RR% | tss_sanc_loc_n_name | Off    |
            | L2 TSS Trainee NO group      | Release  | L2 Awaiting Information | %SWIFT_MX_L2-AI% | tss_sanc_loc_n_name | Off    |
            | L2 TSS Trainee NO group      | Release  | L2 Information Received | %SWIFT_MX_L2-IR% | tss_sanc_loc_n_name | Off    |

    @20-46
        @WLM
        @Sepa
        @Permissions
        @TssLevel3
        @Workflows
        @Negative
        @NotChangingStatus
        @EBE000320-1823
        @EBE000320-1619
    Scenario Outline: 20-46 Verify that a user with the <User Role> role cannot perform the <Action> action from the <Status Before> status on level 3 (4-eyes: <4-eyes>)
        When I log into NetReveal as "<User Role>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field                  | value                  |
            | Created Between (From) | 01/01/2018             |
            | Alert Source           | Real Time              |
            | Type/Sub-Type          | Filtering Transactions |
            | Organization Unit      | Nordea Bank Norway     |
            | Check Reason           | <Check Reason>         |
            | Active/Inactive        | Active                 |
            | Status                 | <Status Before>        |
            | Message ID             | <Message ID>           |
        And I open the first not locked alert from the search results list on All Alerts screen
        Then I assert that the "<Action>" action button is not available in the Key Actions section on the WLM SEPA RT Alert Details screen
        And I am on Main Menu
        And I log out

        @EBE000320-1823
        @EBE000320-1619
        Examples:
            | User Role                             | Action  | Status Before           | Message ID | Check Reason        | 4-eyes |
            | L3 TSS Sanction Trainee NO group      | Release | L3 Pending              |            | tss_g_sanc_ent_bic6 | Off    |
            | L3 TSS Sanction Trainee NO group      | Release | L3 Review Requested     |            | tss_g_sanc_ent_bic6 | Off    |
            | L3 TSS Sanction Trainee NO group      | Release | L3 Awaiting Information |            | tss_g_sanc_ent_bic6 | Off    |
            | L3 TSS Sanction Trainee NO group      | Release | L3 Information Received |            | tss_g_sanc_ent_bic6 | Off    |
            | L3 TSS Sanction Trainee NO group      | Release | L3 Advice Received      |            | tss_g_sanc_ent_bic6 | Off    |
            | L3 TSS Sanction Trainee NO group      | Cancel  | L3 Pending              |            | tss_g_sanc_ent_bic6 | Off    |
            | L3 TSS Sanction Trainee NO group      | Cancel  | L3 Review Requested     |            | tss_g_sanc_ent_bic6 | Off    |
            | L3 TSS Sanction Trainee NO group      | Cancel  | L3 Awaiting Information |            | tss_g_sanc_ent_bic6 | Off    |
            | L3 TSS Sanction Trainee NO group      | Cancel  | L3 Information Received |            | tss_g_sanc_ent_bic6 | Off    |
            | L3 TSS Sanction Trainee NO group      | Cancel  | L3 Advice Received      |            | tss_g_sanc_ent_bic6 | Off    |
            | L3 TSS Sanction Trainee NO group      | Freeze  | L3 Pending              |            | tss_g_sanc_ent_bic6 | Off    |
            | L3 TSS Sanction Trainee NO group      | Freeze  | L3 Review Requested     |            | tss_g_sanc_ent_bic6 | Off    |
            | L3 TSS Sanction Trainee NO group      | Freeze  | L3 Awaiting Information |            | tss_g_sanc_ent_bic6 | Off    |
            | L3 TSS Sanction Trainee NO group      | Freeze  | L3 Information Received |            | tss_g_sanc_ent_bic6 | Off    |
            | L3 TSS Sanction Trainee NO group      | Freeze  | L3 Advice Received      |            | tss_g_sanc_ent_bic6 | Off    |
            | L3 TSS Fraud Trainee NO group         | Release | L3 Pending              |            | tss_g_fraud_iban    | Off    |
            | L3 TSS Fraud Trainee NO group         | Release | L3 Review Requested     |            | tss_g_fraud_iban    | Off    |
            | L3 TSS Fraud Trainee NO group         | Release | L3 Awaiting Information |            | tss_g_fraud_iban    | Off    |
            | L3 TSS Fraud Trainee NO group         | Release | L3 Information Received |            | tss_g_fraud_iban    | Off    |
            | L3 TSS Fraud Trainee NO group         | Release | L3 Advice Received      |            | tss_g_fraud_iban    | Off    |
            | L3 TSS Fraud Trainee NO group         | Cancel  | L3 Pending              |            | tss_g_fraud_iban    | Off    |
            | L3 TSS Fraud Trainee NO group         | Cancel  | L3 Review Requested     |            | tss_g_fraud_iban    | Off    |
            | L3 TSS Fraud Trainee NO group         | Cancel  | L3 Awaiting Information |            | tss_g_fraud_iban    | Off    |
            | L3 TSS Fraud Trainee NO group         | Cancel  | L3 Information Received |            | tss_g_fraud_iban    | Off    |
            | L3 TSS Fraud Trainee NO group         | Cancel  | L3 Advice Received      |            | tss_g_fraud_iban    | Off    |
            | L3 TSS Fraud Trainee NO group         | Seize   | L3 Pending              |            | tss_g_fraud_iban    | Off    |
            | L3 TSS Fraud Trainee NO group         | Seize   | L3 Review Requested     |            | tss_g_fraud_iban    | Off    |
            | L3 TSS Fraud Trainee NO group         | Seize   | L3 Awaiting Information |            | tss_g_fraud_iban    | Off    |
            | L3 TSS Fraud Trainee NO group         | Seize   | L3 Information Received |            | tss_g_fraud_iban    | Off    |
            | L3 TSS Fraud Trainee NO group         | Seize   | L3 Advice Received      |            | tss_g_fraud_iban    | Off    |

        @SWIFT_MX
        @EBE000320-5468
        Examples:
            | User Role                             | Action  | Status Before           | Message ID       | Check Reason        | 4-eyes |
            | L3 TSS Sanction Trainee NO group      | Release | L3 Pending              | %SWIFT_MX_L3-P%  | tss_sanc_loc_n_name | Off    |
            | L3 TSS Sanction Trainee NO group      | Release | L3 Review Requested     | %SWIFT_MX_L3-RR% | tss_sanc_loc_n_name | Off    |
            | L3 TSS Sanction Trainee NO group      | Release | L3 Awaiting Information | %SWIFT_MX_L3-AI% | tss_sanc_loc_n_name | Off    |
            | L3 TSS Sanction Trainee NO group      | Release | L3 Information Received | %SWIFT_MX_L3-IR% | tss_sanc_loc_n_name | Off    |
            | L3 TSS Sanction Trainee NO group      | Release | L3 Advice Received      | %SWIFT_MX_L3-AR% | tss_sanc_loc_n_name | Off    |
            | L3 TSS Sanction Trainee NO group      | Cancel  | L3 Pending              | %SWIFT_MX_L3-P%  | tss_sanc_loc_n_name | Off    |
            | L3 TSS Sanction Trainee NO group      | Cancel  | L3 Review Requested     | %SWIFT_MX_L3-RR% | tss_sanc_loc_n_name | Off    |
            | L3 TSS Sanction Trainee NO group      | Cancel  | L3 Awaiting Information | %SWIFT_MX_L3-AI% | tss_sanc_loc_n_name | Off    |
            | L3 TSS Sanction Trainee NO group      | Cancel  | L3 Information Received | %SWIFT_MX_L3-IR% | tss_sanc_loc_n_name | Off    |
            | L3 TSS Sanction Trainee NO group      | Cancel  | L3 Advice Received      | %SWIFT_MX_L3-AR% | tss_sanc_loc_n_name | Off    |
            | L3 TSS Sanction Trainee NO group      | Freeze  | L3 Pending              | %SWIFT_MX_L3-P%  | tss_sanc_loc_n_name | Off    |
            | L3 TSS Sanction Trainee NO group      | Freeze  | L3 Review Requested     | %SWIFT_MX_L3-RR% | tss_sanc_loc_n_name | Off    |
            | L3 TSS Sanction Trainee NO group      | Freeze  | L3 Awaiting Information | %SWIFT_MX_L3-AI% | tss_sanc_loc_n_name | Off    |
            | L3 TSS Sanction Trainee NO group      | Freeze  | L3 Information Received | %SWIFT_MX_L3-IR% | tss_sanc_loc_n_name | Off    |
            | L3 TSS Sanction Trainee NO group      | Freeze  | L3 Advice Received      | %SWIFT_MX_L3-AR% | tss_sanc_loc_n_name | Off    |
            | L3 TSS Fraud Trainee NO group         | Release | L3 Pending              | %SWIFT_MX_L3-P%  | tss_l_fraud_iban    | Off    |
            | L3 TSS Fraud Trainee NO group         | Release | L3 Review Requested     | %SWIFT_MX_L3-RR% | tss_l_fraud_iban    | Off    |
            | L3 TSS Fraud Trainee NO group         | Release | L3 Awaiting Information | %SWIFT_MX_L3-A%  | tss_l_fraud_iban    | Off    |
            | L3 TSS Fraud Trainee NO group         | Release | L3 Information Received | %SWIFT_MX_L3-IR% | tss_l_fraud_iban    | Off    |
            | L3 TSS Fraud Trainee NO group         | Release | L3 Advice Received      | %SWIFT_MX_L3-AR% | tss_l_fraud_iban    | Off    |
            | L3 TSS Fraud Trainee NO group         | Cancel  | L3 Pending              | %SWIFT_MX_L3-P%  | tss_l_fraud_iban    | Off    |
            | L3 TSS Fraud Trainee NO group         | Cancel  | L3 Review Requested     | %SWIFT_MX_L3-RR% | tss_l_fraud_iban    | Off    |
            | L3 TSS Fraud Trainee NO group         | Cancel  | L3 Awaiting Information | %SWIFT_MX_L3-AI% | tss_l_fraud_iban    | Off    |
            | L3 TSS Fraud Trainee NO group         | Cancel  | L3 Information Received | %SWIFT_MX_L3-IR% | tss_l_fraud_iban    | Off    |
            | L3 TSS Fraud Trainee NO group         | Cancel  | L3 Advice Received      | %SWIFT_MX_L3-AR% | tss_l_fraud_iban    | Off    |
            | L3 TSS Fraud Trainee NO group         | Seize   | L3 Pending              | %SWIFT_MX_L3-P%  | tss_l_fraud_iban    | Off    |
            | L3 TSS Fraud Trainee NO group         | Seize   | L3 Review Requested     | %SWIFT_MX_L3-RR% | tss_l_fraud_iban    | Off    |
            | L3 TSS Fraud Trainee NO group         | Seize   | L3 Awaiting Information | %SWIFT_MX_L3-AI% | tss_l_fraud_iban    | Off    |
            | L3 TSS Fraud Trainee NO group         | Seize   | L3 Information Received | %SWIFT_MX_L3-IR% | tss_l_fraud_iban    | Off    |
            | L3 TSS Fraud Trainee NO group         | Seize   | L3 Advice Received      | %SWIFT_MX_L3-AR% | tss_l_fraud_iban    | Off    |

    @20-63
        @WLM
        @Sepa
        @Workflows
        @Positive
        @ConfirmReview
        @AuditLog
        @EBE000320-2269
    Scenario Outline: 20-63 Verify that performing the Confirm Review action creates an entry in the Audit Log (status: <Status>, match: <Match Type>)
        When I log into NetReveal as "<User Role>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field                  | value                  |
            | Created Between (From) | 01/01/2018             |
            | Alert Source           | Real Time              |
            | Type/Sub-Type          | Filtering Transactions |
            | Organization Unit      | Nordea Bank Norway     |
            | Check Reason           | <Check Reason>         |
            | Active/Inactive        | Active                 |
            | Status                 | <Status>               |
            | Message ID             | <Message ID>           |
        And I filter results by "Number of Matches From" column with "1" value
        And I filter results by "Number of Matches To" column with "1" value
        And I open the first not locked alert from the search results list on All Alerts screen
        And I provide outcome "<Outcome>" for all matches
        And I confirm the review for the first match in the All Matches table on the WLM SEPA RT Alert Details screen
        And I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
        Then I assert that the latest entry in the Audit Log contains the following data on the WLM SEPA RT Alert Details screen:
            | Action         | From Status | To Status | Reason    |
            | Confirm Review | <Status>    | <Status>  | <Outcome> |
        And I am on Main Menu
        And I log out

        Examples:
            | User Role                             | Status              | Outcome                          | Message ID | Check Reason        | Match Type |
            | L1 TSS Investigator NO group          | L1 Review Requested | NSI - Vessel not Individual      |            | tss_g_sanc_ent_bic6 | Sanctions  |
            | L2 TSS Investigator NO group          | L2 Review Requested | Pass - Permissible Sectoral      |            | tss_g_sanc_ent_bic6 | Sanctions  |
            | L3 TSS Sanction Investigator NO group | L3 Review Requested | Sanctions: Pass - False Positive |            | tss_g_sanc_ent_bic6 | Sanctions  |
            | L3 TSS Fraud Investigator NO group    | L3 Review Requested | Fraud: Pass - False Positive     |            | tss_g_fraud_iban    | Fraud      |

        @SWIFT_MX
        @EBE000320-5468
        Examples:
            | User Role                             | Status              | Outcome                          | Message ID       | Check Reason        | Match Type |
            | L1 TSS Investigator NO group          | L1 Review Requested | NSI - Vessel not Individual      | %SWIFT_MX_L1-RR% | tss_sanc_loc_n_name | Sanctions  |
            | L2 TSS Investigator NO group          | L2 Review Requested | Pass - Permissible Sectoral      | %SWIFT_MX_L2-RR% | tss_sanc_loc_n_name | Sanctions  |
            | L3 TSS Sanction Investigator NO group | L3 Review Requested | Sanctions: Pass - False Positive | %SWIFT_MX_L3-RR% | tss_sanc_loc_n_name | Sanctions  |
            | L3 TSS Fraud Investigator NO group    | L3 Review Requested | Fraud: Pass - False Positive     | %SWIFT_MX_L3-RR% | tss_l_fraud_iban    | Fraud      |

    @20-69
        @WLM
        @Sepa
        @Permissions
        @TssLevel3
        @Workflows
        @Positive
        @ChangingStatus
        @EBE000320-1620
    Scenario Outline: 20-69 Verify that a user with the <User Role> role can perform the <Action> action on WLM alerts (<Status Before> -> <Status After>, <Detection Check>)
        When I log into NetReveal as "<User Role>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field                  | value                  |
            | Created Between (From) | 01/01/2018             |
            | Type/Sub-Type          | Filtering Transactions |
            | Data Source            | SWIFT_MX               |
            | Alert Source           | Real Time              |
            | Active/Inactive        | Active                 |
            | Status                 | <Status Before>        |
        And I filter results by "Detection Check" column with "<Detection Check>" value
        And I open the first not locked alert from the search results list on All Alerts screen
        And I provide outcome "<Outcome>" for all matches
        And I perform the "<Action>" key action on the WLM SEPA RT Alert Details screen
        And I add a comment and select the Don't Send Email option on the EIM Action Comment screen
        Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA RT Alert Details screen
        And I am on Main Menu
        And I log out

        Examples:
            | User Role                                        | Detection Check | Status Before           | Action                          | Status After            | Outcome             |
            | L3 TSS International Units Investigator CN group | sanction        | L3 Pending              | Freeze                          | L3 Frozen               | Freeze              |
            | L3 TSS International Units Investigator CN group | sanction        | L3 Pending              | Request Review                  | L3 Review Requested     | Cancel              |
            | L3 TSS International Units Investigator CN group | sanction        | L3 Pending              | Request Advice                  | L3 Awaiting Advice      | Request Advice      |
            | L3 TSS International Units Investigator CN group | sanction        | L3 Pending              | Release                         | L3 Released             | Pass                |
            | L3 TSS International Units Investigator CN group | sanction        | L3 Awaiting Information | Info Received                   | L3 Information Received | Request Information |
            | L3 TSS International Units Investigator CN group | fraud           | L3 Awaiting Advice      | Advice Received                 | L3 Advice Received      | Request Advice      |
            | L3 TSS International Units Investigator CN group | fraud           | L3 Pending              | Seize                           | L3 Seized               | Seize               |
            | L3 TSS International Units Investigator CN group | fraud           | L3 Pending              | Request Transaction Information | L3 Awaiting Information | Request Information |
            | L3 TSS International Units Investigator CN group | fraud           | L3 Pending              | Cancel                          | L3 Cancelled            | Cancel              |


    @20-85
        @WLM
        @Sepa
        @EBE000320-2511
    Scenario Outline: 20-85 Verify that matches present in alert details but they are suppressed:
        When I log into NetReveal as "admin"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I sort by column: "Alert Identifier" in "DESC" order
        And I provide and submit a search criteria on All Alerts screen:
            | field         | value                  |
            | Alert Source  | Real Time              |
            | Type/Sub-Type | Filtering Transactions |
            | Message ID    | %<Msg Id>              |
            | Msg ID Filter | <Msg ID filter>        |
        And I open the first alert from the search results list on All Alerts screen
        Then I assert that following data is in All Matches section on Alert Details screen "<All Matches Data>"
        And I am on Main Menu
        And I log out

        @EBE000320-2926Regression
        Examples:
            | Msg Id                | All Matches Data                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
            | EBE000320-2511#001#p4 | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Mugabe Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Mugabe Free Text Match >= 85% Gabriel Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Mugabe Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |
            | EBE000320-2511#001#p3 | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Mugabe Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Mugabe Free Text Match >= 85% Gabriel Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Mugabe Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |
            | EBE000320-2511#001#p8 | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Mugabe Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Mugabe Free Text Match >= 85% Gabriel Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Mugabe Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |
            | EBE000320-2511#003#p4 | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Free Text Match >= 85% Gabriel Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
            | EBE000320-2511#003#p3 | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Free Text Match >= 85% Gabriel Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
            | EBE000320-2511#003#p8 | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Free Text Match >= 85% Gabriel Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
            | EBE000320-2511#004#p4 | [{'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksandr Viktorovich Galkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovich Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovych Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match &g…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovich Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovych Halkin…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovich Galkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksander Viktorovich Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Alexander Viktorovich Galkin creditor_name = Aleksandr Viktorovich Galk…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksandr Galkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksander Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Oleksandr Galkin…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksandr V Galkin', 'Outcome Comment': 'Not presented for review'}] |
            | EBE000320-2511#004#p3 | [{'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksandr Viktorovich Galkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovich Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovych Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match &g…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovich Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovych Halkin…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovich Galkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksander Viktorovich Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Alexander Viktorovich Galkin creditor_name = Aleksandr Viktorovich Galk…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksandr Galkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksander Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Oleksandr Galkin…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksandr V Galkin', 'Outcome Comment': 'Not presented for review'}] |
            | EBE000320-2511#004#p8 | [{'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksandr Viktorovich Galkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovich Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovych Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match &g…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovich Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovych Halkin…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Viktorovich Galkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksander Viktorovich Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Alexander Viktorovich Galkin creditor_name = Aleksandr Viktorovich Galk…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksandr Galkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksander Galkin creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Oleksandr Galkin…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Viktorovich Galkin Free Text Match >= 85% Aleksandr V Galkin', 'Outcome Comment': 'Not presented for review'}] |
            | EBE000320-2511#005#p4 | [{'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksandr Galkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksander Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Alexandr Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Te…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksandr V Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Oleksandr V Halkin…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksandr V Galkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksander V Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Oleksander V Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin F…', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |
            | EBE000320-2511#005#p3 | [{'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksandr Galkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksander Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Alexandr Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Te…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksandr V Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Oleksandr V Halkin…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksandr V Galkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksander V Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Oleksander V Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin F…', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |
            | EBE000320-2511#005#p8 | [{'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksandr Galkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksander Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Alexandr Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Te…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksandr V Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Oleksandr V Halkin…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksandr V Galkin', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksander V Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Oleksander V Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin F…', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |
            | EBE000320-2511#006#p4 | [{'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala Mustafa Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Talal Mustafa Tlass…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafá Tlas creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tlass Tala…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Talal Tlass…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Talal Mustafa Tlass', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa T Tala creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala M Tlass…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala M Tlass', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Talal Tlass', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                     |
            | EBE000320-2511#006#p3 | [{'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala Mustafa Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Talal Mustafa Tlass…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafá Tlas creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tlass Tala…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Talal Tlass…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Talal Mustafa Tlass', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa T Tala creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala M Tlass…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala M Tlass', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Talal Tlass', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                     |
            | EBE000320-2511#006#p8 | [{'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala Mustafa Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Talal Mustafa Tlass…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafá Tlas creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tlass Tala…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Talal Tlass…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Talal Mustafa Tlass', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa T Tala creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala M Tlass…', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala M Tlass', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Talal Tlass', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                     |
            | EBE000320-2511#008#p4 | [{'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Gabriel Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Gabriel Free Text Match >= 85% Gabriel Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Gabriel Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
            | EBE000320-2511#008#p3 | [{'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Gabriel Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Gabriel Free Text Match >= 85% Gabriel Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Gabriel Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
            | EBE000320-2511#008#p8 | [{'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Gabriel Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Gabriel Free Text Match >= 85% Gabriel Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Gabriel Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
            | EBE000320-2511#009#p4 | [{'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |
            | EBE000320-2511#009#p3 | [{'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |
            | EBE000320-2511#009#p8 | [{'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |
            | EBE000320-2511#010#p4 | [{'Check Name': 'Creditor Name against Global Sanctions Entity Name', 'Match Data': 'creditor_name = Crimean Sea Ports Free Text Match >= 85% Crimean Ports', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Address Line against Global Sanctions Entity Name', 'Match Data': 'creditor_address_line = Yamal 300 Free Text Match >= 85% Yamal-300', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |
            | EBE000320-2511#010#p3 | [{'Check Name': 'Creditor Name against Global Sanctions Entity Name', 'Match Data': 'creditor_name = Crimean Sea Ports Free Text Match >= 85% Crimean Ports', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Address Line against Global Sanctions Entity Name', 'Match Data': 'creditor_address_line = Yamal 300 Free Text Match >= 85% Yamal-300', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |
            | EBE000320-2511#010#p8 | [{'Check Name': 'Creditor Name against Global Sanctions Entity Name', 'Match Data': 'creditor_name = Crimean Sea Ports Free Text Match >= 85% Crimean Ports', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Address Line against Global Sanctions Entity Name', 'Match Data': 'creditor_address_line = Yamal 300 Free Text Match >= 85% Yamal-300', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |
            | EBE000320-2511#011#p4 | [{'Check Name': 'Creditor Name against Local Sanctions Entity Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = IBDA C Free Text Match >= 85% IBDA-C', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Address Line against Local Sanctions Entity Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_address_line = Hromadskyy rukh Novorosiya Free Text Match >= 85% Novorossiya', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |
            | EBE000320-2511#011#p3 | [{'Check Name': 'Creditor Name against Local Sanctions Entity Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = IBDA C Free Text Match >= 85% IBDA-C', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Address Line against Local Sanctions Entity Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_address_line = Hromadskyy rukh Novorosiya Free Text Match >= 85% Novorossiya', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |
            | EBE000320-2511#011#p8 | [{'Check Name': 'Creditor Name against Local Sanctions Entity Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = IBDA C Free Text Match >= 85% IBDA-C', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Address Line against Local Sanctions Entity Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_address_line = Hromadskyy rukh Novorosiya Free Text Match >= 85% Novorossiya', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |
            | EBE000320-2511#012#p4 | [{'Check Name': 'Remittance Additional Information against Global Sanctions Aircraft Name', 'Match Data': 'remittance_additional_information = RA 02791 Free Text Match >= 85% RA-02791', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
            | EBE000320-2511#012#p3 | [{'Check Name': 'Remittance Additional Information against Global Sanctions Aircraft Name', 'Match Data': 'remittance_additional_information = RA 02791 Free Text Match >= 85% RA-02791', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
            | EBE000320-2511#012#p8 | [{'Check Name': 'Remittance Additional Information against Global Sanctions Aircraft Name', 'Match Data': 'remittance_additional_information = RA 02791 Free Text Match >= 85% RA-02791', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
            | EBE000320-2511#013#p4 | [{'Check Name': 'Remittance Additional Information against Local Sanctions Aircraft Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB remittance_additional_information = Orenair VQ-BTG Free Text Match >= 85% VQ-BTG', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
            | EBE000320-2511#013#p3 | [{'Check Name': 'Remittance Additional Information against Local Sanctions Aircraft Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB remittance_additional_information = Orenair VQ-BTG Free Text Match >= 85% VQ-BTG', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
            | EBE000320-2511#013#p8 | [{'Check Name': 'Remittance Additional Information against Local Sanctions Aircraft Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB remittance_additional_information = Orenair VQ-BTG Free Text Match >= 85% VQ-BTG', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
            | EBE000320-2511#014#p4 | [{'Check Name': 'Remittance Additional Information against Global Sanctions Ship Name', 'Match Data': 'remittance_additional_information = Transflot 02 Free Text Match >= 85% Transflot-02', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |
            | EBE000320-2511#014#p3 | [{'Check Name': 'Remittance Additional Information against Global Sanctions Ship Name', 'Match Data': 'remittance_additional_information = Transflot 02 Free Text Match >= 85% Transflot-02', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |
            | EBE000320-2511#014#p8 | [{'Check Name': 'Remittance Additional Information against Global Sanctions Ship Name', 'Match Data': 'remittance_additional_information = Transflot 02 Free Text Match >= 85% Transflot-02', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |
            | EBE000320-2511#015#p4 | [{'Check Name': 'Remittance Additional Information against Local Sanctions Ship Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB remittance_additional_information = Djebel Amilah Free Text Match >= 85% Jebel Amilah', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    |
            | EBE000320-2511#015#p3 | [{'Check Name': 'Remittance Additional Information against Local Sanctions Ship Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB remittance_additional_information = Djebel Amilah Free Text Match >= 85% Jebel Amilah', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    |
            | EBE000320-2511#015#p8 | [{'Check Name': 'Remittance Additional Information against Local Sanctions Ship Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB remittance_additional_information = Djebel Amilah Free Text Match >= 85% Jebel Amilah', 'Outcome Comment': 'Not presented for review'}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    |

        @EBE000320-3059
        Examples:
            | Msg Id | Msg ID filter              | All Matches Data                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
            |        | EBE000320-3059_pacs003#001 | [{'Check Name': 'Creditor Contact Details Name against Global Sanctions Individual Name', 'Match Data': 'creditor_contact_details_name = Robert > Gabriel < Mugabe Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Contact Details Name against Global Sanctions Individual Name', 'Match Data': 'creditor_contact_details_name = Robert > Gabriel < Mugabe Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': 'Not presented for review'},  {'Check Name': 'Creditor Contact Details Name against Global Sanctions Individual Name', 'Match Data': 'creditor_contact_details_name = Robert > Gabriel < Mugabe Free Text Match >= 85% Gabriel Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert & Gabriel & Mugabe Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert & Gabriel & Mugabe Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert & Gabriel & Mugabe Free Text Match >= 85% Gabriel Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Ultimate Creditor Name against Global Sanctions Individual Name', 'Match Data': 'ultimate_creditor_name = Robert " Gabriel \' Mugabe Free Text Match >= 85% Gabriel Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Ultimate Creditor Name against Global Sanctions Individual Name', 'Match Data': 'ultimate_creditor_name = Robert " Gabriel \' Mugabe Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Ultimate Creditor Name against Global Sanctions Individual Name', 'Match Data': 'ultimate_creditor_name = Robert " Gabriel \' Mugabe Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}] |
            |        | EBE000320-3059_pacs004#001 | [{'Check Name': 'Creditor Contact Details Name against Global Sanctions Individual Name', 'Match Data': 'creditor_contact_details_name = Robert > Gabriel < Mugabe Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Contact Details Name against Global Sanctions Individual Name', 'Match Data': 'creditor_contact_details_name = Robert > Gabriel < Mugabe Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': 'Not presented for review'},  {'Check Name': 'Creditor Contact Details Name against Global Sanctions Individual Name', 'Match Data': 'creditor_contact_details_name = Robert > Gabriel < Mugabe Free Text Match >= 85% Gabriel Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert & Gabriel & Mugabe Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert & Gabriel & Mugabe Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert & Gabriel & Mugabe Free Text Match >= 85% Gabriel Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Ultimate Creditor Name against Global Sanctions Individual Name', 'Match Data': 'ultimate_creditor_name = Robert " Gabriel \' Mugabe Free Text Match >= 85% Gabriel Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Ultimate Creditor Name against Global Sanctions Individual Name', 'Match Data': 'ultimate_creditor_name = Robert " Gabriel \' Mugabe Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Ultimate Creditor Name against Global Sanctions Individual Name', 'Match Data': 'ultimate_creditor_name = Robert " Gabriel \' Mugabe Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}] |
            |        | EBE000320-3059_pacs008#001 | [{'Check Name': 'Creditor Contact Details Name against Global Sanctions Individual Name', 'Match Data': 'creditor_contact_details_name = Robert > Gabriel < Mugabe Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Contact Details Name against Global Sanctions Individual Name', 'Match Data': 'creditor_contact_details_name = Robert > Gabriel < Mugabe Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': 'Not presented for review'},  {'Check Name': 'Creditor Contact Details Name against Global Sanctions Individual Name', 'Match Data': 'creditor_contact_details_name = Robert > Gabriel < Mugabe Free Text Match >= 85% Gabriel Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert & Gabriel & Mugabe Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert & Gabriel & Mugabe Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert & Gabriel & Mugabe Free Text Match >= 85% Gabriel Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Ultimate Creditor Name against Global Sanctions Individual Name', 'Match Data': 'ultimate_creditor_name = Robert " Gabriel \' Mugabe Free Text Match >= 85% Gabriel Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Ultimate Creditor Name against Global Sanctions Individual Name', 'Match Data': 'ultimate_creditor_name = Robert " Gabriel \' Mugabe Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': 'Not presented for review'}, {'Check Name': 'Ultimate Creditor Name against Global Sanctions Individual Name', 'Match Data': 'ultimate_creditor_name = Robert " Gabriel \' Mugabe Free Text Match >= 85% Robert G Mugabe', 'Outcome Comment': 'Not presented for review'}] |

    @20-86
        @WLM
        @Sepa
        @EBE000320-2511
    Scenario Outline: 20-86 Verify that matches present in alert details and are not suppressed:
        When I log into NetReveal as "admin"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I sort by column: "Alert Identifier" in "DESC" order
        And I provide and submit a search criteria on All Alerts screen:
            | field         | value                  |
            | Alert Source  | Real Time              |
            | Type/Sub-Type | Filtering Transactions |
            | Message ID    | %<Msg Id>              |
            | Msg ID Filter | <Msg ID filter>        |
        And I open the first alert from the search results list on All Alerts screen
        Then I assert that following data is in All Matches section on Alert Details screen "<All Matches Data>"
        And I am on Main Menu
        And I log out

        @EBE000320-2926Regression
        Examples:
            | Msg Id                | All Matches Data                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
            | EBE000320-2511#001#p4 | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Mugabe Free Text Match >= 85% Robert Gabriel Mugabe', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
            | EBE000320-2511#001#p3 | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Mugabe Free Text Match >= 85% Robert Gabriel Mugabe', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
            | EBE000320-2511#001#p8 | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Mugabe Free Text Match >= 85% Robert Gabriel Mugabe', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
            | EBE000320-2511#002#p4 | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Sahib Hottak Free Text Match >= 85% Sahib', 'Outcome Comment': ''}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Sahib Hottak Free Text Match >= 85% Hottak Sahib creditor_name = Sahib Hottak Free Text Match >= 85% Sahib Hottak', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
            | EBE000320-2511#002#p3 | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Sahib Hottak Free Text Match >= 85% Sahib', 'Outcome Comment': ''}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Sahib Hottak Free Text Match >= 85% Hottak Sahib creditor_name = Sahib Hottak Free Text Match >= 85% Sahib Hottak', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
            | EBE000320-2511#002#p8 | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Sahib Hottak Free Text Match >= 85% Sahib', 'Outcome Comment': ''}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Sahib Hottak Free Text Match >= 85% Hottak Sahib creditor_name = Sahib Hottak Free Text Match >= 85% Sahib Hottak', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
            | EBE000320-2511#003#p4 | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Free Text Match >= 85% Robert Gabriel Mugabe', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
            | EBE000320-2511#003#p3 | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Free Text Match >= 85% Robert Gabriel Mugabe', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
            | EBE000320-2511#003#p8 | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert Mugabe Gabriel Free Text Match >= 85% Robert Gabriel Mugabe', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
            | EBE000320-2511#005#p4 | [{'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksandr Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Oleksandr Halkin…', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
            | EBE000320-2511#005#p3 | [{'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksandr Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Oleksandr Halkin…', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
            | EBE000320-2511#005#p8 | [{'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Aleksandr Galkin creditor_name = Aleksandr Galkin Oleksandr Halkin Free Text Match >= 85% Oleksandr Halkin…', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
            | EBE000320-2511#006#p4 | [{'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tala creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Talal creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala Tlas creditor_name = Mustafa …', 'Outcome Comment': ''}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlas Talal creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass Tala creditor_…', 'Outcome Comment': ''}]                                                        |
            | EBE000320-2511#006#p3 | [{'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tala creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Talal creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala Tlas creditor_name = Mustafa …', 'Outcome Comment': ''}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlas Talal creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass Tala creditor_…', 'Outcome Comment': ''}]                                                        |
            | EBE000320-2511#006#p8 | [{'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tala creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Talal creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Tala Tlas creditor_name = Mustafa …', 'Outcome Comment': ''}, {'Check Name': 'Creditor Name against Local Sanctions Individual Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlas Talal creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass creditor_name = Mustafa Tlass Tala Free Text Match >= 85% Mustafa Tlass Tala creditor_…', 'Outcome Comment': ''}]                                                        |
            | EBE000320-2511#007#p4 | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Sahib Hottak Free Text Match >= 85% Sahib', 'Outcome Comment': ''}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Sahib Hottak Free Text Match >= 85% Hottak Sahib creditor_name = Sahib Hottak Free Text Match >= 85% Sahib Hottak', 'Outcome Comment': ''}, {'Check Name': 'Ultimate Creditor Name against Global Sanctions Individual Name', 'Match Data': 'ultimate_creditor_name = Sahib Hottak Free Text Match >= 85% Sahib', 'Outcome Comment': ''}, {'Check Name': 'Ultimate Creditor Name against Global Sanctions Individual Name', 'Match Data': 'ultimate_creditor_name = Sahib Hottak Free Text Match >= 85% Hottak Sahib ultimate_creditor_name = Sahib Hottak Free Text Match >= 85% Sahib Hottak', 'Outcome Comment': ''}] |
            | EBE000320-2511#007#p3 | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Sahib Hottak Free Text Match >= 85% Sahib', 'Outcome Comment': ''}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Sahib Hottak Free Text Match >= 85% Hottak Sahib creditor_name = Sahib Hottak Free Text Match >= 85% Sahib Hottak', 'Outcome Comment': ''}, {'Check Name': 'Ultimate Creditor Name against Global Sanctions Individual Name', 'Match Data': 'ultimate_creditor_name = Sahib Hottak Free Text Match >= 85% Sahib', 'Outcome Comment': ''}, {'Check Name': 'Ultimate Creditor Name against Global Sanctions Individual Name', 'Match Data': 'ultimate_creditor_name = Sahib Hottak Free Text Match >= 85% Hottak Sahib ultimate_creditor_name = Sahib Hottak Free Text Match >= 85% Sahib Hottak', 'Outcome Comment': ''}] |
            | EBE000320-2511#007#p8 | [{'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Sahib Hottak Free Text Match >= 85% Sahib', 'Outcome Comment': ''}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Sahib Hottak Free Text Match >= 85% Hottak Sahib creditor_name = Sahib Hottak Free Text Match >= 85% Sahib Hottak', 'Outcome Comment': ''}, {'Check Name': 'Ultimate Creditor Name against Global Sanctions Individual Name', 'Match Data': 'ultimate_creditor_name = Sahib Hottak Free Text Match >= 85% Sahib', 'Outcome Comment': ''}, {'Check Name': 'Ultimate Creditor Name against Global Sanctions Individual Name', 'Match Data': 'ultimate_creditor_name = Sahib Hottak Free Text Match >= 85% Hottak Sahib ultimate_creditor_name = Sahib Hottak Free Text Match >= 85% Sahib Hottak', 'Outcome Comment': ''}] |
            | EBE000320-2511#008#p4 | [{'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Gabriel Free Text Match >= 85% Robert Gabriel Mugabe', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
            | EBE000320-2511#008#p3 | [{'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Gabriel Free Text Match >= 85% Robert Gabriel Mugabe', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
            | EBE000320-2511#008#p8 | [{'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Gabriel Free Text Match >= 85% Robert Gabriel Mugabe', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
            | EBE000320-2511#009#p4 | [{'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
            | EBE000320-2511#009#p3 | [{'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
            | EBE000320-2511#009#p8 | [{'Check Name': 'Creditor Address Line against Global Sanctions Individual Name', 'Match Data': 'creditor_address_line = Robert Mugabe Free Text Match >= 85% Robert Mugabe', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
            | EBE000320-2511#010#p4 | [{'Check Name': 'Creditor Name against Global Sanctions Entity Name', 'Match Data': 'creditor_name = Crimean Sea Ports Free Text Match >= 85% Crimean Sea Ports', 'Outcome Comment': ''}, {'Check Name': 'Creditor Address Line against Global Sanctions Entity Name', 'Match Data': 'creditor_address_line = Yamal 300 Free Text Match >= 85% Yamal 300', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
            | EBE000320-2511#010#p3 | [{'Check Name': 'Creditor Name against Global Sanctions Entity Name', 'Match Data': 'creditor_name = Crimean Sea Ports Free Text Match >= 85% Crimean Sea Ports', 'Outcome Comment': ''}, {'Check Name': 'Creditor Address Line against Global Sanctions Entity Name', 'Match Data': 'creditor_address_line = Yamal 300 Free Text Match >= 85% Yamal 300', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
            | EBE000320-2511#010#p8 | [{'Check Name': 'Creditor Name against Global Sanctions Entity Name', 'Match Data': 'creditor_name = Crimean Sea Ports Free Text Match >= 85% Crimean Sea Ports', 'Outcome Comment': ''}, {'Check Name': 'Creditor Address Line against Global Sanctions Entity Name', 'Match Data': 'creditor_address_line = Yamal 300 Free Text Match >= 85% Yamal 300', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
            | EBE000320-2511#011#p4 | [{'Check Name': 'Creditor Name against Local Sanctions Entity Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = IBDA C Free Text Match >= 85% IBDA C', 'Outcome Comment': ''}, {'Check Name': 'Creditor Address Line against Local Sanctions Entity Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_address_line = Hromadskyy rukh Novorosiya Free Text Match >= 85% Hromadskyy rukh Novorosiya', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                        |
            | EBE000320-2511#011#p3 | [{'Check Name': 'Creditor Name against Local Sanctions Entity Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = IBDA C Free Text Match >= 85% IBDA C', 'Outcome Comment': ''}, {'Check Name': 'Creditor Address Line against Local Sanctions Entity Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_address_line = Hromadskyy rukh Novorosiya Free Text Match >= 85% Hromadskyy rukh Novorosiya', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                        |
            | EBE000320-2511#011#p8 | [{'Check Name': 'Creditor Name against Local Sanctions Entity Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_name = IBDA C Free Text Match >= 85% IBDA C', 'Outcome Comment': ''}, {'Check Name': 'Creditor Address Line against Local Sanctions Entity Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB creditor_address_line = Hromadskyy rukh Novorosiya Free Text Match >= 85% Hromadskyy rukh Novorosiya', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                        |
            | EBE000320-2511#012#p4 | [{'Check Name': 'Remittance Additional Information against Global Sanctions Aircraft Name', 'Match Data': 'remittance_additional_information = RA 02791 Free Text Match >= 85% RA 02791', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
            | EBE000320-2511#012#p3 | [{'Check Name': 'Remittance Additional Information against Global Sanctions Aircraft Name', 'Match Data': 'remittance_additional_information = RA 02791 Free Text Match >= 85% RA 02791', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
            | EBE000320-2511#012#p8 | [{'Check Name': 'Remittance Additional Information against Global Sanctions Aircraft Name', 'Match Data': 'remittance_additional_information = RA 02791 Free Text Match >= 85% RA 02791', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
            | EBE000320-2511#013#p4 | [{'Check Name': 'Remittance Additional Information against Local Sanctions Aircraft Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB remittance_additional_information = Orenair VQ-BTG Free Text Match >= 85% Orenair VQ-BTG', 'Outcome Comment': ''}, {'Check Name': 'Remittance Additional Information against Local Sanctions Aircraft Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB remittance_additional_information = Orenair VQ-BTG Free Text Match >= 85% Orenair VQ-BTS', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                            |
            | EBE000320-2511#013#p3 | [{'Check Name': 'Remittance Additional Information against Local Sanctions Aircraft Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB remittance_additional_information = Orenair VQ-BTG Free Text Match >= 85% Orenair VQ-BTG', 'Outcome Comment': ''}, {'Check Name': 'Remittance Additional Information against Local Sanctions Aircraft Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB remittance_additional_information = Orenair VQ-BTG Free Text Match >= 85% Orenair VQ-BTS', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                            |
            | EBE000320-2511#013#p8 | [{'Check Name': 'Remittance Additional Information against Local Sanctions Aircraft Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB remittance_additional_information = Orenair VQ-BTG Free Text Match >= 85% Orenair VQ-BTG', 'Outcome Comment': ''}, {'Check Name': 'Remittance Additional Information against Local Sanctions Aircraft Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB remittance_additional_information = Orenair VQ-BTG Free Text Match >= 85% Orenair VQ-BTS', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                            |
            | EBE000320-2511#014#p4 | [{'Check Name': 'Remittance Additional Information against Global Sanctions Ship Name', 'Match Data': 'remittance_additional_information = Transflot 02 Free Text Match >= 85% Transflot 02', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
            | EBE000320-2511#014#p3 | [{'Check Name': 'Remittance Additional Information against Global Sanctions Ship Name', 'Match Data': 'remittance_additional_information = Transflot 02 Free Text Match >= 85% Transflot 02', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
            | EBE000320-2511#014#p8 | [{'Check Name': 'Remittance Additional Information against Global Sanctions Ship Name', 'Match Data': 'remittance_additional_information = Transflot 02 Free Text Match >= 85% Transflot 02', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
            | EBE000320-2511#015#p4 | [{'Check Name': 'Remittance Additional Information against Local Sanctions Ship Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB remittance_additional_information = Djebel Amilah Free Text Match >= 85% Djebel Amilah', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
            | EBE000320-2511#015#p3 | [{'Check Name': 'Remittance Additional Information against Local Sanctions Ship Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB remittance_additional_information = Djebel Amilah Free Text Match >= 85% Djebel Amilah', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
            | EBE000320-2511#015#p8 | [{'Check Name': 'Remittance Additional Information against Local Sanctions Ship Name', 'Match Data': 'organisation = GB Restrictive Exact Match (Evaluate last) GB remittance_additional_information = Djebel Amilah Free Text Match >= 85% Djebel Amilah', 'Outcome Comment': ''}]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |

        @EBE000320-3059
        Examples:
            | Msg Id | Msg ID filter              | All Matches Data                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |
            |        | EBE000320-3059_pacs003#001 | [{'Check Name': 'Creditor Contact Details Name against Global Sanctions Individual Name', 'Match Data': 'creditor_contact_details_name = Robert > Gabriel < Mugabe Free Text Match >= 85% Robert Gabriel Mugabe', 'Outcome Comment': ''}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert & Gabriel & Mugabe Free Text Match >= 85% Robert Gabriel Mugabe', 'Outcome Comment': ''}, {'Check Name': 'Ultimate Creditor Name against Global Sanctions Individual Name', 'Match Data': 'ultimate_creditor_name = Robert " Gabriel \' Mugabe Free Text Match >= 85% Robert Gabriel Mugabe', 'Outcome Comment': ''}] |
            |        | EBE000320-3059_pacs004#001 | [{'Check Name': 'Creditor Contact Details Name against Global Sanctions Individual Name', 'Match Data': 'creditor_contact_details_name = Robert > Gabriel < Mugabe Free Text Match >= 85% Robert Gabriel Mugabe', 'Outcome Comment': ''}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert & Gabriel & Mugabe Free Text Match >= 85% Robert Gabriel Mugabe', 'Outcome Comment': ''}, {'Check Name': 'Ultimate Creditor Name against Global Sanctions Individual Name', 'Match Data': 'ultimate_creditor_name = Robert " Gabriel \' Mugabe Free Text Match >= 85% Robert Gabriel Mugabe', 'Outcome Comment': ''}] |
            |        | EBE000320-3059_pacs008#001 | [{'Check Name': 'Creditor Contact Details Name against Global Sanctions Individual Name', 'Match Data': 'creditor_contact_details_name = Robert > Gabriel < Mugabe Free Text Match >= 85% Robert Gabriel Mugabe', 'Outcome Comment': ''}, {'Check Name': 'Creditor Name against Global Sanctions Individual Name', 'Match Data': 'creditor_name = Robert & Gabriel & Mugabe Free Text Match >= 85% Robert Gabriel Mugabe', 'Outcome Comment': ''}, {'Check Name': 'Ultimate Creditor Name against Global Sanctions Individual Name', 'Match Data': 'ultimate_creditor_name = Robert " Gabriel \' Mugabe Free Text Match >= 85% Robert Gabriel Mugabe', 'Outcome Comment': ''}] |

    @20-87
        @WLM
        @Sepa
        @EBE000320-2511
        @EBE000320-3252
    Scenario Outline: 20-87 Verify that audit log is properly populated for suppressed matches
        When I log into NetReveal as "admin"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I sort by column: "Alert Identifier" in "DESC" order
        And I provide and submit a search criteria on All Alerts screen:
            | field         | value                  |
            | Alert Source  | Real Time              |
            | Type/Sub-Type | Filtering Transactions |
            | Message ID    | %<Msg Id>              |
        And I open the first alert from the search results list on All Alerts screen
        And I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
        Then I assert that there are following audit log comments: "<Comments>"
        And I am on Main Menu
        And I log out

        Examples:
            | Msg Id                | Comments                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
            | EBE000320-2511#001#p8 | Not presented for review - substring match: creditor_name = "Robert Mugabe Gabriel Mugabe" matched FACTIVA PFA UID 207763: Robert Mugabe (100.0 %),Not presented for review - substring match: creditor_name = "Robert Mugabe Gabriel Mugabe" matched FACTIVA PFA UID 207763: Gabriel Mugabe (100.0 %),Not presented for review - substring match: creditor_name = "Robert Mugabe Gabriel Mugabe" matched FACTIVA PFA UID 207763: Robert G Mugabe (92.3 %)                                                                |
            | EBE000320-2511#007#p4 | Not presented for review - duplicate match: creditor_name = "Sahib Hottak" matched FACTIVA PFA UID 40691: Sahib Hottak (100.0 %),Not presented for review - duplicate match: ultimate_creditor_name = "Sahib Hottak" matched FACTIVA PFA UID 40691: Sahib Hottak (100.0 %)                                                                                                                                                                                                                                                |
            | EBE000320-2511#004#p3 | Not presented for review - lower percentage match: creditor_name = "Aleksandr Viktorovich Galkin" matched FACTIVA PFA UID 949637: Oleksander Viktorovych Galkin (88.9 %),Not presented for review - lower percentage match: creditor_name = "Aleksandr Viktorovich Galkin" matched FACTIVA PFA UID 949637: Oleksander Viktorovych Halkin (85.2 %),Not presented for review - lower percentage match: creditor_name = "Aleksandr Viktorovich Galkin" matched FACTIVA PFA UID 949637: Oleksandr Viktorovych Galkin (92.3 %) |

    @20-90
        @WLM
        @Sepa
        @Screens
        @Positive
    Scenario Outline: 20-90 Verify that user with <User Role> role is able to confirm review for all matches
        When I log into NetReveal as "<User Role>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "<View>"
        And I provide and submit a search criteria on All Alerts screen:
            | field           | value                  |
            | Alert Source    | Real Time              |
            | Type/Sub-Type   | Filtering Transactions |
            | Active/Inactive | Active                 |
            | Status          | <Alert Status>         |
            | Message ID      | <Msg Id>               |
        Then I assert that I see at least one alert in Matching Alerts section on All Alerts screen
        When I open the first not locked alert from the search results list on All Alerts screen
        Then I confirm the review if the alert is in the Review Requested status on the WLM SEPA RT Alert Details screen
        And I am on Main Menu
        And I log out

        @EBE000320-3014
        Examples:
            | User Role                          | View                         | Alert Status        | Msg Id                   |
            | L3 TSS Sanction Investigator group | Watch List Manager Sanctions | L3 Review Requested | 3014_3015_loc_matches_dk |
        @EBE000320-3014Regression
        Examples:
            | User Role                          | View                         | Alert Status        | Msg Id                 |
            | L3 TSS Sanction Investigator group | Watch List Manager Sanctions | L3 Review Requested | 3014_no_loc_matches_dk |
            | L3 TSS Fraud Investigator group    | Watch List Manager Fraud     | L3 Review Requested | 3014_fraud_matches_dk  |

    @20-115
        @Functional
        @Positive
        @Workflows
        @BasePlat
        @Permissions
        @WLM
        @SWIFT
        @ChangingStatus
    Scenario Outline: 20-115 Verify that "<User>" user can perform "<Action>" action on WLM SWIFT <Source> Alert Details screen (<Status Before> -> <Status After>, match: <Match>, org unit: <Org Unit>, 4-eyes: <4-eyes>)
        When I log into NetReveal as "<User>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field                  | value           |
            | Created Between (From) | 01/01/2018      |
            | Alert Source           | <Source>        |
            | Message ID             | <Message ID>    |
            | Organization Unit      | <Org Unit>      |
            | Check Reason           | <Check Reason>  |
            | Active/Inactive        | Active          |
            | Status                 | <Status Before> |
        And I open the first not locked alert from the search results list on All Alerts screen
        And I provide outcome "<Outcome>" for all matches
        And I perform the "<Action>" key action on the WLM SWIFT Alert Details screen
        And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
        Then I assert that the alert workflow status is "<Status After>" on the WLM SWIFT Alert Details screen
        And I am on Main Menu
        And I log out

        @EBE000320-4315_OFF
        Examples:
            | User                                  | Action         | Status Before           | Status After        | Org Unit           | Outcome                            | Check Reason        | Message ID | Source    | Match     | 4-eyes |
            | L1 TSS Investigator NO group          | Escalate       | L1 New                  | L2 Pending          | Nordea Bank Norway | Escalate to L2                     | tss_g_sanc_ind_name | %L1-N%     | Real Time | Sanctions | Off    |
            | L1 TSS Investigator NO group          | Escalate       | L1 New                  | L2 Pending          | Nordea Bank Norway | Escalate to L2                     | tss_g_fraud_iban    | %L1-N%     | Real Time | Fraud     | Off    |
            | L1 TSS Investigator NO group          | Request Review | L1 New                  | L1 Review Requested | Nordea Bank Norway | NSI - Vessel not Individual        | tss_g_sanc_ind_name | %L1-N%     | Real Time | Sanctions | Off    |
            | L1 TSS Trainee NO group               | Request Review | L1 New                  | L1 Review Requested | Nordea Bank Norway | NSI - Vessel not Individual        | tss_g_sanc_ind_name | %L1-N%     | Real Time | Sanctions | Off    |
            | L1 TSS Investigator NO group          | Release        | L1 New                  | L1 Released         | Nordea Bank Norway | NSI - Vessel not Individual        | tss_g_sanc_ind_name | %L1-N%     | Real Time | Sanctions | Off    |

            | L2 TSS Investigator NO group          | Escalate       | L2 Pending              | L3 Pending          | Nordea Bank Norway | Escalate to L3                     | tss_g_sanc_ind_name | %L2-P%     | Real Time | Sanctions | Off    |
            | L2 TSS Investigator NO group          | Escalate       | L2 Pending              | L3 Pending          | Nordea Bank Norway | Escalate to L3                     | tss_g_fraud_iban    | %L2-P%     | Real Time | Fraud     | Off    |
            | L2 TSS Investigator NO group          | Escalate       | L2 Awaiting Information | L3 Pending          | Nordea Bank Norway | Escalate to L3                     | tss_g_sanc_ind_name | %L2-AI%    | Real Time | Sanctions | Off    |
            | L2 TSS Investigator NO group          | Escalate       | L2 Information Received | L3 Pending          | Nordea Bank Norway | Escalate to L3                     | tss_g_sanc_ind_name | %L2-IR%    | Real Time | Sanctions | Off    |
            | L2 TSS Investigator NO group          | Request Review | L2 Pending              | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-P%     | Real Time | Sanctions | Off    |
            | L2 TSS Investigator NO group          | Request Review | L2 Awaiting Information | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-AI%    | Real Time | Sanctions | Off    |
            | L2 TSS Investigator NO group          | Request Review | L2 Information Received | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-IR%    | Real Time | Sanctions | Off    |
            | L2 TSS Trainee NO group               | Request Review | L2 Pending              | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-P%     | Real Time | Sanctions | Off    |
            | L2 TSS Trainee NO group               | Request Review | L2 Awaiting Information | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-AI%    | Real Time | Sanctions | Off    |
            | L2 TSS Trainee NO group               | Request Review | L2 Information Received | L2 Review Requested | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-IR%    | Real Time | Sanctions | Off    |
            | L2 TSS Investigator NO group          | Release        | L2 Pending              | L2 Released         | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-P%     | Real Time | Sanctions | Off    |
            | L2 TSS Investigator NO group          | Release        | L2 Awaiting Information | L2 Released         | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-AI%    | Real Time | Sanctions | Off    |
            | L2 TSS Investigator NO group          | Release        | L2 Information Received | L2 Released         | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-IR%    | Real Time | Sanctions | Off    |

            | L3 TSS Sanction Investigator NO group | Request Review | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive   | tss_g_sanc_ind_name | %L3-P%     | Real Time | Sanctions | Off    |
            | L3 TSS Sanction Investigator NO group | Request Review | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive   | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Sanctions | Off    |
            | L3 TSS Sanction Investigator NO group | Request Review | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive   | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Sanctions | Off    |
            | L3 TSS Sanction Investigator NO group | Request Review | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive   | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Sanctions | Off    |
            | L3 TSS Fraud Investigator NO group    | Request Review | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive       | tss_g_fraud_iban    | %L3-P%     | Real Time | Fraud     | Off    |
            | L3 TSS Fraud Investigator NO group    | Request Review | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive       | tss_g_fraud_iban    | %L3-AI%    | Real Time | Fraud     | Off    |
            | L3 TSS Fraud Investigator NO group    | Request Review | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive       | tss_g_fraud_iban    | %L3-AR%    | Real Time | Fraud     | Off    |
            | L3 TSS Fraud Investigator NO group    | Request Review | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive       | tss_g_fraud_iban    | %L3-IR%    | Real Time | Fraud     | Off    |
            | L3 TSS Sanction Trainee NO group      | Request Review | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive   | tss_g_sanc_ind_name | %L3-P%     | Real Time | Sanctions | Off    |
            | L3 TSS Sanction Trainee NO group      | Request Review | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive   | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Sanctions | Off    |
            | L3 TSS Sanction Trainee NO group      | Request Review | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive   | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Sanctions | Off    |
            | L3 TSS Sanction Trainee NO group      | Request Review | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Sanctions: Pass - False Positive   | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Sanctions | Off    |
            | L3 TSS Fraud Trainee NO group         | Request Review | L3 Pending              | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive       | tss_g_fraud_iban    | %L3-P%     | Real Time | Fraud     | Off    |
            | L3 TSS Fraud Trainee NO group         | Request Review | L3 Awaiting Information | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive       | tss_g_fraud_iban    | %L3-AI%    | Real Time | Fraud     | Off    |
            | L3 TSS Fraud Trainee NO group         | Request Review | L3 Advice Received      | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive       | tss_g_fraud_iban    | %L3-AR%    | Real Time | Fraud     | Off    |
            | L3 TSS Fraud Trainee NO group         | Request Review | L3 Information Received | L3 Review Requested | Nordea Bank Norway | Fraud: Pass - False Positive       | tss_g_fraud_iban    | %L3-IR%    | Real Time | Fraud     | Off    |
            | L3 TSS Sanction Investigator NO group | Cancel         | L3 Pending              | L3 Cancelled        | Nordea Bank Norway | Sanctions: Cancel - Company Policy | tss_g_sanc_ind_name | %L3-P%     | Real Time | Sanctions | Off    |
            | L3 TSS Sanction Investigator NO group | Cancel         | L3 Awaiting Information | L3 Cancelled        | Nordea Bank Norway | Sanctions: Cancel - Company Policy | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Sanctions | Off    |
            | L3 TSS Sanction Investigator NO group | Cancel         | L3 Advice Received      | L3 Cancelled        | Nordea Bank Norway | Sanctions: Cancel - Company Policy | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Sanctions | Off    |
            | L3 TSS Sanction Investigator NO group | Cancel         | L3 Information Received | L3 Cancelled        | Nordea Bank Norway | Sanctions: Cancel - Company Policy | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Sanctions | Off    |
            | L3 TSS Fraud Investigator NO group    | Cancel         | L3 Pending              | L3 Cancelled        | Nordea Bank Norway | Fraud: Cancel - Fraud Concern      | tss_g_fraud_iban    | %L3-P%     | Real Time | Fraud     | Off    |
            | L3 TSS Fraud Investigator NO group    | Cancel         | L3 Awaiting Information | L3 Cancelled        | Nordea Bank Norway | Fraud: Cancel - Fraud Concern      | tss_g_fraud_iban    | %L3-AI%    | Real Time | Fraud     | Off    |
            | L3 TSS Fraud Investigator NO group    | Cancel         | L3 Advice Received      | L3 Cancelled        | Nordea Bank Norway | Fraud: Cancel - Fraud Concern      | tss_g_fraud_iban    | %L3-AR%    | Real Time | Fraud     | Off    |
            | L3 TSS Fraud Investigator NO group    | Cancel         | L3 Information Received | L3 Cancelled        | Nordea Bank Norway | Fraud: Cancel - Fraud Concern      | tss_g_fraud_iban    | %L3-IR%    | Real Time | Fraud     | Off    |
            | L3 TSS Sanction Investigator NO group | Freeze         | L3 Pending              | L3 Frozen           | Nordea Bank Norway | Sanctions: Freeze                  | tss_g_sanc_ind_name | %L3-P%     | Real Time | Sanctions | Off    |
            | L3 TSS Sanction Investigator NO group | Freeze         | L3 Awaiting Information | L3 Frozen           | Nordea Bank Norway | Sanctions: Freeze                  | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Sanctions | Off    |
            | L3 TSS Sanction Investigator NO group | Freeze         | L3 Advice Received      | L3 Frozen           | Nordea Bank Norway | Sanctions: Freeze                  | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Sanctions | Off    |
            | L3 TSS Sanction Investigator NO group | Freeze         | L3 Information Received | L3 Frozen           | Nordea Bank Norway | Sanctions: Freeze                  | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Sanctions | Off    |
            | L3 TSS Fraud Investigator NO group    | Seize          | L3 Pending              | L3 Seized           | Nordea Bank Norway | Fraud: Seize                       | tss_g_fraud_iban    | %L3-P%     | Real Time | Fraud     | Off    |
            | L3 TSS Fraud Investigator NO group    | Seize          | L3 Awaiting Information | L3 Seized           | Nordea Bank Norway | Fraud: Seize                       | tss_g_fraud_iban    | %L3-AI%    | Real Time | Fraud     | Off    |
            | L3 TSS Fraud Investigator NO group    | Seize          | L3 Advice Received      | L3 Seized           | Nordea Bank Norway | Fraud: Seize                       | tss_g_fraud_iban    | %L3-AR%    | Real Time | Fraud     | Off    |
            | L3 TSS Fraud Investigator NO group    | Seize          | L3 Information Received | L3 Seized           | Nordea Bank Norway | Fraud: Seize                       | tss_g_fraud_iban    | %L3-IR%    | Real Time | Fraud     | Off    |


    @20-116
        @Functional
        @Positive
        @Workflows
        @BasePlat
        @Permissions
        @WLM
        @SWIFT
        @ChangingStatus
    Scenario Outline: 20-116 Verify that "<User>" user can perform "<Action>" action on WLM SWIFT <Source> Alert Details screen (<Status Before> -> <Status After>, match: <Match>, org unit: <Org Unit>, 4-eyes: <4-eyes>)
        When I log into NetReveal as "<User>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field                  | value           |
            | Created Between (From) | 01/01/2018      |
            | Alert Source           | <Source>        |
            | Message ID             | <Message ID>    |
            | Organization Unit      | <Org Unit>      |
            | Check Reason           | <Check Reason>  |
            | Active/Inactive        | Active          |
            | Status                 | <Status Before> |
        And I open the first not locked alert from the search results list on All Alerts screen
        And I provide outcome "<Outcome>" for all matches
        And I confirm the review for all matches on the WLM SWIFT Alert Details screen
        And I perform the "<Action>" key action on the WLM SWIFT Alert Details screen
        And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
        Then I assert that the alert workflow status is "<Status After>" on the WLM SWIFT Alert Details screen
        And I am on Main Menu
        And I log out

        @EBE000320-4315_OFF
        Examples:
            | User                                  | Action   | Status Before       | Status After | Org Unit           | Outcome                            | Check Reason        | Message ID | Source    | Match     | 4-eyes |
            | L1 TSS Investigator NO group          | Escalate | L1 Review Requested | L2 Pending   | Nordea Bank Norway | Escalate to L2                     | tss_g_sanc_ind_name | %L1-RR%    | Real Time | Sanctions | Off    |
            | L1 TSS Investigator NO group          | Release  | L1 Review Requested | L1 Released  | Nordea Bank Norway | NSI - Vessel not Individual        | tss_g_sanc_ind_name | %L1-RR%    | Real Time | Sanctions | Off    |
            | L1 TSS Investigator NO group          | Disprove | L1 Review Requested | L1 Disproved | Nordea Bank Norway | NSI - Vessel not Individual        | tss_g_sanc_ind_name | %L1-RR%    | Batch     | Sanctions | Off    |

            | L2 TSS Investigator NO group          | Escalate | L2 Review Requested | L3 Pending   | Nordea Bank Norway | Escalate to L3                     | tss_g_sanc_ind_name | %L2-RR%    | Real Time | Sanctions | Off    |
            | L2 TSS Investigator NO group          | Release  | L2 Review Requested | L2 Released  | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-RR%    | Real Time | Sanctions | Off    |
            | L2 TSS Investigator NO group          | Disprove | L2 Review Requested | L2 Disproved | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-RR%    | Batch     | Sanctions | Off    |

            | L3 TSS Sanction Investigator NO group | Cancel   | L3 Review Requested | L3 Cancelled | Nordea Bank Norway | Sanctions: Cancel - Company Policy | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Sanctions | Off    |
            | L3 TSS Fraud Investigator NO group    | Cancel   | L3 Review Requested | L3 Cancelled | Nordea Bank Norway | Fraud: Cancel - Fraud Concern      | tss_g_fraud_iban    | %L3-RR%    | Real Time | Fraud     | Off    |
            | L3 TSS Sanction Investigator NO group | Freeze   | L3 Review Requested | L3 Frozen    | Nordea Bank Norway | Sanctions: Freeze                  | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Sanctions | Off    |
            | L3 TSS Fraud Investigator NO group    | Seize    | L3 Review Requested | L3 Seized    | Nordea Bank Norway | Fraud: Seize                       | tss_g_fraud_iban    | %L3-RR%    | Real Time | Fraud     | Off    |
            | L3 TSS Sanction Investigator NO group | Disprove | L3 Review Requested | L3 Disproved | Nordea Bank Norway | Sanctions: Pass - False Positive   | tss_g_sanc_ind_name | %L3-RR%    | Batch     | Sanctions | Off    |
            | L3 TSS Fraud Investigator NO group    | Disprove | L3 Review Requested | L3 Disproved | Nordea Bank Norway | Fraud: Pass - False Positive       | tss_g_fraud_iban    | %L3-RR%    | Batch     | Fraud     | Off    |
