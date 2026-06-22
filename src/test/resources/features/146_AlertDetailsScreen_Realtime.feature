#mvn clean verify -Dtags="@146" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

# You can use AlertStatusUpdater.feature to generate alerts in required status

@146
@Realtime

Feature: 146 Alert Details Screen

Background:
    Given I open NetReveal Environment

    @146-15
        @WLM
        @Permissions
        @Workflows
        @Positive
        @ActionAddNote
    Scenario Outline: 146-15 Verify that logged user with <User Role> role can Add Note to an alert
        When I log into NetReveal as "<User Role>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field                  | value                  |
            | Type/Sub-Type          | Filtering Transactions |
            | Alert Source           | <Alert Source>         |
            | Created Between (From) | 01/01/2018             |
            | Active/Inactive        | Active                 |
            | Status                 | <Status>               |
            | Data Source            | <Data Source>          |
        And I open the first not locked alert from the search results list on All Alerts screen
        And I go to Notes tab on Alert Details screen
        Then I assert that I can see the Add Note icon on Alert Details screen
        When I click on Add a note to alert icon, populate text field with "Test" value on Add Note pop-up and save changes on Alert Details screen
        Then I assert that a record "Test" is added in the Notes tab on Alert Details screen
        And I am on Main Menu
        And I log out

        @Sanity
        @Sanity146-15
        @CPL
        @EBE000320-4680
        @Sanity95_WLM
        @Sanity95
        Examples:
            | User Role          | Alert Source | Status | Data Source |
            | Cpl Requestor Role | Real Time    |        | SWIFT       |

        @CPL
        @EBE000320-4680
        Examples:
            | User Role          | Alert Source  | Status | Data Source |
            | Cpl Requestor Role | Real Time     |        | SWIFT_MX    |

    Scenario Outline: 146-26 Verify that a user with the <User Role> role can perform the Escalate action on level 1 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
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
            | Status                 | L1 New                 |
            | Message ID no prefix   | <Message ID>           |
        And I filter results by "Number of Matches From" column with "1" value
        And I filter results by "Number of Matches To" column with "1" value
        And I open the first not locked not confirmed alert from the search results list on All Alerts screen
        And I provide outcome "NSI - Vessel not Individual" for all matches
        And I perform the "Request Review" key action on the WLM SEPA RT Alert Details screen
        Then I assert that following options are displayed on the EIM Action Comment screen
            | Stay on this alert |
            | Get next alert     |
        When I add a comment and select the Stay on this alert option on the EIM Action Comment screen
        Then I assert that the alert workflow status is "L1 Review Requested" on the WLM SEPA RT Alert Details screen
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
            | Message ID no prefix   | <Message ID>           |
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
        @Sanity146-26
        @Sanity95
        @Sanity95_WLM
        Examples:
            | User Role                    | Status Before       | Status After | Org Unit           | Outcome        | Check Reason            | Message ID    | Match Type | 4-eyes |
            | L1 TSS Investigator NO group | L1 Review Requested | L2 Pending   | Nordea Bank Norway | Escalate to L2 | tss_g_sanc_ent_bic6     |               | Sanctions  | Off    |


    @146-27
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

    Scenario Outline: 146-27 Verify that a user with the <User Role> role can perform the Escalate action on level 1 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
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
            | Message ID no prefix   | <Message ID>           |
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
        @Sanity146-27
        @Sanity95
        @Sanity95_WLM
        Examples:
            | User Role                    | Status Before       | Status After | Org Unit           | Outcome        | Check Reason            | Message ID    | Match Type | 4-eyes |
            | L1 TSS Investigator NO group | L1 New              | L2 Pending   | Nordea Bank Norway | Escalate to L2 | tss_g_sanc_ent_bic6     |               | Sanctions  | Off    |
            | L1 TSS Investigator NO group | L1 New              | L2 Pending   | Nordea Bank Norway | Escalate to L2 | tss_g_fraud_iban        |               | Fraud      | Off    |
            | L1 TSS Investigator NO group | L1 Review Requested | L2 Pending   | Nordea Bank Norway | Escalate to L2 | tss_g_sanc_ent_bic6     |               | Sanctions  | Off    |
            | L1 TSS Investigator NO group | L1 New              | L2 Pending   | Nordea Bank Norway | Escalate to L2 | tss_g_sanc_ind_name_low | %SWIFT%       | Sanctions  | Off    |
            | L1 TSS Investigator NO group | L1 New              | L2 Pending   | Nordea Bank Norway | Escalate to L2 | tss_g_fraud_iban        | %SWIFT%       | Fraud      | Off    |

    @146-28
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
    Scenario Outline: 146-28 Verify that a user with the <User Role> role can perform the Escalate action on level 2 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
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

        @146-29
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

    @146-30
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

    @146-31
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
    Scenario Outline: 146-31 Verify that a user with the <User Role> role can perform the Request Review action on level 3 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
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

    @146-32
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
    Scenario Outline: 146-32 Verify that a user with the <User Role> role can perform the Release action on level 1 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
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

    @146-33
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
    Scenario Outline: 146-33 Verify that a user with the <User Role> role can perform the Release action on level 2 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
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

    @146-34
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
    Scenario Outline: 146-34 Verify that a user with the <User Role> role can perform the Release action on level 3 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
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

    @146-35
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
    Scenario Outline: 146-35 Verify that a user with the <User Role> role can perform the Request Transaction Information action on level 2 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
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

    @146-36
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
    Scenario Outline: 146-36 Verify that a user with the <User Role> role can perform the Request Transaction Information action on level 3 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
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

    @146-37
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
    Scenario Outline: 146-37 Verify that a user with the <User Role> role can perform the Info Received action on level 2 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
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

    @146-38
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
    Scenario Outline: 146-38 Verify that a user with the <User Role> role can perform the Info Received action on level 3 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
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

    @146-39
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
    Scenario Outline: 146-39 Verify that a user with the <User Role> role can perform the Request Advice action on level 3 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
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

    @146-40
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
    Scenario Outline: 146-40 Verify that a user with the <User Role> role can perform the Advice Received action on level 3 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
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

    @146-41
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
    Scenario Outline: 146-41 Verify that a user with the <User Role> role can perform the Cancel action on level 3 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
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

    @146-42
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
    Scenario Outline: 146-42 Verify that a user with the <User Role> role can perform the Freeze action on level 3 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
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

    @146-43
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
    Scenario Outline: 146-43 Verify that a user with the <User Role> role can perform the Seize action on level 3 (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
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

    @146-44
        @WLM
        @Sepa
        @Permissions
        @TssLevel1
        @Workflows
        @Negative
        @NotChangingStatus
        @EBE000320-1823
        @EBE000320-1617
    Scenario Outline: 146-44 Verify that a user with the <User Role> role cannot perform the <Action> action from the <Status Before> status on level 1 (4-eyes: <4-eyes>)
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

    @146-45
        @WLM
        @Sepa
        @Permissions
        @TssLevel2
        @Workflows
        @Negative
        @NotChangingStatus
        @EBE000320-1823
        @EBE000320-1618
    Scenario Outline: 146-45 Verify that a user with the <User Role> role cannot perform the <Action> action from the <Status Before> status on level 2 (4-eyes: <4-eyes>)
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

    @146-46
        @WLM
        @Sepa
        @Permissions
        @TssLevel3
        @Workflows
        @Negative
        @NotChangingStatus
        @EBE000320-1823
        @EBE000320-1619
    Scenario Outline: 146-46 Verify that a user with the <User Role> role cannot perform the <Action> action from the <Status Before> status on level 3 (4-eyes: <4-eyes>)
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

    @146-63
        @WLM
        @Sepa
        @Workflows
        @Positive
        @ConfirmReview
        @AuditLog
        @EBE000320-2269
    Scenario Outline: 146-63 Verify that performing the Confirm Review action creates an entry in the Audit Log (status: <Status>, match: <Match Type>)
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

    @146-69
        @WLM
        @Sepa
        @Permissions
        @TssLevel3
        @Workflows
        @Positive
        @ChangingStatus
        @EBE000320-1620
    Scenario Outline: 146-69 Verify that a user with the <User Role> role can perform the <Action> action on WLM alerts (<Status Before> -> <Status After>, <Detection Check>)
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


    @146-85
        @WLM
        @Sepa
        @EBE000320-2511
    Scenario Outline: 146-85 Verify that matches present in alert details but they are suppressed:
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

    @146-86
        @WLM
        @Sepa
        @EBE000320-2511
    Scenario Outline: 146-86 Verify that matches present in alert details and are not suppressed:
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

    @146-87
        @WLM
        @Sepa
        @EBE000320-2511
        @EBE000320-3252
    Scenario Outline: 146-87 Verify that audit log is properly populated for suppressed matches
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

    @146-90
        @WLM
        @Sepa
        @Screens
        @Positive
    Scenario Outline: 146-90 Verify that user with <User Role> role is able to confirm review for all matches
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

    @146-115
        @Functional
        @Positive
        @Workflows
        @BasePlat
        @Permissions
        @WLM
        @SWIFT
        @ChangingStatus
    Scenario Outline: 146-115 Verify that "<User>" user can perform "<Action>" action on WLM SWIFT <Source> Alert Details screen (<Status Before> -> <Status After>, match: <Match>, org unit: <Org Unit>, 4-eyes: <4-eyes>)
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


    @146-116
        @Functional
        @Positive
        @Workflows
        @BasePlat
        @Permissions
        @WLM
        @SWIFT
        @ChangingStatus
    Scenario Outline: 146-116 Verify that "<User>" user can perform "<Action>" action on WLM SWIFT <Source> Alert Details screen (<Status Before> -> <Status After>, match: <Match>, org unit: <Org Unit>, 4-eyes: <4-eyes>)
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

            | L2 TSS Investigator NO group          | Escalate | L2 Review Requested | L3 Pending   | Nordea Bank Norway | Escalate to L3                     | tss_g_sanc_ind_name | %L2-RR%    | Real Time | Sanctions | Off    |
            | L2 TSS Investigator NO group          | Release  | L2 Review Requested | L2 Released  | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-RR%    | Real Time | Sanctions | Off    |

            | L3 TSS Sanction Investigator NO group | Cancel   | L3 Review Requested | L3 Cancelled | Nordea Bank Norway | Sanctions: Cancel - Company Policy | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Sanctions | Off    |
            | L3 TSS Fraud Investigator NO group    | Cancel   | L3 Review Requested | L3 Cancelled | Nordea Bank Norway | Fraud: Cancel - Fraud Concern      | tss_g_fraud_iban    | %L3-RR%    | Real Time | Fraud     | Off    |
            | L3 TSS Sanction Investigator NO group | Freeze   | L3 Review Requested | L3 Frozen    | Nordea Bank Norway | Sanctions: Freeze                  | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Sanctions | Off    |
            | L3 TSS Fraud Investigator NO group    | Seize    | L3 Review Requested | L3 Seized    | Nordea Bank Norway | Fraud: Seize                       | tss_g_fraud_iban    | %L3-RR%    | Real Time | Fraud     | Off    |


    @146-117
        @Functional
        @Positive
        @Workflows
        @BasePlat
        @Permissions
        @WLM
        @SWIFT
        @ChangingStatus
    Scenario Outline: 146-117 Verify that "<User>" user can perform "<Action>" action on WLM SWIFT <Source> Alert Details screen (<Status Before> -> <Status After>, match: <Match>, org unit: <Org Unit>, 4-eyes: <4-eyes>)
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
        And I add a comment and save changes on the EIM Action Comment screen
        Then I assert that the alert workflow status is "<Status After>" on the WLM SWIFT Alert Details screen
        And I am on Main Menu
        And I log out

        @EBE000320-4315_OFF
        Examples:
            | User                                  | Action  | Status Before           | Status After | Org Unit           | Outcome                             | Check Reason        | Message ID | Source    | Match     | 4-eyes |
            | L3 TSS Sanction Investigator NO group | Release | L3 Pending              | L3 Released  | Nordea Bank Norway | Sanctions: Pass - False Positive    | tss_g_sanc_ind_name | %L3-P%     | Real Time | Sanctions | Off    |
            | L3 TSS Sanction Investigator NO group | Release | L3 Awaiting Information | L3 Released  | Nordea Bank Norway | Sanctions: Pass - False Positive    | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Sanctions | Off    |
            | L3 TSS Sanction Investigator NO group | Release | L3 Advice Received      | L3 Released  | Nordea Bank Norway | Sanctions: Pass - False Positive    | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Sanctions | Off    |
            | L3 TSS Sanction Investigator NO group | Release | L3 Information Received | L3 Released  | Nordea Bank Norway | Sanctions: Pass - False Positive    | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Sanctions | Off    |
            | L3 TSS Fraud Investigator NO group    | Release | L3 Pending              | L3 Released  | Nordea Bank Norway | Fraud: Pass - False Positive        | tss_g_fraud_iban    | %L3-P%     | Real Time | Fraud     | Off    |
            | L3 TSS Fraud Investigator NO group    | Release | L3 Awaiting Information | L3 Released  | Nordea Bank Norway | Fraud: Pass - False Positive        | tss_g_fraud_iban    | %L3-AI%    | Real Time | Fraud     | Off    |
            | L3 TSS Fraud Investigator NO group    | Release | L3 Advice Received      | L3 Released  | Nordea Bank Norway | Fraud: Pass - False Positive        | tss_g_fraud_iban    | %L3-AR%    | Real Time | Fraud     | Off    |
            | L3 TSS Fraud Investigator NO group    | Release | L3 Information Received | L3 Released  | Nordea Bank Norway | Fraud: Pass - False Positive        | tss_g_fraud_iban    | %L3-IR%    | Real Time | Fraud     | Off    |


    @146-118
        @Functional
        @Positive
        @Workflows
        @BasePlat
        @Permissions
        @WLM
        @SWIFT
        @ChangingStatus
    Scenario Outline: 146-118 Verify that "<User>" user can perform "<Action>" action on WLM SWIFT <Source> Alert Details screen (<Status Before> -> <Status After>, match: <Match>,org unit: <Org Unit>, 4-eyes: <4-eyes>)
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
        And I add a comment and save changes on the EIM Action Comment screen
        Then I assert that the alert workflow status is "<Status After>" on the WLM SWIFT Alert Details screen
        And I am on Main Menu
        And I log out

        @EBE000320-4315_OFF
        Examples:
            | User                                  | Action  | Status Before       | Status After | Org Unit           | Outcome                             | Check Reason        | Message ID | Source    | Match     | 4-eyes |
            | L3 TSS Sanction Investigator NO group | Release | L3 Review Requested | L3 Released  | Nordea Bank Norway | Sanctions: Pass - False Positive    | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Sanctions | Off    |
            | L3 TSS Fraud Investigator NO group    | Release | L3 Review Requested | L3 Released  | Nordea Bank Norway | Fraud: Pass - False Positive        | tss_g_fraud_iban    | %L3-RR%    | Real Time | Fraud     | Off    |

    @146-119
        @Functional
        @Positive
        @Workflows
        @BasePlat
        @Permissions
        @WLM
        @SWIFT
        @ChangingStatus
    Scenario Outline: 146-119 Verify that "<User>" user can perform "<Action>" action on WLM SWIFT <Source> Alert Details screen (<Status Before> -> <Status After>, match: <Match>, org unit: <Org Unit>, 4-eyes: <4-eyes>)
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
        And I add a comment and select the Stay on this alert and Don't Send Email options on the EIM Action Comment screen
        Then I assert that the alert workflow status is "<Status After>" on the WLM SWIFT Alert Details screen
        And I am on Main Menu
        And I log out

        @EBE000320-4315_OFF
        Examples:
            | User                         | Action                          | Status Before           | Status After            | Org Unit           | Outcome             | Check Reason        | Message ID | Source    | Match     | 4-eyes |
            | L2 TSS Investigator NO group | Request Transaction Information | L2 Pending              | L2 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L2-P%     | Real Time | Sanctions | Off    |
            | L2 TSS Investigator NO group | Request Transaction Information | L2 Information Received | L2 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L2-IR%    | Real Time | Sanctions | Off    |
            | L2 TSS Investigator NO group | Request Transaction Information | L2 Review Requested     | L2 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L2-RR%    | Real Time | Sanctions | Off    |
            | L2 TSS Trainee NO group      | Request Transaction Information | L2 Pending              | L2 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L2-P%     | Real Time | Sanctions | Off    |
            | L2 TSS Trainee NO group      | Request Transaction Information | L2 Information Received | L2 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L2-IR%    | Real Time | Sanctions | Off    |


    @146-120
        @Functional
        @Positive
        @Workflows
        @BasePlat
        @Permissions
        @WLM
        @SWIFT
        @ChangingStatus
    Scenario Outline: 146-120 Verify that "<User>" user can perform "<Action>" action on WLM SWIFT <Source> Alert Details screen (<Status Before> -> <Status After>, match: <Match>, org unit: <Org Unit>, 4-eyes: <4-eyes>)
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
        And I add a comment and select the Don't Send Email option on the EIM Action Comment screen
        Then I assert that the alert workflow status is "<Status After>" on the WLM SWIFT Alert Details screen
        And I am on Main Menu
        And I log out

        @EBE000320-4315_OFF
        Examples:
            | User                                  | Action                          | Status Before           | Status After            | Org Unit           | Outcome             | Check Reason        | Message ID | Source    | Match     | 4-eyes |
            | L3 TSS Sanction Investigator NO group | Request Transaction Information | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L3-P%     | Real Time | Sanctions | Off    |
            | L3 TSS Sanction Investigator NO group | Request Transaction Information | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Sanctions | Off    |
            | L3 TSS Sanction Investigator NO group | Request Transaction Information | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Sanctions | Off    |
            | L3 TSS Sanction Investigator NO group | Request Transaction Information | L3 Review Requested     | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Sanctions | Off    |
            | L3 TSS Fraud Investigator NO group    | Request Transaction Information | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | %L3-P%     | Real Time | Fraud     | Off    |
            | L3 TSS Fraud Investigator NO group    | Request Transaction Information | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | %L3-AR%    | Real Time | Fraud     | Off    |
            | L3 TSS Fraud Investigator NO group    | Request Transaction Information | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | %L3-IR%    | Real Time | Fraud     | Off    |
            | L3 TSS Fraud Investigator NO group    | Request Transaction Information | L3 Review Requested     | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | %L3-RR%    | Real Time | Fraud     | Off    |
            | L3 TSS Sanction Trainee NO group      | Request Transaction Information | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L3-P%     | Real Time | Sanctions | Off    |
            | L3 TSS Sanction Trainee NO group      | Request Transaction Information | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Sanctions | Off    |
            | L3 TSS Sanction Trainee NO group      | Request Transaction Information | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Sanctions | Off    |
            | L3 TSS Fraud Trainee NO group         | Request Transaction Information | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | %L3-P%     | Real Time | Fraud     | Off    |
            | L3 TSS Fraud Trainee NO group         | Request Transaction Information | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | %L3-AR%    | Real Time | Fraud     | Off    |
            | L3 TSS Fraud Trainee NO group         | Request Transaction Information | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | %L3-IR%    | Real Time | Fraud     | Off    |
            | L3 TSS Sanction Investigator NO group | Request Advice                  | L3 Pending              | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-P%     | Real Time | Sanctions | Off    |
            | L3 TSS Sanction Investigator NO group | Request Advice                  | L3 Awaiting Information | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Sanctions | Off    |
            | L3 TSS Sanction Investigator NO group | Request Advice                  | L3 Advice Received      | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Sanctions | Off    |
            | L3 TSS Sanction Investigator NO group | Request Advice                  | L3 Information Received | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Sanctions | Off    |
            | L3 TSS Sanction Investigator NO group | Request Advice                  | L3 Review Requested     | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Sanctions | Off    |
            | L3 TSS Fraud Investigator NO group    | Request Advice                  | L3 Pending              | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-P%     | Real Time | Fraud     | Off    |
            | L3 TSS Fraud Investigator NO group    | Request Advice                  | L3 Awaiting Information | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-AI%    | Real Time | Fraud     | Off    |
            | L3 TSS Fraud Investigator NO group    | Request Advice                  | L3 Advice Received      | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-AR%    | Real Time | Fraud     | Off    |
            | L3 TSS Fraud Investigator NO group    | Request Advice                  | L3 Information Received | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-IR%    | Real Time | Fraud     | Off    |
            | L3 TSS Fraud Investigator NO group    | Request Advice                  | L3 Review Requested     | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-RR%    | Real Time | Fraud     | Off    |
            | L3 TSS Sanction Trainee NO group      | Request Advice                  | L3 Pending              | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-P%     | Real Time | Sanctions | Off    |
            | L3 TSS Sanction Trainee NO group      | Request Advice                  | L3 Awaiting Information | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Sanctions | Off    |
            | L3 TSS Sanction Trainee NO group      | Request Advice                  | L3 Advice Received      | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Sanctions | Off    |
            | L3 TSS Sanction Trainee NO group      | Request Advice                  | L3 Information Received | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Sanctions | Off    |
            | L3 TSS Fraud Trainee NO group         | Request Advice                  | L3 Pending              | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-P%     | Real Time | Fraud     | Off    |
            | L3 TSS Fraud Trainee NO group         | Request Advice                  | L3 Awaiting Information | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-AI%    | Real Time | Fraud     | Off    |
            | L3 TSS Fraud Trainee NO group         | Request Advice                  | L3 Advice Received      | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-AR%    | Real Time | Fraud     | Off    |
            | L3 TSS Fraud Trainee NO group         | Request Advice                  | L3 Information Received | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-IR%    | Real Time | Fraud     | Off    |

    @146-121
        @Functional
        @Positive
        @Workflows
        @BasePlat
        @Permissions
        @WLM
        @SWIFT
        @ChangingStatus
    Scenario Outline: 146-121 Verify that "<User>" user can perform "<Action>" action on WLM SWIFT <Source> Alert Details screen (<Status Before> -> <Status After>, match: <Match>, org unit: <Org Unit>, 4-eyes: <4-eyes>)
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
        And I perform the "<Action>" key action on the WLM SWIFT Alert Details screen
        And I add a comment and save changes on the EIM Action Comment screen
        Then I assert that the alert workflow status is "<Status After>" on the WLM SWIFT Alert Details screen
        And I am on Main Menu
        And I log out

        @EBE000320-4315_OFF
        Examples:
            | User                                  | Action          | Status Before           | Status After            | Org Unit           | Check Reason        | Message ID | Source    | Match     | 4-eyes |
            | L2 TSS Investigator NO group          | Info Received   | L2 Awaiting Information | L2 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-AI%    | Real Time | Sanctions | Off    |
            | L2 TSS Trainee NO group               | Info Received   | L2 Awaiting Information | L2 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-AI%    | Real Time | Sanctions | Off    |

            | L3 TSS Sanction Investigator NO group | Info Received   | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Sanctions | Off    |
            | L3 TSS Fraud Investigator NO group    | Info Received   | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Real Time | Fraud     | Off    |
            | L3 TSS Sanction Trainee NO group      | Info Received   | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Sanctions | Off    |
            | L3 TSS Fraud Trainee NO group         | Info Received   | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Real Time | Fraud     | Off    |
            | L3 TSS Sanction Investigator NO group | Advice Received | L3 Awaiting Advice      | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AA%    | Real Time | Sanctions | Off    |
            | L3 TSS Fraud Investigator NO group    | Advice Received | L3 Awaiting Advice      | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AA%    | Real Time | Fraud     | Off    |
            | L3 TSS Sanction Trainee NO group      | Advice Received | L3 Awaiting Advice      | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AA%    | Real Time | Sanctions | Off    |
            | L3 TSS Fraud Trainee NO group         | Advice Received | L3 Awaiting Advice      | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AA%    | Real Time | Fraud     | Off    |

    @146-122
        @Functional
        @Negative
        @Workflows
        @BasePlat
        @Permissions
        @WLM
        @SWIFT
        @ActionUnavailable
    Scenario Outline: 146-122 Verify that "<User>" user cannot perform "<Action>" action from "<Status Before>" status on WLM SWIFT <Source> Alert Details screen (org unit: <Org Unit>, 4-eyes: <4-eyes>)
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
        Then I assert that I cannot see the "<Action>" key action button on the WLM SWIFT Alert Details screen
        And I am on Main Menu
        And I log out

        @EBE000320-4315_OFF
        Examples:
            | User                             | Action   | Status Before           | Org Unit           | Check Reason        | Message ID | Source    | 4-eyes |
            | L1 TSS Trainee NO group          | Escalate | L1 New                  | Nordea Bank Norway | tss_g_sanc_ind_name | %L1-N%     | Real Time | Off    |
            | L1 TSS Trainee NO group          | Escalate | L1 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L1-RR%    | Real Time | Off    |
            | L1 TSS Trainee NO group          | Release  | L1 New                  | Nordea Bank Norway | tss_g_sanc_ind_name | %L1-N%     | Real Time | Off    |
            | L1 TSS Trainee NO group          | Release  | L1 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L1-RR%    | Real Time | Off    |

            | L2 TSS Trainee NO group          | Escalate | L2 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-P%     | Real Time | Off    |
            | L2 TSS Trainee NO group          | Escalate | L2 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-RR%    | Real Time | Off    |
            | L2 TSS Trainee NO group          | Escalate | L2 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-AI%    | Real Time | Off    |
            | L2 TSS Trainee NO group          | Escalate | L2 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-IR%    | Real Time | Off    |
            | L2 TSS Trainee NO group          | Release  | L2 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-P%     | Real Time | Off    |
            | L2 TSS Trainee NO group          | Release  | L2 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-RR%    | Real Time | Off    |
            | L2 TSS Trainee NO group          | Release  | L2 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-AI%    | Real Time | Off    |
            | L2 TSS Trainee NO group          | Release  | L2 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-IR%    | Real Time | Off    |

            | L3 TSS Sanction Trainee NO group | Release  | L3 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-P%     | Real Time | Off    |
            | L3 TSS Sanction Trainee NO group | Release  | L3 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Off    |
            | L3 TSS Sanction Trainee NO group | Release  | L3 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Off    |
            | L3 TSS Sanction Trainee NO group | Release  | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Off    |
            | L3 TSS Sanction Trainee NO group | Release  | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Off    |
            | L3 TSS Fraud Trainee NO group    | Release  | L3 Pending              | Nordea Bank Norway | tss_g_fraud_iban    | %L3-P%     | Real Time | Off    |
            | L3 TSS Fraud Trainee NO group    | Release  | L3 Review Requested     | Nordea Bank Norway | tss_g_fraud_iban    | %L3-RR%    | Real Time | Off    |
            | L3 TSS Fraud Trainee NO group    | Release  | L3 Awaiting Information | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Real Time | Off    |
            | L3 TSS Fraud Trainee NO group    | Release  | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-IR%    | Real Time | Off    |
            | L3 TSS Fraud Trainee NO group    | Release  | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AR%    | Real Time | Off    |
            | L3 TSS Sanction Trainee NO group | Cancel   | L3 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-P%     | Real Time | Off    |
            | L3 TSS Sanction Trainee NO group | Cancel   | L3 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Off    |
            | L3 TSS Sanction Trainee NO group | Cancel   | L3 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Off    |
            | L3 TSS Sanction Trainee NO group | Cancel   | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Off    |
            | L3 TSS Sanction Trainee NO group | Cancel   | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Off    |
            | L3 TSS Fraud Trainee NO group    | Cancel   | L3 Pending              | Nordea Bank Norway | tss_g_fraud_iban    | %L3-P%     | Real Time | Off    |
            | L3 TSS Fraud Trainee NO group    | Cancel   | L3 Review Requested     | Nordea Bank Norway | tss_g_fraud_iban    | %L3-RR%    | Real Time | Off    |
            | L3 TSS Fraud Trainee NO group    | Cancel   | L3 Awaiting Information | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Real Time | Off    |
            | L3 TSS Fraud Trainee NO group    | Cancel   | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-IR%    | Real Time | Off    |
            | L3 TSS Fraud Trainee NO group    | Cancel   | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AR%    | Real Time | Off    |
            | L3 TSS Sanction Trainee NO group | Freeze   | L3 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-P%     | Real Time | Off    |
            | L3 TSS Sanction Trainee NO group | Freeze   | L3 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Off    |
            | L3 TSS Sanction Trainee NO group | Freeze   | L3 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Off    |
            | L3 TSS Sanction Trainee NO group | Freeze   | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Off    |
            | L3 TSS Sanction Trainee NO group | Freeze   | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Off    |
            | L3 TSS Fraud Trainee NO group    | Seize    | L3 Pending              | Nordea Bank Norway | tss_g_fraud_iban    | %L3-P%     | Real Time | Off    |
            | L3 TSS Fraud Trainee NO group    | Seize    | L3 Review Requested     | Nordea Bank Norway | tss_g_fraud_iban    | %L3-RR%    | Real Time | Off    |
            | L3 TSS Fraud Trainee NO group    | Seize    | L3 Awaiting Information | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Real Time | Off    |
            | L3 TSS Fraud Trainee NO group    | Seize    | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-IR%    | Real Time | Off    |
            | L3 TSS Fraud Trainee NO group    | Seize    | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AR%    | Real Time | Off    |

    @146-123
        @Functional
        @Positive
        @Workflows
        @WLM
        @SWIFT
        @AutomatedEscalation
    Scenario Outline: 146-123 Verify that Automated Escalation works for WLM SWIFT <Source> alerts (org unit: <Organization Unit>, match: <Match>)
        When I log into NetReveal as "<User>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field                  | value               |
            | Created Between (From) | 01/01/2018          |
            | Alert Source           | <Source>            |
            | Message ID             | <Message ID>        |
            | Organization Unit      | <Organization Unit> |
            | Check Reason           | <Check Reason>      |
            | Active/Inactive        | Active              |
            | Status                 | L3 Pending          |
        And I open the first not locked alert from the search results list on All Alerts screen
        Then I assert that match outcomes are empty on WLM SWIFT Alert Details screen
        And I assert that audit log contains entry with following data on WLM SWIFT Alert Details Screen
            | Comment                              | Performed By   | From Status | To Status  | Reason   |
            | 'Automatic escalation to L3 Pending' | admin lastname | L1 New      | L3 Pending | Escalate |
        And I am on Main Menu
        And I log out

        @EBE000320-4315
        Examples:
            | User                                             | Organization Unit    | Check Reason        | Message ID | Source    | Match     |
            | L3 TSS International Units Investigator CN group | Nordea Bank Shanghai | tss_g_sanc_ind_name | %L1-N%     | Real Time | Sanctions |
            | L3 TSS International Units Investigator CN group | Nordea Bank Shanghai | tss_g_fraud_iban    | %L1-N%     | Real Time | Fraud     |

    @146-124
        @Functional
        @Positive
        @Workflows
        @BasePlat
        @Permissions
        @WLM
        @SWIFT
        @CPL
    Scenario Outline: 146-124 Verify that "<User>" user can request adding transaction to CPL through "<Action>" workflow action on WLM SWIFT <Source> Alert Details screen
        When I log into NetReveal as "<User>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field                  | value          |
            | Created Between (From) | 01/01/2018     |
            | Alert Source           | <Source>       |
            | Message ID             | <Message ID>   |
            | Check Reason           | <Check Reason> |
            | Active/Inactive        | Active         |
            | Status                 | L3 Pending     |
        And I open the first not locked alert from the search results list on All Alerts screen
        And I provide outcome "<Outcome>" for all matches
        And I perform the "<Action>" key action on the WLM SWIFT Alert Details screen
        And I select Request Adding to CPL action and Click Save on EIM Action Comment screen
        And I add "<Comment>" and click Save and submit on CPL Comment screen
        Then I assert that I do not see any error or warning message
        And I assert that the alert workflow status is "<Status After>" on the WLM SWIFT Alert Details screen
        When I am on Main Menu
        And I log out
        And I log into NetReveal as "CPL Administrator Role"
        And I am on Main Menu
        And I open menu item: "Watchlist Manager->CPL Requests"
        And I search for requests with "New" status on CPL Requests screen
        And I filter results by "Comment" column with "<Comment>" value
        Then I assert that I see at least one request in Selected Requests table on CPL Requests screen
        And I am on Main Menu
        And I log out

        @EBE000320-4315
        Examples:
            | User                                  | Action  | Status After | Outcome                             | Message ID | Check Reason        | Source    | Comment                                                                 |
            | L3 TSS Sanction Investigator NO group | Cancel  | L3 Cancelled | Sanctions: Cancel - Company Policy  | %L3-P%     | tss_g_sanc_ind_name | Real Time | Request adding to CPL / Cancel / L3 TSS Sanction Investigator NO group  |
            | L3 TSS Sanction Investigator NO group | Freeze  | L3 Frozen    | Sanctions: Freeze                   | %L3-P%     | tss_g_sanc_ind_name | Real Time | Request adding to CPL / Freeze / L3 TSS Sanction Investigator NO group  |

    @146-125
        @Functional
        @Negative
        @Workflows
        @BasePlat
        @Permissions
        @WLM
        @SWIFT
        @CPL
    Scenario Outline: 146-125 Verify that "<User>" user cannot request adding transaction to CPL through "<Action>" workflow action on WLM SWIFT <Source> Alert Details screen
        When I log into NetReveal as "<User>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field                  | value          |
            | Created Between (From) | 01/01/2018     |
            | Alert Source           | <Source>       |
            | Message ID             | <Message ID>   |
            | Check Reason           | <Check Reason> |
            | Active/Inactive        | Active         |
            | Status                 | L3 Pending     |
        And I open the first not locked alert from the search results list on All Alerts screen
        And I provide outcome "<Outcome>" for all matches
        And I perform the "<Action>" key action on the WLM SWIFT Alert Details screen
        Then I assert that following options are not displayed on the EIM Action Comment screen
            | Request Adding to CPL |
        And I click "Cancel" button on CPL Comment screen
        And I am on Main Menu
        And I log out

        @EBE000320-4315
        Examples:
            | User                               | Action  | Outcome                       | Message ID | Check Reason     | Source    |
            | L3 TSS Fraud Investigator NO group | Cancel  | Fraud: Cancel - Fraud Concern | %L3-P%     | tss_g_fraud_iban | Real Time |
            | L3 TSS Fraud Investigator NO group | Seize   | Fraud: Seize                  | %L3-P%     | tss_g_fraud_iban | Real Time |

    @146-126
        @Functional
        @Positive
        @Workflows
        @WLM
        @SWIFT
        @Outcomes
        @EBE000320-4315
    Scenario Outline: 146-126 Verify that all required match outcomes are present in "Outcome" dropdown on WLM SWIFT <Source> Alert Details screen (status: <Status>)
        When I log into NetReveal as "L1 TSS Investigator NO group"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field                  | value        |
            | Created Between (From) | 01/01/2018   |
            | Alert Source           | <Source>     |
            | Message ID             | <Message ID> |
            | Active/Inactive        | Active       |
            | Status                 | <Status>     |
        And I open the first not locked alert from the search results list on All Alerts screen
        Then I assert that Outcome dropdown contains following options on WLM SWIFT Alert Details screen:
            | NSI - Vessel not Individual   |
            | NSI - Individual mismatch     |
            | NSI - Location not individual |
            | NSI - Date of Birth Mismatch  |
            | NSO - Full name mismatch      |
            | NSO - Vessel not entity       |
            | NSO - Individual not entity   |
            | NSO - Location not entity     |
            | NSO - Coincidental Match      |
            | NSV - Individual not Vessel   |
            | NSV - Entity not Vessel       |
            | NSV - Location not Vessel     |
            | NSV - Vessel Mismatch         |
            | NSV - Coincidental Match      |
            | NSL - Individual not Location |
            | NSL - Location mismatch       |
            | Escalate to L2                |
        And I am on Main Menu
        And I log out

        Examples:
            | Status              | Message ID | Source    |
            | L1 New              | %L1-N%     | Real Time |
            | L1 Review Requested | %L1-RR%    | Real Time |

    @146-127
        @Functional
        @Positive
        @Workflows
        @WLM
        @SWIFT
        @Outcomes
        @EBE000320-4315
    Scenario Outline: 146-127 Verify that all required match outcomes are present in "Outcome" dropdown on WLM SWIFT <Source> Alert Details screen (status: <Status>)
        When I log into NetReveal as "L2 TSS Investigator NO group"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field                  | value        |
            | Created Between (From) | 01/01/2018   |
            | Alert Source           | <Source>     |
            | Message ID             | <Message ID> |
            | Active/Inactive        | Active       |
            | Status                 | <Status>     |
        And I open the first not locked alert from the search results list on All Alerts screen
        Then I assert that Outcome dropdown contains following options on WLM SWIFT Alert Details screen:
            | Pass - Permissible Sectoral |
            | Pass - False Positive       |
            | Escalate to L3              |
            | Request Information         |
        And I am on Main Menu
        And I log out

        Examples:
            | Status                  | Message ID | Source    |
            | L2 Pending              | %L2-P%     | Real Time |
            | L2 Review Requested     | %L2-RR%    | Real Time |
            | L2 Awaiting Information | %L2-AI%    | Real Time |
            | L2 Information Received | %L2-IR%    | Real Time |

    @146-128
        @Functional
        @Positive
        @Workflows
        @WLM
        @SWIFT
        @Outcomes
        @EBE000320-4315
    Scenario Outline: 146-128 Verify that all required Sanctions match outcomes are present in "Outcome" dropdown on WLM SWIFT Real Time Alert Details screen (status: <Status>)
        When I log into NetReveal as "L3 TSS Sanction Investigator NO group"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field                  | value               |
            | Created Between (From) | 01/01/2018          |
            | Alert Source           | Real Time           |
            | Message ID             | <Message ID>        |
            | Check Reason           | tss_g_sanc_ind_name |
            | Active/Inactive        | Active              |
            | Status                 | <Status>            |
        And I open the first not locked alert from the search results list on All Alerts screen
        Then I assert that Outcome dropdown contains following options on WLM SWIFT Alert Details screen:
            | Sanctions: Pass - False Positive                |
            | Sanctions: Pass - No US Nexus                   |
            | Sanctions: Pass - Sectoral Sanction             |
            | Sanctions: Pass - GFCC Exemption in Place       |
            | Sanctions: Permissible - General Licence        |
            | Sanctions: Permissible - Specific Licence       |
            | Sanctions: Permissible - Other                  |
            | Sanctions: Cancel - Company Policy              |
            | Sanctions: Cancel - Sanctions Concern           |
            | Sanctions: Cancel - Lack of Information         |
            | Sanctions: Cancel - Payment Cancelation Request |
            | Sanctions: Cancel - AML Concern                 |
            | Sanctions: Cancel - Other Reason                |
            | Sanctions: Freeze                               |
            | Request Advice                                  |
            | Request Information                             |
        And I am on Main Menu
        And I log out

        Examples:
            | Status                  | Message ID |
            | L3 Pending              | %L3-P%     |
            | L3 Review Requested     | %L3-RR%    |
            | L3 Awaiting Information | %L3-AI%    |
            | L3 Information Received | %L3-IR%    |
            | L3 Awaiting Advice      | %L3-AA%    |
            | L3 Advice Received      | %L3-AR%    |



    @146-130
        @Functional
        @Positive
        @Workflows
        @WLM
        @SWIFT
        @Outcomes
        @EBE000320-4315
    Scenario Outline: 146-130 Verify that all required Fraud match outcomes are present in "Outcome" dropdown on WLM SWIFT Real Time Alert Details screen (status: <Status>)
        When I log into NetReveal as "L3 TSS Fraud Investigator NO group"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field                  | value            |
            | Created Between (From) | 01/01/2018       |
            | Alert Source           | Real Time        |
            | Message ID             | <Message ID>     |
            | Check Reason           | tss_g_fraud_iban |
            | Active/Inactive        | Active           |
            | Status                 | <Status>         |
        And I open the first not locked alert from the search results list on All Alerts screen
        Then I assert that Outcome dropdown contains following options on WLM SWIFT Alert Details screen:
            | Fraud: Pass - False Positive      |
            | Fraud: Cancel - Fraud Concern     |
            | Fraud: Cancel - AML Concern       |
            | Fraud: Cancel - Misuse of Account |
            | Fraud: Seize                      |
            | Request Advice                    |
            | Request Information               |
        And I am on Main Menu
        And I log out

        Examples:
            | Status                  | Message ID |
            | L3 Pending              | %L3-P%     |
            | L3 Review Requested     | %L3-RR%    |
            | L3 Awaiting Information | %L3-AI%    |
            | L3 Information Received | %L3-IR%    |
            | L3 Awaiting Advice      | %L3-AA%    |
            | L3 Advice Received      | %L3-AR%    |

    @146-132
        @WLM
        @Sepa
        @Permissions
        @TssLevel3
        @Workflows
        @Negative
        @ChangingStatus
    Scenario Outline: 146-132 Verify that a user <User> can not perform the Confirm Review action on level 3 alerts on opposite type of matches
        When I log into NetReveal as "<User>"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I switch All Alerts screen view to "Watch List Manager"
        And I provide and submit a search criteria on All Alerts screen:
            | field                  | value                  |
            | Created Between (From) | 01/01/2000             |
            | Data Source            | SWIFT_MX               |
            | Message ID             | %1Sanction1Fraud%      |
            | Alert Source           | Real Time              |
            | Type/Sub-Type          | Filtering Transactions |
            | Active/Inactive        | Active                 |
            | Status                 | L3 Review Requested    |
            | Organization Unit      | <Organization Unit>    |
        And I open the first not locked alert from the search results list on All Alerts screen
        And I maximize All Matches section on WLM SEPA Alert Details screen
        And I click on Confirm Review for "<Match Type>" match on WLM SEPA Alert Details screen
        Then I assert that I see following error or warning message on Common NetReveal screen:
            | NORDWLM021 - You cannot operate on outcome for an alert on different level of investigation. |
        And I am on Main Menu
        And I log out

        Examples:
            | User                                  | Organization Unit   | Match Type |
            | L3 TSS Fraud Investigator NO group    | Nordea Bank Norway  | sanction   |
            | L3 TSS Fraud Investigator FI group    | Nordea Bank Finland | sanction   |
            | L3 TSS Fraud Investigator DK group    | Nordea Bank Denmark | sanction   |
            | L3 TSS Fraud Investigator SE group    | Nordea Bank Sweden  | sanction   |
            | L3 TSS Sanction Investigator NO group | Nordea Bank Norway  | fraud      |
            | L3 TSS Sanction Investigator FI group | Nordea Bank Finland | fraud      |
            | L3 TSS Sanction Investigator DK group | Nordea Bank Denmark | fraud      |
            | L3 TSS Sanction Investigator SE group | Nordea Bank Sweden  | fraud      |


