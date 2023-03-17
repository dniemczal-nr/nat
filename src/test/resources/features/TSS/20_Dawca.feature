
  @20-117
  @Functional
  @Positive
  @Workflows
  @BasePlat
  @Permissions
  @WLM
  @SWIFT
  @ChangingStatus
  Scenario Outline: 20-117 Verify that "<User>" user can perform "<Action>" action on WLM SWIFT <Source> Alert Details screen (<Status Before> -> <Status After>, match: <Match>, org unit: <Org Unit>, 4-eyes: <4-eyes>)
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
      | L3 TSS Sanction Investigator NO group | Concern | L3 Pending              | L3 Concern   | Nordea Bank Norway | Sanctions: Concern - Company Policy | tss_g_sanc_ind_name | %L3-P%     | Batch     | Sanctions | Off    |
      | L3 TSS Sanction Investigator NO group | Concern | L3 Awaiting Information | L3 Concern   | Nordea Bank Norway | Sanctions: Concern - Company Policy | tss_g_sanc_ind_name | %L3-AI%    | Batch     | Sanctions | Off    |
      | L3 TSS Sanction Investigator NO group | Concern | L3 Information Received | L3 Concern   | Nordea Bank Norway | Sanctions: Concern - Company Policy | tss_g_sanc_ind_name | %L3-IR%    | Batch     | Sanctions | Off    |
      | L3 TSS Sanction Investigator NO group | Concern | L3 Advice Received      | L3 Concern   | Nordea Bank Norway | Sanctions: Concern - Company Policy | tss_g_sanc_ind_name | %L3-AR%    | Batch     | Sanctions | Off    |
      | L3 TSS Fraud Investigator NO group    | Concern | L3 Pending              | L3 Concern   | Nordea Bank Norway | Fraud: Concern – Fraud              | tss_g_fraud_iban    | %L3-P%     | Batch     | Fraud     | Off    |
      | L3 TSS Fraud Investigator NO group    | Concern | L3 Awaiting Information | L3 Concern   | Nordea Bank Norway | Fraud: Concern – Fraud              | tss_g_fraud_iban    | %L3-AI%    | Batch     | Fraud     | Off    |
      | L3 TSS Fraud Investigator NO group    | Concern | L3 Information Received | L3 Concern   | Nordea Bank Norway | Fraud: Concern – Fraud              | tss_g_fraud_iban    | %L3-IR%    | Batch     | Fraud     | Off    |
      | L3 TSS Fraud Investigator NO group    | Concern | L3 Advice Received      | L3 Concern   | Nordea Bank Norway | Fraud: Concern – Fraud              | tss_g_fraud_iban    | %L3-AR%    | Batch     | Fraud     | Off    |

  @20-118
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

    @EBE000320-4315_OFF
    Examples:
      | User                                  | Action  | Status Before       | Status After | Org Unit           | Outcome                             | Check Reason        | Message ID | Source    | Match     | 4-eyes |
      | L3 TSS Sanction Investigator NO group | Release | L3 Review Requested | L3 Released  | Nordea Bank Norway | Sanctions: Pass - False Positive    | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Sanctions | Off    |
      | L3 TSS Fraud Investigator NO group    | Release | L3 Review Requested | L3 Released  | Nordea Bank Norway | Fraud: Pass - False Positive        | tss_g_fraud_iban    | %L3-RR%    | Real Time | Fraud     | Off    |
      | L3 TSS Sanction Investigator NO group | Concern | L3 Review Requested | L3 Concern   | Nordea Bank Norway | Sanctions: Concern - Company Policy | tss_g_sanc_ind_name | %L3-RR%    | Batch     | Sanctions | Off    |
      | L3 TSS Fraud Investigator NO group    | Concern | L3 Review Requested | L3 Concern   | Nordea Bank Norway | Fraud: Concern – Fraud              | tss_g_fraud_iban    | %L3-RR%    | Batch     | Fraud     | Off    |

    @EBE000320-4315_ON
    Examples:
      | User                                  | Action  | Status Before       | Status After | Org Unit           | Outcome                             | Check Reason        | Message ID | Source    | Match     | 4-eyes |
      | L3 TSS Sanction Investigator NO group | Release | L3 Review Requested | L3 Released  | Nordea Bank Norway | Sanctions: Pass - False Positive    | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Sanctions | On     |
      | L3 TSS Fraud Investigator NO group    | Release | L3 Review Requested | L3 Released  | Nordea Bank Norway | Fraud: Pass - False Positive        | tss_g_fraud_iban    | %L3-RR%    | Real Time | Fraud     | On     |
      | L3 TSS Sanction Investigator NO group | Concern | L3 Review Requested | L3 Concern   | Nordea Bank Norway | Sanctions: Concern - Company Policy | tss_g_sanc_ind_name | %L3-RR%    | Batch     | Sanctions | On     |
      | L3 TSS Fraud Investigator NO group    | Concern | L3 Review Requested | L3 Concern   | Nordea Bank Norway | Fraud: Concern – Fraud              | tss_g_fraud_iban    | %L3-RR%    | Batch     | Fraud     | On     |

  @20-119
  @Functional
  @Positive
  @Workflows
  @BasePlat
  @Permissions
  @WLM
  @SWIFT
  @ChangingStatus
  Scenario Outline: 20-119 Verify that "<User>" user can perform "<Action>" action on WLM SWIFT <Source> Alert Details screen (<Status Before> -> <Status After>, match: <Match>, org unit: <Org Unit>, 4-eyes: <4-eyes>)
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

    @EBE000320-4315_ON
    Examples:
      | User                         | Action                          | Status Before           | Status After            | Org Unit           | Outcome             | Check Reason        | Message ID | Source    | Match     | 4-eyes |
      | L2 TSS Investigator NO group | Request Transaction Information | L2 Pending              | L2 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L2-P%     | Real Time | Sanctions | On     |
      | L2 TSS Investigator NO group | Request Transaction Information | L2 Information Received | L2 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L2-IR%    | Real Time | Sanctions | On     |
      | L2 TSS Investigator NO group | Request Transaction Information | L2 Review Requested     | L2 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L2-RR%    | Real Time | Sanctions | On     |
      | L2 TSS Trainee NO group      | Request Transaction Information | L2 Pending              | L2 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L2-P%     | Real Time | Sanctions | On     |
      | L2 TSS Trainee NO group      | Request Transaction Information | L2 Information Received | L2 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L2-IR%    | Real Time | Sanctions | On     |

  @20-120
  @Functional
  @Positive
  @Workflows
  @BasePlat
  @Permissions
  @WLM
  @SWIFT
  @ChangingStatus
  Scenario Outline: 20-120 Verify that "<User>" user can perform "<Action>" action on WLM SWIFT <Source> Alert Details screen (<Status Before> -> <Status After>, match: <Match>, org unit: <Org Unit>, 4-eyes: <4-eyes>)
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

    @EBE000320-4315_ON
    Examples:
      | User                                  | Action                          | Status Before           | Status After            | Org Unit           | Outcome             | Check Reason        | Message ID | Source    | Match     | 4-eyes |
      | L3 TSS Sanction Investigator NO group | Request Transaction Information | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L3-P%     | Real Time | Sanctions | On     |
      | L3 TSS Sanction Investigator NO group | Request Transaction Information | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Sanctions | On     |
      | L3 TSS Sanction Investigator NO group | Request Transaction Information | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Sanctions | On     |
      | L3 TSS Sanction Investigator NO group | Request Transaction Information | L3 Review Requested     | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Sanctions | On     |
      | L3 TSS Fraud Investigator NO group    | Request Transaction Information | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | %L3-P%     | Real Time | Fraud     | On     |
      | L3 TSS Fraud Investigator NO group    | Request Transaction Information | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | %L3-AR%    | Real Time | Fraud     | On     |
      | L3 TSS Fraud Investigator NO group    | Request Transaction Information | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | %L3-IR%    | Real Time | Fraud     | On     |
      | L3 TSS Fraud Investigator NO group    | Request Transaction Information | L3 Review Requested     | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | %L3-RR%    | Real Time | Fraud     | On     |
      | L3 TSS Sanction Trainee NO group      | Request Transaction Information | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L3-P%     | Real Time | Sanctions | On     |
      | L3 TSS Sanction Trainee NO group      | Request Transaction Information | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Sanctions | On     |
      | L3 TSS Sanction Trainee NO group      | Request Transaction Information | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Sanctions | On     |
      | L3 TSS Fraud Trainee NO group         | Request Transaction Information | L3 Pending              | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | %L3-P%     | Real Time | Fraud     | On     |
      | L3 TSS Fraud Trainee NO group         | Request Transaction Information | L3 Advice Received      | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | %L3-AR%    | Real Time | Fraud     | On     |
      | L3 TSS Fraud Trainee NO group         | Request Transaction Information | L3 Information Received | L3 Awaiting Information | Nordea Bank Norway | Request Information | tss_g_fraud_iban    | %L3-IR%    | Real Time | Fraud     | On     |
      | L3 TSS Sanction Investigator NO group | Request Advice                  | L3 Pending              | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-P%     | Real Time | Sanctions | On     |
      | L3 TSS Sanction Investigator NO group | Request Advice                  | L3 Awaiting Information | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Sanctions | On     |
      | L3 TSS Sanction Investigator NO group | Request Advice                  | L3 Advice Received      | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Sanctions | On     |
      | L3 TSS Sanction Investigator NO group | Request Advice                  | L3 Information Received | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Sanctions | On     |
      | L3 TSS Sanction Investigator NO group | Request Advice                  | L3 Review Requested     | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-RR%    | Real Time | Sanctions | On     |
      | L3 TSS Fraud Investigator NO group    | Request Advice                  | L3 Pending              | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-P%     | Real Time | Fraud     | On     |
      | L3 TSS Fraud Investigator NO group    | Request Advice                  | L3 Awaiting Information | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-AI%    | Real Time | Fraud     | On     |
      | L3 TSS Fraud Investigator NO group    | Request Advice                  | L3 Advice Received      | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-AR%    | Real Time | Fraud     | On     |
      | L3 TSS Fraud Investigator NO group    | Request Advice                  | L3 Information Received | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-IR%    | Real Time | Fraud     | On     |
      | L3 TSS Fraud Investigator NO group    | Request Advice                  | L3 Review Requested     | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-RR%    | Real Time | Fraud     | On     |
      | L3 TSS Sanction Trainee NO group      | Request Advice                  | L3 Pending              | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-P%     | Real Time | Sanctions | On     |
      | L3 TSS Sanction Trainee NO group      | Request Advice                  | L3 Awaiting Information | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Sanctions | On     |
      | L3 TSS Sanction Trainee NO group      | Request Advice                  | L3 Advice Received      | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-AR%    | Real Time | Sanctions | On     |
      | L3 TSS Sanction Trainee NO group      | Request Advice                  | L3 Information Received | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_sanc_ind_name | %L3-IR%    | Real Time | Sanctions | On     |
      | L3 TSS Fraud Trainee NO group         | Request Advice                  | L3 Pending              | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-P%     | Real Time | Fraud     | On     |
      | L3 TSS Fraud Trainee NO group         | Request Advice                  | L3 Awaiting Information | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-AI%    | Real Time | Fraud     | On     |
      | L3 TSS Fraud Trainee NO group         | Request Advice                  | L3 Advice Received      | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-AR%    | Real Time | Fraud     | On     |
      | L3 TSS Fraud Trainee NO group         | Request Advice                  | L3 Information Received | L3 Awaiting Advice      | Nordea Bank Norway | Request Advice      | tss_g_fraud_iban    | %L3-IR%    | Real Time | Fraud     | On     |

  @20-121
  @Functional
  @Positive
  @Workflows
  @BasePlat
  @Permissions
  @WLM
  @SWIFT
  @ChangingStatus
  Scenario Outline: 20-121 Verify that "<User>" user can perform "<Action>" action on WLM SWIFT <Source> Alert Details screen (<Status Before> -> <Status After>, match: <Match>, org unit: <Org Unit>, 4-eyes: <4-eyes>)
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

    @EBE000320-4315_ON
    Examples:
      | User                                  | Action          | Status Before           | Status After            | Org Unit           | Check Reason        | Message ID | Source    | Match     | 4-eyes |
      | L2 TSS Investigator NO group          | Info Received   | L2 Awaiting Information | L2 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-AI%    | Real Time | Sanctions | On     |
      | L2 TSS Trainee NO group               | Info Received   | L2 Awaiting Information | L2 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-AI%    | Real Time | Sanctions | On     |

      | L3 TSS Sanction Investigator NO group | Info Received   | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Sanctions | On     |
      | L3 TSS Fraud Investigator NO group    | Info Received   | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Real Time | Fraud     | On     |
      | L3 TSS Sanction Trainee NO group      | Info Received   | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Real Time | Sanctions | On     |
      | L3 TSS Fraud Trainee NO group         | Info Received   | L3 Awaiting Information | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Real Time | Fraud     | On     |
      | L3 TSS Sanction Investigator NO group | Advice Received | L3 Awaiting Advice      | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AA%    | Real Time | Sanctions | On     |
      | L3 TSS Fraud Investigator NO group    | Advice Received | L3 Awaiting Advice      | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AA%    | Real Time | Fraud     | On     |
      | L3 TSS Sanction Trainee NO group      | Advice Received | L3 Awaiting Advice      | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AA%    | Real Time | Sanctions | On     |
      | L3 TSS Fraud Trainee NO group         | Advice Received | L3 Awaiting Advice      | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AA%    | Real Time | Fraud     | On     |

  @20-122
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
      | L3 TSS Sanction Trainee NO group | Disprove | L3 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name |            | Batch     | Off    |
      | L3 TSS Sanction Trainee NO group | Disprove | L3 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name |            | Batch     | Off    |
      | L3 TSS Sanction Trainee NO group | Disprove | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name |            | Batch     | Off    |
      | L3 TSS Sanction Trainee NO group | Disprove | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name |            | Batch     | Off    |
      | L3 TSS Sanction Trainee NO group | Disprove | L3 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name |            | Batch     | Off    |
      | L3 TSS Fraud Trainee NO group    | Disprove | L3 Pending              | Nordea Bank Norway | tss_g_fraud_iban    |            | Batch     | Off    |
      | L3 TSS Fraud Trainee NO group    | Disprove | L3 Awaiting Information | Nordea Bank Norway | tss_g_fraud_iban    |            | Batch     | Off    |
      | L3 TSS Fraud Trainee NO group    | Disprove | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    |            | Batch     | Off    |
      | L3 TSS Fraud Trainee NO group    | Disprove | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    |            | Batch     | Off    |
      | L3 TSS Fraud Trainee NO group    | Disprove | L3 Review Requested     | Nordea Bank Norway | tss_g_fraud_iban    |            | Batch     | Off    |
      | L3 TSS Sanction Trainee NO group | Concern  | L3 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name |            | Batch     | Off    |
      | L3 TSS Sanction Trainee NO group | Concern  | L3 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name |            | Batch     | Off    |
      | L3 TSS Sanction Trainee NO group | Concern  | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name |            | Batch     | Off    |
      | L3 TSS Sanction Trainee NO group | Concern  | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name |            | Batch     | Off    |
      | L3 TSS Sanction Trainee NO group | Concern  | L3 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name |            | Batch     | Off    |
      | L3 TSS Fraud Trainee NO group    | Concern  | L3 Pending              | Nordea Bank Norway | tss_g_fraud_iban    |            | Batch     | Off    |
      | L3 TSS Fraud Trainee NO group    | Concern  | L3 Awaiting Information | Nordea Bank Norway | tss_g_fraud_iban    |            | Batch     | Off    |
      | L3 TSS Fraud Trainee NO group    | Concern  | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    |            | Batch     | Off    |
      | L3 TSS Fraud Trainee NO group    | Concern  | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    |            | Batch     | Off    |
      | L3 TSS Fraud Trainee NO group    | Concern  | L3 Review Requested     | Nordea Bank Norway | tss_g_fraud_iban    |            | Batch     | Off    |

    @EBE000320-4315_ON
    Examples:
      | User                                  | Action   | Status Before           | Org Unit           | Check Reason        | Message ID | Source    | 4-eyes |
      | L1 TSS Trainee NO group               | Escalate | L1 New                  | Nordea Bank Norway | tss_g_sanc_ind_name | %L1-N%     | Real Time | On     |
      | L1 TSS Trainee NO group               | Escalate | L1 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L1-RR%    | Real Time | On     |
      | L1 TSS Trainee NO group               | Release  | L1 New                  | Nordea Bank Norway | tss_g_sanc_ind_name | %L1-N%     | Real Time | On     |
      | L1 TSS Trainee NO group               | Release  | L1 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L1-RR%    | Real Time | On     |
      | L1 TSS Investigator NO group          | Release  | L1 New                  | Nordea Bank Norway | tss_g_sanc_ind_name | %L1-N%     | Real Time | On     |
      | L1 TSS Investigator NO group          | Disprove | L1 New                  | Nordea Bank Norway | tss_g_sanc_ind_name |            | Batch     | On     |

      | L2 TSS Trainee NO group               | Escalate | L2 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-P%     | Real Time | On     |
      | L2 TSS Trainee NO group               | Escalate | L2 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-RR%    | Real Time | On     |
      | L2 TSS Trainee NO group               | Escalate | L2 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-AI%    | Real Time | On     |
      | L2 TSS Trainee NO group               | Escalate | L2 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-IR%    | Real Time | On     |
      | L2 TSS Trainee NO group               | Release  | L2 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-P%     | Real Time | On     |
      | L2 TSS Trainee NO group               | Release  | L2 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-RR%    | Real Time | On     |
      | L2 TSS Trainee NO group               | Release  | L2 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-AI%    | Real Time | On     |
      | L2 TSS Trainee NO group               | Release  | L2 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-IR%    | Real Time | On     |
      | L2 TSS Investigator NO group          | Release  | L2 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-P%     | Real Time | On     |
      | L2 TSS Investigator NO group          | Release  | L2 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-AI%    | Real Time | On     |
      | L2 TSS Investigator NO group          | Release  | L2 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L2-IR%    | Real Time | On     |
      | L2 TSS Investigator NO group          | Disprove | L2 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name |            | Batch     | On     |
      | L2 TSS Investigator NO group          | Disprove | L2 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name |            | Batch     | On     |
      | L2 TSS Investigator NO group          | Disprove | L2 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name |            | Batch     | On     |

      | L3 TSS Sanction Trainee NO group      | Release  | L3 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-P%     | Real Time | On     |
      | L3 TSS Sanction Trainee NO group      | Release  | L3 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-RR%    | Real Time | On     |
      | L3 TSS Sanction Trainee NO group      | Release  | L3 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Real Time | On     |
      | L3 TSS Sanction Trainee NO group      | Release  | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-IR%    | Real Time | On     |
      | L3 TSS Sanction Trainee NO group      | Release  | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AR%    | Real Time | On     |
      | L3 TSS Fraud Trainee NO group         | Release  | L3 Pending              | Nordea Bank Norway | tss_g_fraud_iban    | %L3-P%     | Real Time | On     |
      | L3 TSS Fraud Trainee NO group         | Release  | L3 Review Requested     | Nordea Bank Norway | tss_g_fraud_iban    | %L3-RR%    | Real Time | On     |
      | L3 TSS Fraud Trainee NO group         | Release  | L3 Awaiting Information | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Real Time | On     |
      | L3 TSS Fraud Trainee NO group         | Release  | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-IR%    | Real Time | On     |
      | L3 TSS Fraud Trainee NO group         | Release  | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AR%    | Real Time | On     |
      | L3 TSS Sanction Investigator NO group | Release  | L3 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-P%     | Real Time | On     |
      | L3 TSS Sanction Investigator NO group | Release  | L3 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Real Time | On     |
      | L3 TSS Sanction Investigator NO group | Release  | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-IR%    | Real Time | On     |
      | L3 TSS Sanction Investigator NO group | Release  | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AR%    | Real Time | On     |
      | L3 TSS Fraud Investigator NO group    | Release  | L3 Pending              | Nordea Bank Norway | tss_g_fraud_iban    | %L3-P%     | Real Time | On     |
      | L3 TSS Fraud Investigator NO group    | Release  | L3 Awaiting Information | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Real Time | On     |
      | L3 TSS Fraud Investigator NO group    | Release  | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-IR%    | Real Time | On     |
      | L3 TSS Fraud Investigator NO group    | Release  | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AR%    | Real Time | On     |
      | L3 TSS Sanction Trainee NO group      | Cancel   | L3 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-P%     | Real Time | On     |
      | L3 TSS Sanction Trainee NO group      | Cancel   | L3 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-RR%    | Real Time | On     |
      | L3 TSS Sanction Trainee NO group      | Cancel   | L3 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Real Time | On     |
      | L3 TSS Sanction Trainee NO group      | Cancel   | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-IR%    | Real Time | On     |
      | L3 TSS Sanction Trainee NO group      | Cancel   | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AR%    | Real Time | On     |
      | L3 TSS Fraud Trainee NO group         | Cancel   | L3 Pending              | Nordea Bank Norway | tss_g_fraud_iban    | %L3-P%     | Real Time | On     |
      | L3 TSS Fraud Trainee NO group         | Cancel   | L3 Review Requested     | Nordea Bank Norway | tss_g_fraud_iban    | %L3-RR%    | Real Time | On     |
      | L3 TSS Fraud Trainee NO group         | Cancel   | L3 Awaiting Information | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Real Time | On     |
      | L3 TSS Fraud Trainee NO group         | Cancel   | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-IR%    | Real Time | On     |
      | L3 TSS Fraud Trainee NO group         | Cancel   | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AR%    | Real Time | On     |
      | L3 TSS Sanction Investigator NO group | Cancel   | L3 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-P%     | Real Time | On     |
      | L3 TSS Sanction Investigator NO group | Cancel   | L3 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Real Time | On     |
      | L3 TSS Sanction Investigator NO group | Cancel   | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-IR%    | Real Time | On     |
      | L3 TSS Sanction Investigator NO group | Cancel   | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AR%    | Real Time | On     |
      | L3 TSS Fraud Investigator NO group    | Cancel   | L3 Pending              | Nordea Bank Norway | tss_g_fraud_iban    | %L3-P%     | Real Time | On     |
      | L3 TSS Fraud Investigator NO group    | Cancel   | L3 Awaiting Information | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Real Time | On     |
      | L3 TSS Fraud Investigator NO group    | Cancel   | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-IR%    | Real Time | On     |
      | L3 TSS Fraud Investigator NO group    | Cancel   | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AR%    | Real Time | On     |
      | L3 TSS Sanction Trainee NO group      | Freeze   | L3 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-P%     | Real Time | On     |
      | L3 TSS Sanction Trainee NO group      | Freeze   | L3 Review Requested     | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-RR%    | Real Time | On     |
      | L3 TSS Sanction Trainee NO group      | Freeze   | L3 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Real Time | On     |
      | L3 TSS Sanction Trainee NO group      | Freeze   | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-IR%    | Real Time | On     |
      | L3 TSS Sanction Trainee NO group      | Freeze   | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AR%    | Real Time | On     |
      | L3 TSS Sanction Investigator NO group | Freeze   | L3 Pending              | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-P%     | Real Time | On     |
      | L3 TSS Sanction Investigator NO group | Freeze   | L3 Awaiting Information | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AI%    | Real Time | On     |
      | L3 TSS Sanction Investigator NO group | Freeze   | L3 Information Received | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-IR%    | Real Time | On     |
      | L3 TSS Sanction Investigator NO group | Freeze   | L3 Advice Received      | Nordea Bank Norway | tss_g_sanc_ind_name | %L3-AR%    | Real Time | On     |
      | L3 TSS Fraud Trainee NO group         | Seize    | L3 Pending              | Nordea Bank Norway | tss_g_fraud_iban    | %L3-P%     | Real Time | On     |
      | L3 TSS Fraud Trainee NO group         | Seize    | L3 Review Requested     | Nordea Bank Norway | tss_g_fraud_iban    | %L3-RR%    | Real Time | On     |
      | L3 TSS Fraud Trainee NO group         | Seize    | L3 Awaiting Information | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Real Time | On     |
      | L3 TSS Fraud Trainee NO group         | Seize    | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-IR%    | Real Time | On     |
      | L3 TSS Fraud Trainee NO group         | Seize    | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AR%    | Real Time | On     |
      | L3 TSS Fraud Investigator NO group    | Seize    | L3 Pending              | Nordea Bank Norway | tss_g_fraud_iban    | %L3-P%     | Real Time | On     |
      | L3 TSS Fraud Investigator NO group    | Seize    | L3 Awaiting Information | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AI%    | Real Time | On     |
      | L3 TSS Fraud Investigator NO group    | Seize    | L3 Information Received | Nordea Bank Norway | tss_g_fraud_iban    | %L3-IR%    | Real Time | On     |
      | L3 TSS Fraud Investigator NO group    | Seize    | L3 Advice Received      | Nordea Bank Norway | tss_g_fraud_iban    | %L3-AR%    | Real Time | On     |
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

  @20-123
  @Functional
  @Positive
  @Workflows
  @WLM
  @SWIFT
  @AutomatedEscalation
  Scenario Outline: 20-123 Verify that Automated Escalation works for WLM SWIFT <Source> alerts (org unit: <Organization Unit>, match: <Match>)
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
      | L3 TSS International Units Investigator CN group | Nordea Bank Shanghai | tss_g_sanc_ind_name |            | Batch     | Sanctions |
      | L3 TSS International Units Investigator CN group | Nordea Bank Shanghai | tss_g_fraud_iban    |            | Batch     | Fraud     |

  @20-124
  @Functional
  @Positive
  @Workflows
  @BasePlat
  @Permissions
  @WLM
  @SWIFT
  @CPL
  Scenario Outline: 20-124 Verify that "<User>" user can request adding transaction to CPL through "<Action>" workflow action on WLM SWIFT <Source> Alert Details screen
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
      | L3 TSS Sanction Investigator NO group | Concern | L3 Concern   | Sanctions: Concern - Company Policy |            | tss_g_sanc_ind_name | Batch     | Request adding to CPL / Concern / L3 TSS Sanction Investigator NO group |

  @20-125
  @Functional
  @Negative
  @Workflows
  @BasePlat
  @Permissions
  @WLM
  @SWIFT
  @CPL
  Scenario Outline: 20-125 Verify that "<User>" user cannot request adding transaction to CPL through "<Action>" workflow action on WLM SWIFT <Source> Alert Details screen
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
      | L3 TSS Fraud Investigator NO group | Concern | Fraud: Concern – Fraud        |            | tss_g_fraud_iban | Batch     |

  @20-126
  @Functional
  @Positive
  @Workflows
  @WLM
  @SWIFT
  @Outcomes
  @EBE000320-4315
  Scenario Outline: 20-126 Verify that all required match outcomes are present in "Outcome" dropdown on WLM SWIFT <Source> Alert Details screen (status: <Status>)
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
      | L1 New              |            | Batch     |
      | L1 Review Requested |            | Batch     |

  @20-127
  @Functional
  @Positive
  @Workflows
  @WLM
  @SWIFT
  @Outcomes
  @EBE000320-4315
  Scenario Outline: 20-127 Verify that all required match outcomes are present in "Outcome" dropdown on WLM SWIFT <Source> Alert Details screen (status: <Status>)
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
      | L2 Pending              |            | Batch     |
      | L2 Review Requested     |            | Batch     |
      | L2 Awaiting Information |            | Batch     |
      | L2 Information Received |            | Batch     |

  @20-128
  @Functional
  @Positive
  @Workflows
  @WLM
  @SWIFT
  @Outcomes
  @EBE000320-4315
  Scenario Outline: 20-128 Verify that all required Sanctions match outcomes are present in "Outcome" dropdown on WLM SWIFT Real Time Alert Details screen (status: <Status>)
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

  @20-129
  @Functional
  @Positive
  @Workflows
  @WLM
  @SWIFT
  @Outcomes
  @EBE000320-4315
  Scenario Outline: 20-129 Verify that all required Sanctions match outcomes are present in "Outcome" dropdown on WLM SWIFT Batch Alert Details screen (status: <Status>)
    When I log into NetReveal as "L3 TSS Sanction Investigator NO group"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value               |
      | Created Between (From) | 01/01/2018          |
      | Alert Source           | Batch               |
      | Check Reason           | tss_g_sanc_ind_name |
      | Active/Inactive        | Active              |
      | Status                 | <Status>            |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that Outcome dropdown contains following options on WLM SWIFT Alert Details screen:
      | Sanctions: Pass - False Positive          |
      | Sanctions: Pass - No US Nexus             |
      | Sanctions: Pass - Sectoral Sanction       |
      | Sanctions: Pass - GFCC Exemption in Place |
      | Sanctions: Permissible - General Licence  |
      | Sanctions: Permissible - Specific Licence |
      | Sanctions: Permissible - Other            |
      | Sanctions: Concern - Company Policy       |
      | Sanctions: Concern - Sanctions            |
      | Sanctions: Concern - Lack of Information  |
      | Sanctions: Concern - AML                  |
      | Sanctions: Concern - Other Reason         |
      | Request Advice                            |
      | Request Information                       |
    And I am on Main Menu
    And I log out

    Examples:
      | Status                  |
      | L3 Pending              |
      | L3 Review Requested     |
      | L3 Awaiting Information |
      | L3 Information Received |
      | L3 Awaiting Advice      |
      | L3 Advice Received      |

  @20-130
  @Functional
  @Positive
  @Workflows
  @WLM
  @SWIFT
  @Outcomes
  @EBE000320-4315
  Scenario Outline: 20-130 Verify that all required Fraud match outcomes are present in "Outcome" dropdown on WLM SWIFT Real Time Alert Details screen (status: <Status>)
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

  @20-131
  @Functional
  @Positive
  @Workflows
  @WLM
  @SWIFT
  @Outcomes
  @EBE000320-4315
  Scenario Outline: 20-131 Verify that all required Fraud match outcomes are present in "Outcome" dropdown on WLM SWIFT Batch Alert Details screen (status: <Status>)
    When I log into NetReveal as "L3 TSS Fraud Investigator NO group"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value            |
      | Created Between (From) | 01/01/2018       |
      | Alert Source           | Batch            |
      | Check Reason           | tss_g_fraud_iban |
      | Active/Inactive        | Active           |
      | Status                 | <Status>         |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that Outcome dropdown contains following options on WLM SWIFT Alert Details screen:
      | Fraud: Pass - False Positive       |
      | Fraud: Concern – Fraud             |
      | Fraud: Concern – AML               |
      | Fraud: Concern – Misuse of Account |
      | Request Advice                     |
      | Request Information                |
    And I am on Main Menu
    And I log out

    Examples:
      | Status                  |
      | L3 Pending              |
      | L3 Awaiting Information |
      | L3 Information Received |
      | L3 Awaiting Advice      |
      | L3 Advice Received      |

  @20-132
  @WLM
  @Sepa
  @Permissions
  @TssLevel3
  @Workflows
  @Negative
  @ChangingStatus
  Scenario Outline: 20-132 Verify that a user <User> can not perform the Confirm Review action on level 3 alerts on opposite type of matches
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

  @20-133
  @WLM
  @Sepa
  @Outcome
  @Positive
  @Workflows
  @TssLevel3
  Scenario Outline: Verify that "Permissible - Other" outcome is available for L3 Sanction units (investigator, trainee) on sanction matches for L3 alerts
    When I log into NetReveal as "L3 TSS Sanction Investigator SE group"
    And I am on Main Menu
    And I change alert statuses with at_txn_identifier value like "%EBE000320-2996%"
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                     |
      | Created Between (From) | 01/01/2000                |
      | Data Source            | SWIFT_MX                  |
      | Message ID             | %EBE000320-2996%positive% |
      | Active/Inactive        | Active                    |
      | Status                 | <Statuses>                |
      | Organization Unit      | Nordea Bank Sweden        |
    And I open first alert from search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "RTAlertDetails"
    And I assert that Outcome dropdown contains following options on WLM SEPA Alert Details screen:
      | Sanctions: Permissible - Other |
    And I am on Main Menu
    And I log out

    Examples:
      | Statuses                |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Review Requested     |

  @20-134
  @WLM
  @Sepa
  @Outcome
  @Positive
  @Workflows
  @TssLevel3
  Scenario: Verify that after setting L3 Information Received alert matches outcomes to "Permissible - Other" only "Release" and "Request Review" key actions can be performed
    When I log into NetReveal as "L3 TSS Sanction Investigator SE group"
    And I am on Main Menu
    And I change alert statuses with at_txn_identifier value like "%EBE000320-2996%"
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                    |
      | Created Between (From) | 01/01/2000               |
      | Data Source            | SWIFT_MX                 |
      | Message ID             | %EBE000320-2996%outcome% |
      | Active/Inactive        | Active                   |
      | Status                 | L3 Information Received  |
      | Organization Unit      | Nordea Bank Sweden       |
    And I open first alert from search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "RTAlertDetails"
    When I set Outcome to "Sanctions: Permissible - Other" with comment "AT comment" and click Save button on Alert Details WLM SEPA screen
    And I perform the "Cancel" key action on the WLM SEPA RT Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM008 - Action cannot be performed because none of Matches have the 'Cancel' Outcome added. |
    When I perform the "Freeze" key action on the WLM SEPA RT Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM012 - Action cannot be performed because none of Matches have the 'Freeze' Outcome added. |
    When I perform the "Request Advice" key action on the WLM SEPA RT Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM018 - Action cannot be performed because none of Matches have the 'Request Advice' Outcome added. |
    When I perform the "Request Transaction Information" key action on the WLM SEPA RT Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM017 - Action cannot be performed because none of Matches have the 'Request Information' Outcome added. |
    When I perform the "Release" key action on the WLM SEPA RT Alert Details screen
    Then I assert that screen ID of the page contains: "NORDWLM_SelectReasonMandatoryAndCommentMandatory_GetNext"
    When I click button with label: "Cancel"
    Then I assert that screen ID of the page contains: "NORDWLM__RTAlertDetails"
    When I perform the "Request Review" key action on the WLM SEPA RT Alert Details screen
    Then I assert that screen ID of the page contains: "WLM__SelectReasonAndComment_Edit"
    When I click button with label: "Cancel"
    Then I assert that screen ID of the page contains: "NORDWLM__RTAlertDetails"
    And I am on Main Menu
    And I log out

  @20-135
  @WLM
  @Sepa
  @Outcome
  @Positive
  @Workflows
  @TssLevel3
  Scenario: Verify that after setting L3 Pending matches outcomes to "Permissible - Other" only "Release" and "Request Review" key actions can be performed
    When I log into NetReveal as "L3 TSS Sanction Investigator SE group"
    And I am on Main Menu
    And I change alert statuses with at_txn_identifier value like "%EBE000320-2996%"
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                    |
      | Created Between (From) | 01/01/2000               |
      | Data Source            | SWIFT_MX                 |
      | Message ID             | %EBE000320-2996%outcome% |
      | Active/Inactive        | Active                   |
      | Status                 | L3 Pending               |
      | Organization Unit      | Nordea Bank Sweden       |
    And I open first alert from search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "RTAlertDetails"
    When I set Outcome to "Sanctions: Permissible - Other" with comment "AT comment" and click Save button on Alert Details WLM SEPA screen
    And I perform the "Cancel" key action on the WLM SEPA RT Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM008 - Action cannot be performed because none of Matches have the 'Cancel' Outcome added. |
    When I perform the "Freeze" key action on the WLM SEPA RT Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM012 - Action cannot be performed because none of Matches have the 'Freeze' Outcome added. |
    When I perform the "Request Advice" key action on the WLM SEPA RT Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM018 - Action cannot be performed because none of Matches have the 'Request Advice' Outcome added. |
    When I perform the "Request Transaction Information" key action on the WLM SEPA RT Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM017 - Action cannot be performed because none of Matches have the 'Request Information' Outcome added. |
    When I perform the "Release" key action on the WLM SEPA RT Alert Details screen
    Then I assert that screen ID of the page contains: "NORDWLM_SelectReasonMandatoryAndCommentMandatory_GetNext"
    When I click button with label: "Cancel"
    Then I assert that screen ID of the page contains: "NORDWLM__RTAlertDetails"
    When I perform the "Request Review" key action on the WLM SEPA RT Alert Details screen
    Then I assert that screen ID of the page contains: "WLM__SelectReasonAndComment_Edit"
    When I click button with label: "Cancel"
    Then I assert that screen ID of the page contains: "NORDWLM__RTAlertDetails"
    And I am on Main Menu
    And I log out

  @20-136
  @WLM
  @Sepa
  @Outcome
  @Positive
  @Workflows
  @TssLevel3
  Scenario: Verify that after setting L3 Review Requested alert matches outcomes to "Permissible - Other" only "Release" and "Request Review" key actions can be performed
    When I log into NetReveal as "L3 TSS Sanction Investigator SE group"
    And I am on Main Menu
    And I change alert statuses with at_txn_identifier value like "%EBE000320-2996%"
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                    |
      | Created Between (From) | 01/01/2000               |
      | Data Source            | SWIFT_MX                 |
      | Message ID             | %EBE000320-2996%outcome% |
      | Active/Inactive        | Active                   |
      | Status                 | L3 Review Requested      |
      | Organization Unit      | Nordea Bank Sweden       |
    And I open first alert from search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "RTAlertDetails"
    When I set Outcome to "Sanctions: Permissible - Other" with comment "AT comment" and click Save button on Alert Details WLM SEPA screen
    And I perform the "Cancel" key action on the WLM SEPA RT Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM008 - Action cannot be performed because none of Matches have the 'Cancel' Outcome added. |
    When I perform the "Freeze" key action on the WLM SEPA RT Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM012 - Action cannot be performed because none of Matches have the 'Freeze' Outcome added. |
    When I perform the "Request Advice" key action on the WLM SEPA RT Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM018 - Action cannot be performed because none of Matches have the 'Request Advice' Outcome added. |
    When I perform the "Request Transaction Information" key action on the WLM SEPA RT Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM017 - Action cannot be performed because none of Matches have the 'Request Information' Outcome added. |
    When I confirm the review for the first match in the All Matches table on the WLM SEPA RT Alert Details screen
    And I perform the "Release" key action on the WLM SEPA RT Alert Details screen
    Then I assert that screen ID of the page contains: "NORDWLM_SelectReasonMandatoryAndCommentMandatory_GetNext"
    When I click button with label: "Cancel"
    Then I assert that screen ID of the page contains: "NORDWLM__RTAlertDetails"
    And I am on Main Menu
    And I log out

  @20-137
  @WLM
  @Sepa
  @Outcome
  @Positive
  @Workflows
  @TssLevel3
  Scenario: Verify that after setting L3 Advice Received alert matches outcomes to "Permissible - Other" only "Release" and "Request Review" key actions can be performed
    When I log into NetReveal as "L3 TSS Sanction Investigator SE group"
    And I am on Main Menu
    And I change alert statuses with at_txn_identifier value like "%EBE000320-2996%"
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                    |
      | Created Between (From) | 01/01/2000               |
      | Data Source            | SWIFT_MX                 |
      | Message ID             | %EBE000320-2996%outcome% |
      | Active/Inactive        | Active                   |
      | Status                 | L3 Advice Received       |
      | Organization Unit      | Nordea Bank Sweden       |
    And I open first alert from search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "RTAlertDetails"
    When I set Outcome to "Sanctions: Permissible - Other" with comment "AT comment" and click Save button on Alert Details WLM SEPA screen
    And I perform the "Cancel" key action on the WLM SEPA RT Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM008 - Action cannot be performed because none of Matches have the 'Cancel' Outcome added. |
    When I perform the "Freeze" key action on the WLM SEPA RT Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM012 - Action cannot be performed because none of Matches have the 'Freeze' Outcome added. |
    When I perform the "Request Advice" key action on the WLM SEPA RT Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM018 - Action cannot be performed because none of Matches have the 'Request Advice' Outcome added. |
    When I perform the "Request Transaction Information" key action on the WLM SEPA RT Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM017 - Action cannot be performed because none of Matches have the 'Request Information' Outcome added. |
    When I perform the "Release" key action on the WLM SEPA RT Alert Details screen
    Then I assert that screen ID of the page contains: "NORDWLM_SelectReasonMandatoryAndCommentMandatory_GetNext"
    When I click button with label: "Cancel"
    Then I assert that screen ID of the page contains: "NORDWLM__RTAlertDetails"
    When I perform the "Request Review" key action on the WLM SEPA RT Alert Details screen
    Then I assert that screen ID of the page contains: "WLM__SelectReasonAndComment_Edit"
    When I click button with label: "Cancel"
    Then I assert that screen ID of the page contains: "NORDWLM__RTAlertDetails"
    And I am on Main Menu
    And I log out

  @20-138
  @WLM
  @Sepa
  @Outcome
  @Positive
  @Workflows
  @TssLevel3
  Scenario: Verify that after setting L3 Awaiting Information alert matches outcomes to "Permissible - Other" only "Release" and "Request Review" key actions can be performed
    When I log into NetReveal as "L3 TSS Sanction Investigator SE group"
    And I am on Main Menu
    And I change alert statuses with at_txn_identifier value like "%EBE000320-2996%"
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                    |
      | Created Between (From) | 01/01/2000               |
      | Data Source            | SWIFT_MX                 |
      | Message ID             | %EBE000320-2996%outcome% |
      | Active/Inactive        | Active                   |
      | Status                 | L3 Awaiting Information  |
      | Organization Unit      | Nordea Bank Sweden       |
    And I open first alert from search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "RTAlertDetails"
    When I set Outcome to "Sanctions: Permissible - Other" with comment "AT comment" and click Save button on Alert Details WLM SEPA screen
    And I perform the "Cancel" key action on the WLM SEPA RT Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM008 - Action cannot be performed because none of Matches have the 'Cancel' Outcome added. |
    When I perform the "Freeze" key action on the WLM SEPA RT Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM012 - Action cannot be performed because none of Matches have the 'Freeze' Outcome added. |
    When I perform the "Request Advice" key action on the WLM SEPA RT Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM018 - Action cannot be performed because none of Matches have the 'Request Advice' Outcome added. |
    When I perform the "Info Received" key action on the WLM SEPA RT Alert Details screen
    Then I assert that screen ID of the page contains: "WLM__SelectReasonAndComment_Edit"
    When I click button with label: "Cancel"
    Then I assert that screen ID of the page contains: "NORDWLM__RTAlertDetails"
    When I perform the "Release" key action on the WLM SEPA RT Alert Details screen
    Then I assert that screen ID of the page contains: "NORDWLM_SelectReasonMandatoryAndCommentMandatory_GetNext"
    When I click button with label: "Cancel"
    Then I assert that screen ID of the page contains: "NORDWLM__RTAlertDetails"
    When I perform the "Request Review" key action on the WLM SEPA RT Alert Details screen
    Then I assert that screen ID of the page contains: "WLM__SelectReasonAndComment_Edit"
    When I click button with label: "Cancel"
    Then I assert that screen ID of the page contains: "NORDWLM__RTAlertDetails"
    And I am on Main Menu
    And I log out

  @20-139
  @WLM
  @Sepa
  @Outcome
  @Positive
  @Workflows
  @TssLevel3
  Scenario: Verify that after setting L3 Awaiting Advice alert matches outcomes to "Permissible - Other" only "Release" and "Request Review" key actions can be performed
    When I log into NetReveal as "L3 TSS Sanction Investigator SE group"
    And I am on Main Menu
    And I change alert statuses with at_txn_identifier value like "%EBE000320-2996%"
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                    |
      | Created Between (From) | 01/01/2000               |
      | Data Source            | SWIFT_MX                 |
      | Message ID             | %EBE000320-2996%outcome% |
      | Active/Inactive        | Active                   |
      | Status                 | L3 Awaiting Advice       |
      | Organization Unit      | Nordea Bank Sweden       |
    And I open first alert from search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "RTAlertDetails"
    When I set Outcome to "Sanctions: Permissible - Other" with comment "AT comment" and click Save button on Alert Details WLM SEPA screen
    And I perform the "Advice Received" key action on the WLM SEPA RT Alert Details screen
    Then I assert that screen ID of the page contains: "WLM__SelectReasonAndComment_Edit"
    When I click button with label: "Cancel"
    Then I assert that screen ID of the page contains: "NORDWLM__RTAlertDetails"
    And I am on Main Menu
    And I log out

  @20-140
  @WLM
  @Sepa
  @Outcome
  @Negative
  @Workflows
  Scenario Outline: Verify that "Permissible - Other" outcome cannot be set by L1 and L2 units "<User>" on L1, L2 alerts
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I change alert statuses with at_txn_identifier value like "%EBE000320-2996%"
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value              |
      | Created Between (From) | 01/01/2000         |
      | Data Source            | SWIFT_MX           |
      | Message ID             | <Message ID>       |
      | Active/Inactive        | Active             |
      | Status                 | <Statuses>         |
      | Organization Unit      | Nordea Bank Sweden |
    And I open first alert from search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "RTAlertDetails"
    And I assert that Outcome dropdown does not contain following options on WLM SEPA Alert Details screen:
      | Sanctions: Permissible - Other |
    And I am on Main Menu
    And I log out

    Examples:
      | User                         | Statuses                | Message ID                        |
      | L1 TSS Investigator SE group | L1 New                  | %EBE000320-2996%negative%         |
      | L1 TSS Investigator SE group | L1 Review Requested     | %EBE000320-2996%negative%         |
      | L2 TSS Investigator SE group | L2 Awaiting Information | %EBE000320-2996%negative%         |
      | L2 TSS Investigator SE group | L2 Information Received | %EBE000320-2996%negative%         |
      | L2 TSS Investigator SE group | L2 Pending              | %EBE000320-2996%negative%         |
      | L2 TSS Investigator SE group | L2 Review Requested     | %EBE000320-2996%negative%         |
      | L1 TSS Trainee SE group      | L1 New                  | %EBE000320-2996%negative#trainee% |
      | L1 TSS Trainee SE group      | L1 Review Requested     | %EBE000320-2996%negative#trainee% |
      | L2 TSS Trainee SE group      | L2 Awaiting Information | %EBE000320-2996%negative#trainee% |
      | L2 TSS Trainee SE group      | L2 Information Received | %EBE000320-2996%negative#trainee% |
      | L2 TSS Trainee SE group      | L2 Pending              | %EBE000320-2996%negative#trainee% |
      | L2 TSS Trainee SE group      | L2 Review Requested     | %EBE000320-2996%negative#trainee% |

  @20-141
  @WLM
  @Sepa
  @Outcome
  @Negative
  @Workflows
  Scenario Outline: Verify that "Permissible - Other" outcome cannot be set by L3 Fraud units "<User>" on L3 Fraud alerts
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I change alert statuses with at_txn_identifier value like "%EBE000320-2996%"
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value              |
      | Created Between (From) | 01/01/2000         |
      | Data Source            | SWIFT_MX           |
      | Message ID             | <Message ID>       |
      | Active/Inactive        | Active             |
      | Status                 | <Statuses>         |
      | Organization Unit      | Nordea Bank Sweden |
    And I open first alert from search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "RTAlertDetails"
    When I set Outcome to "Sanctions: Permissible - Other" with comment "AT comment" and click Save button on Alert Details WLM SEPA screen
    Then I assert that the "You are not a member of the group related to chosen outcome type (Sanctions/Fraud)" warning is displayed on the WLM SEPA RT Alert Details screen
    And I am on Main Menu
    And I log out

    Examples:
      | User                               | Statuses                | Message ID                             |
      | L3 TSS Fraud Investigator SE group | L3 Advice Received      | %EBE000320-2996%negative#fraud%        |
      | L3 TSS Fraud Investigator SE group | L3 Awaiting Advice      | %EBE000320-2996%negative#fraud%        |
      | L3 TSS Fraud Investigator SE group | L3 Awaiting Information | %EBE000320-2996%negative#fraud%        |
      | L3 TSS Fraud Investigator SE group | L3 Information Received | %EBE000320-2996%negative#fraud%        |
      | L3 TSS Fraud Investigator SE group | L3 Pending              | %EBE000320-2996%negative#fraud%        |
      | L3 TSS Fraud Investigator SE group | L3 Review Requested     | %EBE000320-2996%negative#fraud%        |
      | L3 TSS Fraud Trainee SE group      | L3 Advice Received      | %EBE000320-2996%negative#fraudtrainee% |
      | L3 TSS Fraud Trainee SE group      | L3 Awaiting Advice      | %EBE000320-2996%negative#fraudtrainee% |
      | L3 TSS Fraud Trainee SE group      | L3 Awaiting Information | %EBE000320-2996%negative#fraudtrainee% |
      | L3 TSS Fraud Trainee SE group      | L3 Information Received | %EBE000320-2996%negative#fraudtrainee% |
      | L3 TSS Fraud Trainee SE group      | L3 Pending              | %EBE000320-2996%negative#fraudtrainee% |
      | L3 TSS Fraud Trainee SE group      | L3 Review Requested     | %EBE000320-2996%negative#fraudtrainee% |