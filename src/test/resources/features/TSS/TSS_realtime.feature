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


