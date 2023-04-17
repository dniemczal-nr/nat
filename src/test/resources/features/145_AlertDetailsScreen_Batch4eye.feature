#mvn clean verify -Dtags="145" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

# You can use AlertStatusUpdater.feature to generate alerts in required status

@145
@Batch_4eye

Feature: 20 Alert Details Screen

  Background:
    Given I open NetReveal Environment

  @145-103
    @Functional
    @Positive
    @WLM
    @Sepa
    @Batch
    @Permissions
    @Workflows
    @ChangingStatus
  Scenario Outline: 20-103 Verify that the "<User>" user can perform the "Disprove" action on the WLM SEPA Batch Alert Details screen (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Batch                  |
      | Type/Sub-Type          | Filtering Transactions |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
      | Message ID no prefix   | <Message ID>           |
    And I open the first not locked not confirmed alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I confirm the review for all matches on the WLM SEPA Batch Alert Details screen
    And I perform the "Disprove" key action on the WLM SEPA Batch Alert Details screen
    And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA Batch Alert Details screen
    And I am on Main Menu
    And I log out

    @EBE000320-4044
    Examples:
      | User                                  | Status Before       | Status After | Outcome                          | Message ID | Check Reason        | Match Type | 4-eyes |
      | L1 TSS Investigator NO group          | L1 Review Requested | L1 Disproved | NSI - Vessel not Individual      | %L1-RR%    | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | L2 TSS Investigator NO group          | L2 Review Requested | L2 Disproved | Pass - Permissible Sectoral      | %L2-RR%    | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | L3 TSS Sanction Investigator NO group | L3 Review Requested | L3 Disproved | Sanctions: Pass - False Positive | %L3-RR%    | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | L3 TSS Fraud Investigator NO group    | L3 Review Requested | L3 Disproved | Fraud: Pass - False Positive     | %L3-RR%    | tss_g_fraud_iban    | Fraud      | On     |

  @145-105
    @Functional
    @Positive
    @WLM
    @Sepa
    @Batch
    @Permissions
    @Workflows
    @ChangingStatus
  Scenario Outline: 20-105 Verify that the "<User>" user can perform the "Concern" action on the WLM SEPA Batch Alert Details screen (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: <4-eyes>)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Batch                  |
      | Type/Sub-Type          | Filtering Transactions |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
      | Message ID no prefix   | <Message ID>           |
    And I open the first not locked not confirmed alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I confirm the review for all matches on the WLM SEPA Batch Alert Details screen
    And I perform the "Concern" key action on the WLM SEPA Batch Alert Details screen
    And I add a comment and save changes on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA Batch Alert Details screen
    And I am on Main Menu
    And I log out

    @EBE000320-4044
    Examples:
      | User                                  | Status Before       | Status After | Outcome                             | Message ID | Check Reason        | Match Type | 4-eyes |
      | L3 TSS Sanction Investigator NO group | L3 Review Requested | L3 Concern   | Sanctions: Concern - Company Policy | %L3-RR%    | tss_g_sanc_ent_bic6 | Sanctions  | On     |
      | L3 TSS Fraud Investigator NO group    | L3 Review Requested | L3 Concern   | Fraud: Concern – Fraud              | %L3-RR%    | tss_g_fraud_iban    | Fraud      | On     |

  @145-106
    @Functional
    @Negative
    @WLM
    @Sepa
    @Batch
    @Permissions
    @Workflows
    @ActionBlock
    @NotChangingStatus
  Scenario Outline: 20-106 Verify that the "<User>" user cannot perform the "<Action>" action on the WLM SEPA Batch Alert Details screen (From status: <Status Before>, 4-eyes: <4-eyes>)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Batch                  |
      | Type/Sub-Type          | Filtering Transactions |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | <Status Before>        |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that I cannot see the "<Action>" key action button on the WLM SEPA Batch Alert Details screen
    And I am on Main Menu
    And I log out

    @EBE000320-4044
    Examples:
      | User                                  | Action  | Status Before           | Check Reason        | 4-eyes |
      | L1 TSS Investigator NO group          | Disprove | L1 New                  | tss_g_sanc_ent_bic6 | On     |
      | L1 TSS Investigator NO group          | Release  | L1 Review Requested     | tss_g_sanc_ent_bic6 | On     |
      | L2 TSS Investigator NO group          | Disprove | L2 Pending              | tss_g_sanc_ent_bic6 | On     |
      | L2 TSS Investigator NO group          | Disprove | L2 Awaiting Information | tss_g_sanc_ent_bic6 | On     |
      | L2 TSS Investigator NO group          | Disprove | L2 Information Received | tss_g_sanc_ent_bic6 | On     |
      | L2 TSS Investigator NO group          | Release  | L2 Review Requested     | tss_g_sanc_ent_bic6 | On     |
      | L3 TSS Sanction Investigator NO group | Disprove | L3 Pending              | tss_g_sanc_ent_bic6 | On     |
      | L3 TSS Sanction Investigator NO group | Disprove | L3 Awaiting Information | tss_g_sanc_ent_bic6 | On     |
      | L3 TSS Sanction Investigator NO group | Disprove | L3 Information Received | tss_g_sanc_ent_bic6 | On     |
      | L3 TSS Sanction Investigator NO group | Disprove | L3 Advice Received      | tss_g_sanc_ent_bic6 | On     |
      | L3 TSS Sanction Investigator NO group | Concern  | L3 Pending              | tss_g_sanc_ent_bic6 | On     |
      | L3 TSS Sanction Investigator NO group | Concern  | L3 Awaiting Information | tss_g_sanc_ent_bic6 | On     |
      | L3 TSS Sanction Investigator NO group | Concern  | L3 Information Received | tss_g_sanc_ent_bic6 | On     |
      | L3 TSS Sanction Investigator NO group | Concern  | L3 Advice Received      | tss_g_sanc_ent_bic6 | On     |
      | L3 TSS Sanction Investigator NO group | Release  | L3 Review Requested     | tss_g_sanc_ent_bic6 | On     |
      | L3 TSS Sanction Investigator NO group | Cancel   | L3 Review Requested     | tss_g_sanc_ent_bic6 | On     |
      | L3 TSS Sanction Investigator NO group | Freeze   | L3 Review Requested     | tss_g_sanc_ent_bic6 | On     |
      | L3 TSS Fraud Investigator NO group    | Disprove | L3 Pending              | tss_g_fraud_iban    | On     |
      | L3 TSS Fraud Investigator NO group    | Disprove | L3 Awaiting Information | tss_g_fraud_iban    | On     |
      | L3 TSS Fraud Investigator NO group    | Disprove | L3 Information Received | tss_g_fraud_iban    | On     |
      | L3 TSS Fraud Investigator NO group    | Disprove | L3 Advice Received      | tss_g_fraud_iban    | On     |
      | L3 TSS Fraud Investigator NO group    | Concern  | L3 Pending              | tss_g_fraud_iban    | On     |
      | L3 TSS Fraud Investigator NO group    | Concern  | L3 Awaiting Information | tss_g_fraud_iban    | On     |
      | L3 TSS Fraud Investigator NO group    | Concern  | L3 Information Received | tss_g_fraud_iban    | On     |
      | L3 TSS Fraud Investigator NO group    | Concern  | L3 Advice Received      | tss_g_fraud_iban    | On     |
      | L3 TSS Fraud Investigator NO group    | Release  | L3 Review Requested     | tss_g_fraud_iban    | On     |
      | L3 TSS Fraud Investigator NO group    | Cancel   | L3 Review Requested     | tss_g_fraud_iban    | On     |
      | L3 TSS Fraud Investigator NO group    | Seize    | L3 Review Requested     | tss_g_fraud_iban    | On     |

  @145-116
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

    @EBE000320-4315_ON
    Examples:
      | User                                  | Action   | Status Before       | Status After | Org Unit           | Outcome                            | Check Reason        | Message ID | Source    | Match     | 4-eyes |
      | L1 TSS Investigator NO group          | Disprove | L1 Review Requested | L1 Disproved | Nordea Bank Norway | NSI - Vessel not Individual        | tss_g_sanc_ind_name | %L1-RR%    | Batch     | Sanctions | On     |

      | L2 TSS Investigator NO group          | Disprove | L2 Review Requested | L2 Disproved | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-RR%    | Batch     | Sanctions | On     |

      | L3 TSS Sanction Investigator NO group | Disprove | L3 Review Requested | L3 Disproved | Nordea Bank Norway | Sanctions: Pass - False Positive   | tss_g_sanc_ind_name | %L3-RR%    | Batch     | Sanctions | On     |
      | L3 TSS Fraud Investigator NO group    | Disprove | L3 Review Requested | L3 Disproved | Nordea Bank Norway | Fraud: Pass - False Positive       | tss_g_fraud_iban    | %L3-RR%    | Batch     | Fraud     | On     |


  @145-118
    @Functional
    @Positive
    @Workflows
    @BasePlat
    @Permissions
    @WLM
    @SWIFT
    @ChangingStatus
  Scenario Outline: 20-118 Verify that "<User>" user can perform "<Action>" action on WLM SWIFT <Source> Alert Details screen (<Status Before> -> <Status After>, match: <Match>,org unit: <Org Unit>, 4-eyes: <4-eyes>)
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

    @EBE000320-4315_ON
    Examples:
      | User                                  | Action  | Status Before       | Status After | Org Unit           | Outcome                             | Check Reason        | Message ID | Source    | Match     | 4-eyes |
      | L3 TSS Sanction Investigator NO group | Concern | L3 Review Requested | L3 Concern   | Nordea Bank Norway | Sanctions: Concern - Company Policy | tss_g_sanc_ind_name | %L3-RR%    | Batch     | Sanctions | On     |
      | L3 TSS Fraud Investigator NO group    | Concern | L3 Review Requested | L3 Concern   | Nordea Bank Norway | Fraud: Concern – Fraud              | tss_g_fraud_iban    | %L3-RR%    | Batch     | Fraud     | On     |

  @145-122
    @Functional
    @Negative
    @Workflows
    @BasePlat
    @Permissions
    @WLM
    @SWIFT
    @ActionUnavailable
  Scenario Outline: 20-122 Verify that "<User>" user cannot perform "<Action>" action from "<Status Before>" status on WLM SWIFT <Source> Alert Details screen (org unit: <Org Unit>, 4-eyes: <4-eyes>)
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

    @EBE000320-4315_ON
    Examples:
      | User                                  | Action   | Status Before           | Org Unit           | Check Reason        | Message ID | Source    | 4-eyes |
      | L1 TSS Investigator NO group          | Disprove | L1 New                  | Nordea Bank Norway | tss_g_sanc_ind_name |            | Batch     | On     |

      | L2 TSS Investigator NO group          | Disprove | L2 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name |            | Batch     | On     |
      | L2 TSS Investigator NO group          | Disprove | L2 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name |            | Batch     | On     |
      | L2 TSS Investigator NO group          | Disprove | L2 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name |            | Batch     | On     |

      | L3 TSS Sanction Trainee NO group      | Disprove | L3 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name |            | Batch     | On     |
      | L3 TSS Sanction Trainee NO group      | Disprove | L3 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name |            | Batch     | On     |
      | L3 TSS Sanction Trainee NO group      | Disprove | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name |            | Batch     | On     |
      | L3 TSS Sanction Trainee NO group      | Disprove | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name |            | Batch     | On     |
      | L3 TSS Sanction Trainee NO group      | Disprove | L3 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name |            | Batch     | On     |
      | L3 TSS Fraud Trainee NO group         | Disprove | L3 Pending              | Nordea Bank Norway | tss_g_fraud_iban    |            | Batch     | On     |
      | L3 TSS Fraud Trainee NO group         | Disprove | L3 Awaiting Information | Nordea Bank Norway | tss_g_fraud_iban    |            | Batch     | On     |
      | L3 TSS Fraud Trainee NO group         | Disprove | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    |            | Batch     | On     |
      | L3 TSS Fraud Trainee NO group         | Disprove | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    |            | Batch     | On     |
      | L3 TSS Fraud Trainee NO group         | Disprove | L3 Review Requested     | Nordea Bank Norway | tss_g_fraud_iban    |            | Batch     | On     |
      | L3 TSS Sanction Investigator NO group | Disprove | L3 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name |            | Batch     | On     |
      | L3 TSS Sanction Investigator NO group | Disprove | L3 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name |            | Batch     | On     |
      | L3 TSS Sanction Investigator NO group | Disprove | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name |            | Batch     | On     |
      | L3 TSS Sanction Investigator NO group | Disprove | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name |            | Batch     | On     |
      | L3 TSS Fraud Investigator NO group    | Disprove | L3 Pending              | Nordea Bank Norway | tss_g_fraud_iban    |            | Batch     | On     |
      | L3 TSS Fraud Investigator NO group    | Disprove | L3 Awaiting Information | Nordea Bank Norway | tss_g_fraud_iban    |            | Batch     | On     |
      | L3 TSS Fraud Investigator NO group    | Disprove | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    |            | Batch     | On     |
      | L3 TSS Fraud Investigator NO group    | Disprove | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    |            | Batch     | On     |
      | L3 TSS Sanction Trainee NO group      | Concern  | L3 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name |            | Batch     | On     |
      | L3 TSS Sanction Trainee NO group      | Concern  | L3 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name |            | Batch     | On     |
      | L3 TSS Sanction Trainee NO group      | Concern  | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name |            | Batch     | On     |
      | L3 TSS Sanction Trainee NO group      | Concern  | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name |            | Batch     | On     |
      | L3 TSS Sanction Trainee NO group      | Concern  | L3 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name |            | Batch     | On     |
      | L3 TSS Fraud Trainee NO group         | Concern  | L3 Pending              | Nordea Bank Norway | tss_g_fraud_iban    |            | Batch     | On     |
      | L3 TSS Fraud Trainee NO group         | Concern  | L3 Awaiting Information | Nordea Bank Norway | tss_g_fraud_iban    |            | Batch     | On     |
      | L3 TSS Fraud Trainee NO group         | Concern  | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    |            | Batch     | On     |
      | L3 TSS Fraud Trainee NO group         | Concern  | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    |            | Batch     | On     |
      | L3 TSS Fraud Trainee NO group         | Concern  | L3 Review Requested     | Nordea Bank Norway | tss_g_fraud_iban    |            | Batch     | On     |
      | L3 TSS Sanction Investigator NO group | Concern  | L3 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name |            | Batch     | On     |
      | L3 TSS Sanction Investigator NO group | Concern  | L3 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name |            | Batch     | On     |
      | L3 TSS Sanction Investigator NO group | Concern  | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name |            | Batch     | On     |
      | L3 TSS Sanction Investigator NO group | Concern  | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name |            | Batch     | On     |
      | L3 TSS Fraud Investigator NO group    | Concern  | L3 Pending              | Nordea Bank Norway | tss_g_fraud_iban    |            | Batch     | On     |
      | L3 TSS Fraud Investigator NO group    | Concern  | L3 Awaiting Information | Nordea Bank Norway | tss_g_fraud_iban    |            | Batch     | On     |
      | L3 TSS Fraud Investigator NO group    | Concern  | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    |            | Batch     | On     |
      | L3 TSS Fraud Investigator NO group    | Concern  | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    |            | Batch     | On     |
