#mvn clean verify -Dtags="@144" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

# You can use AlertStatusUpdater.feature to generate alerts in required status
  
@144
@Batch

Feature: 20 Alert Details Screen

  Background:
    Given I open NetReveal Environment

  @144-15
    @WLM
    @Permissions
    @Workflows
    @Positive
    @ActionAddNote
  Scenario Outline: 20-15 Verify that logged user with <User Role> role can Add Note to an alert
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

    @CPL
    @EBE000320-4680
    Examples:
      | User Role          | Alert Source  | Status | Data Source |
      | Cpl Requestor Role | Batch         |        | SWIFT       |
      | Cpl Requestor Role | Batch         |        | SWIFT_MX    |

  @144-102
    @Functional
    @Positive
    @WLM
    @Sepa
    @Batch
    @Permissions
    @Workflows
    @ChangingStatus
  Scenario Outline: 20-102 Verify that the "<User>" user can perform the "Disprove" action on the WLM SEPA Batch Alert Details screen (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: Off)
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
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I perform the "Disprove" key action on the WLM SEPA Batch Alert Details screen
    And I add a comment and select the Stay on this alert option on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA Batch Alert Details screen
    And I am on Main Menu
    And I log out

    @EBE000320-4044
    Examples:
      | User                                  | Status Before           | Status After | Outcome                          | Message ID | Check Reason        | Match Type |
      | L1 TSS Investigator NO group          | L1 New                  | L1 Disproved | NSI - Vessel not Individual      | %L1-N%     | tss_g_sanc_ent_bic6 | Sanctions  |
      | L2 TSS Investigator NO group          | L2 Pending              | L2 Disproved | Pass - Permissible Sectoral      | %L2-P%     | tss_g_sanc_ent_bic6 | Sanctions  |
      | L2 TSS Investigator NO group          | L2 Awaiting Information | L2 Disproved | Pass - Permissible Sectoral      | %L2-AI%    | tss_g_sanc_ent_bic6 | Sanctions  |
      | L2 TSS Investigator NO group          | L2 Information Received | L2 Disproved | Pass - Permissible Sectoral      | %L2-IR%    | tss_g_sanc_ent_bic6 | Sanctions  |
      | L3 TSS Sanction Investigator NO group | L3 Pending              | L3 Disproved | Sanctions: Pass - False Positive | %L3-P%     | tss_g_sanc_ent_bic6 | Sanctions  |
      | L3 TSS Sanction Investigator NO group | L3 Awaiting Information | L3 Disproved | Sanctions: Pass - False Positive | %L3-AI%    | tss_g_sanc_ent_bic6 | Sanctions  |
      | L3 TSS Sanction Investigator NO group | L3 Information Received | L3 Disproved | Sanctions: Pass - False Positive | %L3-IR%    | tss_g_sanc_ent_bic6 | Sanctions  |
      | L3 TSS Sanction Investigator NO group | L3 Advice Received      | L3 Disproved | Sanctions: Pass - False Positive | %L3-AR%    | tss_g_sanc_ent_bic6 | Sanctions  |
      | L3 TSS Fraud Investigator NO group    | L3 Pending              | L3 Disproved | Fraud: Pass - False Positive     | %L3-P%     | tss_g_fraud_iban    | Fraud      |
      | L3 TSS Fraud Investigator NO group    | L3 Awaiting Information | L3 Disproved | Fraud: Pass - False Positive     | %L3-AI%    | tss_g_fraud_iban    | Fraud      |
      | L3 TSS Fraud Investigator NO group    | L3 Information Received | L3 Disproved | Fraud: Pass - False Positive     | %L3-IR%    | tss_g_fraud_iban    | Fraud      |
      | L3 TSS Fraud Investigator NO group    | L3 Advice Received      | L3 Disproved | Fraud: Pass - False Positive     | %L3-AR%    | tss_g_fraud_iban    | Fraud      |

  @144-103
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
      | L1 TSS Investigator NO group          | L1 Review Requested | L1 Disproved | NSI - Vessel not Individual      | %L1-RR%    | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | L2 TSS Investigator NO group          | L2 Review Requested | L2 Disproved | Pass - Permissible Sectoral      | %L2-RR%    | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | L3 TSS Sanction Investigator NO group | L3 Review Requested | L3 Disproved | Sanctions: Pass - False Positive | %L3-RR%    | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | L3 TSS Fraud Investigator NO group    | L3 Review Requested | L3 Disproved | Fraud: Pass - False Positive     | %L3-RR%    | tss_g_fraud_iban    | Fraud      | Off    |

  @144-104
    @Functional
    @Positive
    @WLM
    @Sepa
    @Batch
    @Permissions
    @Workflows
    @ChangingStatus
  Scenario Outline: 20-104 Verify that the "<User>" user can perform the "Concern" action on the WLM SEPA Batch Alert Details screen (<Status Before> -> <Status After>, match: <Match Type>, 4-eyes: Off)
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
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I perform the "Concern" key action on the WLM SEPA Batch Alert Details screen
    And I add a comment and save changes on the EIM Action Comment screen
    Then I assert that the alert workflow status is "<Status After>" on the WLM SEPA Batch Alert Details screen
    And I am on Main Menu
    And I log out

    @EBE000320-4044
    Examples:
      | User                                  | Status Before           | Status After | Outcome                             | Message ID | Check Reason        | Match Type |
      | L3 TSS Sanction Investigator NO group | L3 Pending              | L3 Concern   | Sanctions: Concern - Company Policy | %L3-P%     | tss_g_sanc_ent_bic6 | Sanctions  |
      | L3 TSS Sanction Investigator NO group | L3 Awaiting Information | L3 Concern   | Sanctions: Concern - Company Policy | %L3-AI%    | tss_g_sanc_ent_bic6 | Sanctions  |
      | L3 TSS Sanction Investigator NO group | L3 Information Received | L3 Concern   | Sanctions: Concern - Company Policy | %L3-IR%    | tss_g_sanc_ent_bic6 | Sanctions  |
      | L3 TSS Sanction Investigator NO group | L3 Advice Received      | L3 Concern   | Sanctions: Concern - Company Policy | %L3-AR%    | tss_g_sanc_ent_bic6 | Sanctions  |
      | L3 TSS Fraud Investigator NO group    | L3 Pending              | L3 Concern   | Fraud: Concern – Fraud              | %L3-P%     | tss_g_fraud_iban    | Fraud      |
      | L3 TSS Fraud Investigator NO group    | L3 Awaiting Information | L3 Concern   | Fraud: Concern – Fraud              | %L3-AI%    | tss_g_fraud_iban    | Fraud      |
      | L3 TSS Fraud Investigator NO group    | L3 Information Received | L3 Concern   | Fraud: Concern – Fraud              | %L3-IR%    | tss_g_fraud_iban    | Fraud      |
      | L3 TSS Fraud Investigator NO group    | L3 Advice Received      | L3 Concern   | Fraud: Concern – Fraud              | %L3-AR%    | tss_g_fraud_iban    | Fraud      |

  @144-105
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
      | L3 TSS Sanction Investigator NO group | L3 Review Requested | L3 Concern   | Sanctions: Concern - Company Policy | %L3-RR%    | tss_g_sanc_ent_bic6 | Sanctions  | Off    |
      | L3 TSS Fraud Investigator NO group    | L3 Review Requested | L3 Concern   | Fraud: Concern – Fraud              | %L3-RR%    | tss_g_fraud_iban    | Fraud      | Off    |

  @144-106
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
      | L1 TSS Investigator NO group          | Release | L1 New                  | tss_g_sanc_ent_bic6 | Off    |
      | L1 TSS Investigator NO group          | Release | L1 Review Requested     | tss_g_sanc_ent_bic6 | Off    |
      | L2 TSS Investigator NO group          | Release | L2 Pending              | tss_g_sanc_ent_bic6 | Off    |
      | L2 TSS Investigator NO group          | Release | L2 Awaiting Information | tss_g_sanc_ent_bic6 | Off    |
      | L2 TSS Investigator NO group          | Release | L2 Information Received | tss_g_sanc_ent_bic6 | Off    |
      | L2 TSS Investigator NO group          | Release | L2 Review Requested     | tss_g_sanc_ent_bic6 | Off    |
      | L3 TSS Sanction Investigator NO group | Release | L3 Pending              | tss_g_sanc_ent_bic6 | Off    |
      | L3 TSS Sanction Investigator NO group | Release | L3 Awaiting Information | tss_g_sanc_ent_bic6 | Off    |
      | L3 TSS Sanction Investigator NO group | Release | L3 Information Received | tss_g_sanc_ent_bic6 | Off    |
      | L3 TSS Sanction Investigator NO group | Release | L3 Advice Received      | tss_g_sanc_ent_bic6 | Off    |
      | L3 TSS Sanction Investigator NO group | Release | L3 Review Requested     | tss_g_sanc_ent_bic6 | Off    |
      | L3 TSS Sanction Investigator NO group | Cancel  | L3 Pending              | tss_g_sanc_ent_bic6 | Off    |
      | L3 TSS Sanction Investigator NO group | Cancel  | L3 Awaiting Information | tss_g_sanc_ent_bic6 | Off    |
      | L3 TSS Sanction Investigator NO group | Cancel  | L3 Information Received | tss_g_sanc_ent_bic6 | Off    |
      | L3 TSS Sanction Investigator NO group | Cancel  | L3 Advice Received      | tss_g_sanc_ent_bic6 | Off    |
      | L3 TSS Sanction Investigator NO group | Cancel  | L3 Review Requested     | tss_g_sanc_ent_bic6 | Off    |
      | L3 TSS Sanction Investigator NO group | Freeze  | L3 Pending              | tss_g_sanc_ent_bic6 | Off    |
      | L3 TSS Sanction Investigator NO group | Freeze  | L3 Awaiting Information | tss_g_sanc_ent_bic6 | Off    |
      | L3 TSS Sanction Investigator NO group | Freeze  | L3 Information Received | tss_g_sanc_ent_bic6 | Off    |
      | L3 TSS Sanction Investigator NO group | Freeze  | L3 Advice Received      | tss_g_sanc_ent_bic6 | Off    |
      | L3 TSS Sanction Investigator NO group | Freeze  | L3 Review Requested     | tss_g_sanc_ent_bic6 | Off    |
      | L3 TSS Fraud Investigator NO group    | Release | L3 Pending              | tss_g_fraud_iban    | Off    |
      | L3 TSS Fraud Investigator NO group    | Release | L3 Awaiting Information | tss_g_fraud_iban    | Off    |
      | L3 TSS Fraud Investigator NO group    | Release | L3 Information Received | tss_g_fraud_iban    | Off    |
      | L3 TSS Fraud Investigator NO group    | Release | L3 Advice Received      | tss_g_fraud_iban    | Off    |
      | L3 TSS Fraud Investigator NO group    | Release | L3 Review Requested     | tss_g_fraud_iban    | Off    |
      | L3 TSS Fraud Investigator NO group    | Cancel  | L3 Pending              | tss_g_fraud_iban    | Off    |
      | L3 TSS Fraud Investigator NO group    | Cancel  | L3 Awaiting Information | tss_g_fraud_iban    | Off    |
      | L3 TSS Fraud Investigator NO group    | Cancel  | L3 Information Received | tss_g_fraud_iban    | Off    |
      | L3 TSS Fraud Investigator NO group    | Cancel  | L3 Advice Received      | tss_g_fraud_iban    | Off    |
      | L3 TSS Fraud Investigator NO group    | Cancel  | L3 Review Requested     | tss_g_fraud_iban    | Off    |
      | L3 TSS Fraud Investigator NO group    | Seize   | L3 Pending              | tss_g_fraud_iban    | Off    |
      | L3 TSS Fraud Investigator NO group    | Seize   | L3 Awaiting Information | tss_g_fraud_iban    | Off    |
      | L3 TSS Fraud Investigator NO group    | Seize   | L3 Information Received | tss_g_fraud_iban    | Off    |
      | L3 TSS Fraud Investigator NO group    | Seize   | L3 Advice Received      | tss_g_fraud_iban    | Off    |
      | L3 TSS Fraud Investigator NO group    | Seize   | L3 Review Requested     | tss_g_fraud_iban    | Off    |

  @144-107
    @Functional
    @Positive
    @WLM
    @Sepa
    @Batch
    @Outcomes
    @EBE000320-4044
  Scenario Outline: 20-107 Verify that the Concern outcomes are present in the Outcome dropdown on the WLM SEPA Batch Alert Details screen (match: Sanctions, status: <Status>)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Batch                  |
      | Type/Sub-Type          | Filtering Transactions |
      | Check Reason           | tss_g_sanc_ent_bic6    |
      | Active/Inactive        | Active                 |
      | Status                 | <Status>               |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that Outcome dropdown contains following options on WLM SEPA Alert Details screen:
      | Sanctions: Concern - Company Policy      |
      | Sanctions: Concern - Sanctions           |
      | Sanctions: Concern - Lack of Information |
      | Sanctions: Concern - AML                 |
      | Sanctions: Concern - Other Reason        |
    And I am on Main Menu
    And I log out

    Examples:
      | User                                  | Status                  |
      | admin                                 | L3 Pending              |
      | admin                                 | L3 Awaiting Information |
      | admin                                 | L3 Information Received |
      | admin                                 | L3 Awaiting Advice      |
      | admin                                 | L3 Advice Received      |
      | L3 TSS Sanction Investigator NO group | L3 Review Requested     |

  @144-108
    @Functional
    @Positive
    @WLM
    @Sepa
    @Batch
    @Outcomes
    @EBE000320-4044
  Scenario Outline: 20-108 Verify that the Concern outcomes are present in the Outcome dropdown on the WLM SEPA Batch Alert Details screen (match: Fraud, status: <Status>)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Batch                  |
      | Type/Sub-Type          | Filtering Transactions |
      | Check Reason           | tss_g_fraud_iban       |
      | Active/Inactive        | Active                 |
      | Status                 | <Status>               |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that Outcome dropdown contains following options on WLM SEPA Alert Details screen:
      | Fraud: Concern – Fraud             |
      | Fraud: Concern – AML               |
      | Fraud: Concern – Misuse of Account |
    And I am on Main Menu
    And I log out

    Examples:
      | User                                  | Status                  |
      | admin                                 | L3 Pending              |
      | admin                                 | L3 Awaiting Information |
      | admin                                 | L3 Information Received |
      | admin                                 | L3 Awaiting Advice      |
      | admin                                 | L3 Advice Received      |
      | L3 TSS Sanction Investigator NO group | L3 Review Requested     |

  @144-109
    @Functional
    @Negative
    @WLM
    @Sepa
    @Batch
    @Outcomes
    @EBE000320-4044
  Scenario Outline: 20-109 Verify that the Cancel and Freeze outcomes are not present in the Outcome dropdown on the WLM SEPA Batch Alert Details screen (match: Sanctions, status: <Status>)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Batch                  |
      | Type/Sub-Type          | Filtering Transactions |
      | Check Reason           | tss_g_sanc_ent_bic6    |
      | Active/Inactive        | Active                 |
      | Status                 | <Status>               |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that Outcome dropdown does not contain following options on WLM SEPA Alert Details screen:
      | Sanctions: Cancel - Company Policy              |
      | Sanctions: Cancel - Sanctions Concern           |
      | Sanctions: Cancel - Lack of Information         |
      | Sanctions: Cancel - Payment Cancelation Request |
      | Sanctions: Cancel - AML Concern                 |
      | Sanctions: Cancel - Other Reason                |
      | Sanctions: Freeze                               |
    And I am on Main Menu
    And I log out

    Examples:
      | User                                  | Status                  |
      | admin                                 | L3 Pending              |
      | admin                                 | L3 Awaiting Information |
      | admin                                 | L3 Information Received |
      | admin                                 | L3 Awaiting Advice      |
      | admin                                 | L3 Advice Received      |
      | L3 TSS Sanction Investigator NO group | L3 Review Requested     |

  @144-110
    @Functional
    @Negative
    @WLM
    @Sepa
    @Batch
    @Outcomes
    @EBE000320-4044
  Scenario Outline: 20-110 Verify that the Cancel and Seize outcomes are not present in the Outcome dropdown on the WLM SEPA Batch Alert Details screen (match: Fraud, status: <Status>)
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Batch                  |
      | Type/Sub-Type          | Filtering Transactions |
      | Check Reason           | tss_g_fraud_iban       |
      | Active/Inactive        | Active                 |
      | Status                 | <Status>               |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that Outcome dropdown does not contain following options on WLM SEPA Alert Details screen:
      | Fraud: Cancel - Fraud Concern     |
      | Fraud: Cancel - AML Concern       |
      | Fraud: Cancel - Misuse of Account |
      | Fraud: Seize                      |
    And I am on Main Menu
    And I log out

    Examples:
      | User                                  | Status                  |
      | admin                                 | L3 Pending              |
      | admin                                 | L3 Awaiting Information |
      | admin                                 | L3 Information Received |
      | admin                                 | L3 Awaiting Advice      |
      | admin                                 | L3 Advice Received      |
      | L3 TSS Sanction Investigator NO group | L3 Review Requested     |

  @144-111
    @Functional
    @Positive
    @WLM
    @Sepa
    @Batch
    @AutomatedEscalation
    @EBE000320-4044
  Scenario Outline: 20-111 Verify that Automated Escalation works for WLM SEPA Batch alerts (match: <Match Type>)
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Batch                  |
      | Type/Sub-Type          | Filtering Transactions |
      | Organization Unit      | <Organization Unit>    |
      | Check Reason           | <Check Reason>         |
      | Active/Inactive        | Active                 |
      | Status                 | L3 Pending             |
      | Message ID no prefix   | <Message ID>           |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that match outcomes are empty on WLM SEPA Alert Details screen
    And I assert that audit log contains entry with following data on WLM SEPA Alert Details Screen
      | Comment                              | Performed By   | From Status | To Status  | Reason   |
      | 'Automatic escalation to L3 Pending' | admin lastname | L1 New      | L3 Pending | Escalate |
    And I am on Main Menu
    And I log out

    Examples:
      | Organization Unit    | Check Reason        | Match Type | Message ID |
      | Nordea Bank Shanghai | tss_g_sanc_ent_bic6 | Sanctions  | %L3-P%     |
      | Nordea Bank Shanghai | tss_g_fraud_iban    | Fraud      | %L3-P%     |

  @144-112
    @Functional
    @Positive
    @WLM
    @Sepa
    @Batch
    @Workflows
    @CPL
  Scenario Outline: 20-112 Verify that the "<User>" user can request adding a batch transaction to CPL through the "<Action>" workflow action on the WLM SEPA Batch Alert Details screen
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
      | Status                 | L3 Pending             |
      | Message ID no prefix   | <Message ID>           |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I perform the "<Action>" key action on the WLM SEPA Batch Alert Details screen
    And I select Request Adding to CPL action and Click Save on EIM Action Comment screen
    And I add "<Comment>" and click Save and submit on CPL Comment screen
    Then I assert that I do not see any error or warning message
    And I assert that the alert workflow status is "<Status After>" on the WLM SEPA Batch Alert Details screen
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

    @EBE000320-4044
    Examples:
      | User                                  | Action  | Status After | Outcome                             | Message ID | Check Reason        | Comment                                                                 |
      | L3 TSS Sanction Investigator NO group | Concern | L3 Concern   | Sanctions: Concern - Company Policy | %L3-P%     | tss_g_sanc_ent_bic6 | Request adding to CPL / Concern / L3 TSS Sanction Investigator NO group |

  @144-113
    @Functional
    @Negative
    @WLM
    @Sepa
    @Batch
    @Workflows
    @CPL
  Scenario Outline: 20-113 Verify that the "<User>" user cannot request adding a batch transaction to CPL through the "<Action>" workflow action on the WLM SEPA Batch Alert Details screen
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
      | Status                 | L3 Pending             |
      | Message ID no prefix   | <Message ID>           |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I provide outcome "<Outcome>" for all matches
    And I perform the "<Action>" key action on the WLM SEPA Batch Alert Details screen
    Then I assert that following options are not displayed on the EIM Action Comment screen
      | Request Adding to CPL |
    And I click "Cancel" button on CPL Comment screen
    And I am on Main Menu
    And I log out

    @EBE000320-4044
    Examples:
      | User                               | Action  | Outcome                | Message ID | Check Reason     |
      | L3 TSS Fraud Investigator NO group | Concern | Fraud: Concern – Fraud | %L3-P%     | tss_g_fraud_iban |

  @144-115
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
      | L1 TSS Investigator NO group          | Disprove       | L1 New                  | L1 Disproved        | Nordea Bank Norway | NSI - Vessel not Individual        | tss_g_sanc_ind_name | %L1-N%     | Batch     | Sanctions | Off    |

      | L2 TSS Investigator NO group          | Disprove       | L2 Pending              | L2 Disproved        | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-P%     | Batch     | Sanctions | Off    |
      | L2 TSS Investigator NO group          | Disprove       | L2 Awaiting Information | L2 Disproved        | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-AI%    | Batch     | Sanctions | Off    |
      | L2 TSS Investigator NO group          | Disprove       | L2 Information Received | L2 Disproved        | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-IR%    | Batch     | Sanctions | Off    |

      | L3 TSS Sanction Investigator NO group | Disprove       | L3 Pending              | L3 Disproved        | Nordea Bank Norway | Sanctions: Pass - False Positive   | tss_g_sanc_ind_name | %L3-P%     | Batch     | Sanctions | Off    |
      | L3 TSS Sanction Investigator NO group | Disprove       | L3 Awaiting Information | L3 Disproved        | Nordea Bank Norway | Sanctions: Pass - False Positive   | tss_g_sanc_ind_name | %L3-AI%    | Batch     | Sanctions | Off    |
      | L3 TSS Sanction Investigator NO group | Disprove       | L3 Information Received | L3 Disproved        | Nordea Bank Norway | Sanctions: Pass - False Positive   | tss_g_sanc_ind_name | %L3-IR%    | Batch     | Sanctions | Off    |
      | L3 TSS Sanction Investigator NO group | Disprove       | L3 Advice Received      | L3 Disproved        | Nordea Bank Norway | Sanctions: Pass - False Positive   | tss_g_sanc_ind_name | %L3-AR%    | Batch     | Sanctions | Off    |
      | L3 TSS Fraud Investigator NO group    | Disprove       | L3 Pending              | L3 Disproved        | Nordea Bank Norway | Fraud: Pass - False Positive       | tss_g_fraud_iban    | %L3-P%     | Batch     | Fraud     | Off    |
      | L3 TSS Fraud Investigator NO group    | Disprove       | L3 Awaiting Information | L3 Disproved        | Nordea Bank Norway | Fraud: Pass - False Positive       | tss_g_fraud_iban    | %L3-AI%    | Batch     | Fraud     | Off    |
      | L3 TSS Fraud Investigator NO group    | Disprove       | L3 Information Received | L3 Disproved        | Nordea Bank Norway | Fraud: Pass - False Positive       | tss_g_fraud_iban    | %L3-IR%    | Batch     | Fraud     | Off    |
      | L3 TSS Fraud Investigator NO group    | Disprove       | L3 Advice Received      | L3 Disproved        | Nordea Bank Norway | Fraud: Pass - False Positive       | tss_g_fraud_iban    | %L3-AR%    | Batch     | Fraud     | Off    |

  @144-116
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
      | L1 TSS Investigator NO group          | Disprove | L1 Review Requested | L1 Disproved | Nordea Bank Norway | NSI - Vessel not Individual        | tss_g_sanc_ind_name | %L1-RR%    | Batch     | Sanctions | Off    |

      | L2 TSS Investigator NO group          | Disprove | L2 Review Requested | L2 Disproved | Nordea Bank Norway | Pass - Permissible Sectoral        | tss_g_sanc_ind_name | %L2-RR%    | Batch     | Sanctions | Off    |

      | L3 TSS Sanction Investigator NO group | Disprove | L3 Review Requested | L3 Disproved | Nordea Bank Norway | Sanctions: Pass - False Positive   | tss_g_sanc_ind_name | %L3-RR%    | Batch     | Sanctions | Off    |
      | L3 TSS Fraud Investigator NO group    | Disprove | L3 Review Requested | L3 Disproved | Nordea Bank Norway | Fraud: Pass - False Positive       | tss_g_fraud_iban    | %L3-RR%    | Batch     | Fraud     | Off    |


  @144-117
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
      | L3 TSS Sanction Investigator NO group | Concern | L3 Pending              | L3 Concern   | Nordea Bank Norway | Sanctions: Concern - Company Policy | tss_g_sanc_ind_name | %L3-P%     | Batch     | Sanctions | Off    |
      | L3 TSS Sanction Investigator NO group | Concern | L3 Awaiting Information | L3 Concern   | Nordea Bank Norway | Sanctions: Concern - Company Policy | tss_g_sanc_ind_name | %L3-AI%    | Batch     | Sanctions | Off    |
      | L3 TSS Sanction Investigator NO group | Concern | L3 Information Received | L3 Concern   | Nordea Bank Norway | Sanctions: Concern - Company Policy | tss_g_sanc_ind_name | %L3-IR%    | Batch     | Sanctions | Off    |
      | L3 TSS Sanction Investigator NO group | Concern | L3 Advice Received      | L3 Concern   | Nordea Bank Norway | Sanctions: Concern - Company Policy | tss_g_sanc_ind_name | %L3-AR%    | Batch     | Sanctions | Off    |
      | L3 TSS Fraud Investigator NO group    | Concern | L3 Pending              | L3 Concern   | Nordea Bank Norway | Fraud: Concern – Fraud              | tss_g_fraud_iban    | %L3-P%     | Batch     | Fraud     | Off    |
      | L3 TSS Fraud Investigator NO group    | Concern | L3 Awaiting Information | L3 Concern   | Nordea Bank Norway | Fraud: Concern – Fraud              | tss_g_fraud_iban    | %L3-AI%    | Batch     | Fraud     | Off    |
      | L3 TSS Fraud Investigator NO group    | Concern | L3 Information Received | L3 Concern   | Nordea Bank Norway | Fraud: Concern – Fraud              | tss_g_fraud_iban    | %L3-IR%    | Batch     | Fraud     | Off    |
      | L3 TSS Fraud Investigator NO group    | Concern | L3 Advice Received      | L3 Concern   | Nordea Bank Norway | Fraud: Concern – Fraud              | tss_g_fraud_iban    | %L3-AR%    | Batch     | Fraud     | Off    |


  @144-118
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
      | L3 TSS Sanction Investigator NO group | Concern | L3 Review Requested | L3 Concern   | Nordea Bank Norway | Sanctions: Concern - Company Policy | tss_g_sanc_ind_name | %L3-RR%    | Batch     | Sanctions | Off    |
      | L3 TSS Fraud Investigator NO group    | Concern | L3 Review Requested | L3 Concern   | Nordea Bank Norway | Fraud: Concern – Fraud              | tss_g_fraud_iban    | %L3-RR%    | Batch     | Fraud     | Off    |

  @144-122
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

  @144-123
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
      | L3 TSS International Units Investigator CN group | Nordea Bank Shanghai | tss_g_sanc_ind_name |            | Batch     | Sanctions |
      | L3 TSS International Units Investigator CN group | Nordea Bank Shanghai | tss_g_fraud_iban    |            | Batch     | Fraud     |

  @144-124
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
      | L3 TSS Sanction Investigator NO group | Concern | L3 Concern   | Sanctions: Concern - Company Policy |            | tss_g_sanc_ind_name | Batch     | Request adding to CPL / Concern / L3 TSS Sanction Investigator NO group |

  @144-125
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
      | L3 TSS Fraud Investigator NO group | Concern | Fraud: Concern – Fraud        |            | tss_g_fraud_iban | Batch     |

  @144-126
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
      | L1 New              |            | Batch     |
      | L1 Review Requested |            | Batch     |

  @144-127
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
      | L2 Pending              |            | Batch     |
      | L2 Review Requested     |            | Batch     |
      | L2 Awaiting Information |            | Batch     |
      | L2 Information Received |            | Batch     |

  @144-129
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


  @144-131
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

