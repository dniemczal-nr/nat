#mvn clean verify -Dtags="@20" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

# You can use AlertStatusUpdater.feature to generate alerts in required status

@20
@NetReveal
@AlertDetailsScreen

Feature: 20 Alert Details Screen

  Background:
    Given I open NetReveal Environment

  @ignore
    @20-3
    @P2
    @AML
    @Workflows
    @BasePlat
    @Screens
    @Permissions
    @ActionLinkToExistingCase
    @ChangingStatus
    @Positive
    @Functional
    @ActionOnSave
  Scenario Outline: 20-3 Verify that logged user with <User Role> role can Link <Status Before> AML alert to Existing Case and that changes its status to <Status After>
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value           |
      | Created Between (From) | 01/01/2000      |
      | Type/Sub-Type          | AML             |
      | Active/Inactive        | Active          |
      | Status                 | <Status Before> |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I go to EIM: screen by clicking on "Link to Existing Case" button on Alert Details screen
    And I search for cases with following data on Eim Search Cases screen:
      | field           | value |
      | Case Identifier | c%    |
    And I select first case on Eim Search Cases screen
    And I add comment in Action Comment Section without changing Action on Save and click Save button
    Then I assert that I see alert in status "<Status After>" on Alert Details screen
    And I am on Main Menu
    And I log out

    @EBE000320-1036
    @EBE000320-1219
    Examples:
      | User Role             | Status Before | Status After |
      | AML Investigator Role | New           | Linked       |
      | AML Investigator Role | Triage        | Linked       |
      | AML Investigator Role | Escalated     | Linked       |

  @ignore
    @20-4
    @P2
    @AML
    @Workflows
    @BasePlat
    @Permissions
    @ActionLinkToANewCase
    @ChangingStatus
    @Positive
    @Functional
    @ActionOnSave
  Scenario Outline: 20-4 Verify that logged user with <User Role> role can Link <Status Before> AML alert to New Case and that changes its status to <Status After>
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value           |
      | Created Between (From) | 01/01/2000      |
      | Active/Inactive        | Active          |
      | Status                 | <Status Before> |
      | Type/Sub-Type          | AML             |
      | Alert Source           | SM              |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I go to EIM: screen by clicking on "Link to New Case" button on Alert Details screen
    And I add comment in Action Comment Section without changing Action on Save and click Save button
    And I create a new case with the following data:
      | field             | value                     |
      | Name              | <CaseName>                |
      | Description       | <CaseDescription>         |
      | Type/Sub-Type     | AML - Suspicious Activity |
      | Organization Unit | Nordea Bank Finland       |
    Then I assert that the title of the page contains: "<CaseName>"
    When I go to the previous screen by clicking Back button
    Then I assert that I see alert in status "<Status After>" on Alert Details screen
    And I am on Main Menu
    And I log out

    @EBE000320-1219
    @EBE000320-1036
    Examples:
      | User Role             | Status Before | Status After | CaseName            | CaseDescription     |
      | AML Investigator Role | New           | Linked       | [AUTOTEST] amlCase1 | [AUTOTEST] amlCase1 |
      | AML Investigator Role | Triage        | Linked       | [AUTOTEST] amlCase2 | [AUTOTEST] amlCase2 |
      | AML Investigator Role | Escalated     | Linked       | [AUTOTEST] amlCase3 | [AUTOTEST] amlCase3 |

  @ignore
    @20-5
    @P2
    @AML
    @Workflows
    @BasePlat
    @Permissions
    @ActionLinkToTheCurrentCase
    @ChangingStatus
    @Positive
    @Functional
    @ActionOnSave
  Scenario Outline: 20-5 Verify that logged user with <User Role> role can Link <Status Before> AML alert to Current Case and that changes its status to <Status After>
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create a new case with the following data:
      | field             | value               |
      | Name              | testCase            |
      | Description       | testCase            |
      | Type/Sub-Type     | AML                 |
      | Organization Unit | Nordea Bank Denmark |
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value           |
      | Created Between (From) | 01/01/2000      |
      | Active/Inactive        | Active          |
      | Status                 | <Status Before> |
      | Type/Sub-Type          | AML             |
      | Alert Source           | SM              |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I go to EIM: screen by clicking on "Link to Current Case" button on Alert Details screen
    And I add comment in Action Comment Section without changing Action on Save and click Save button
    Then I assert that I see alert in status "<Status After>" on Alert Details screen
    And I am on Main Menu
    And I log out

    @EBE000320-1219
    @EBE000320-1036
    Examples:
      | User Role             | Status Before | Status After |
      | AML Investigator Role | New           | Linked       |
      | AML Investigator Role | Triage        | Linked       |
      | AML Investigator Role | Escalated     | Linked       |

  @ignore
  @20-7
  @P2
  @AML
  @Workflows
  @BasePlat
  @Permissions
  @ActionClose
  @ActionReopen
  @ChangingStatus
  @Positive
  @Functional
  @EBE000320-1036
  Scenario: 20-7 Verify that logged user with AML Investigator role can close and reopen AML Alert linked to a case
    When I log into NetReveal as "AML Investigator Role"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2000 |
      | Active/Inactive        | Active     |
      | Status                 | Triage     |
      | Type/Sub-Type          | AML        |
      | Alert Source           | SM         |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I go to EIM: screen by clicking on "Link to New Case" button on Alert Details screen
    And I add comment: "@20-7" in Action Comment Section and click Save button
    And I create a new case with the following data:
      | field             | value                     |
      | Name              | testCase                  |
      | Description       | testCase                  |
      | Type/Sub-Type     | AML - Suspicious Activity |
      | Organization Unit | Nordea Bank Finland       |
    And In Key Actions section I click on "Close" button on Case Details screen
    And I add comment in Action Comment Section and click Save button
    And I go to the previous screen by clicking Back button
    Then I assert that I see alert in status "Linked Closed" on Alert Details screen
    When I open case related to the alert on Alert Details screen
    And In Key Actions section I click on "Re-Open" button on Case Details screen
    And I add comment in Action Comment Section and click Save button
    And I go to the previous screen by clicking Back button
    Then I assert that I see alert in status "Linked" on Alert Details screen
    And I am on Main Menu
    And I log out

  @ignore
    @20-8
    @P2
    @AML
    @EditAlert
    @Screens
    @BasePlat
    @Workflows
    @Permissions
    @NotChangingStatus
    @Positive
    @Functional
  Scenario Outline: 20-8 Verify that logged user with <User Role> role can edit <Status> AML Alert and it does not change alert's status
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2000 |
      | Type/Sub-Type          | AML        |
      | Alert Source           | MANUAL     |
      | Active/Inactive        | Active     |
      | Status                 | <Status>   |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I edit alert by replacing "<Field>" field value with "<NewValue>" on Manual AML Alert Details screen
    Then I assert that I see alert in status "<Status>" on Alert Details screen
    And I assert that I see alert's "<Field>" field value equals "<NewValue>" on Manual AML Alert Details Screen
    And I am on Main Menu
    And I log out

    @EBE000320-1036
    Examples:
      | User Role             | Status    | Field       | NewValue |
      | AML Investigator Role | Triage    | Description | Test01   |
      | AML Investigator Role | Escalated | Description | Test01   |
      | AML Investigator Role | Linked    | Description | Test01   |
    @EBE000320-1036
    @EBE000320-1923
    Examples:
      | User Role           | Status    | Field       | NewValue |
      | AML Supervisor Role | Triage    | Description | Test01   |
      | AML Supervisor Role | Escalated | Description | Test01   |
      | AML Supervisor Role | Linked    | Description | Test01   |

  @ignore
    @20-12
    @P2
    @WLM
    @AML
    @BasePlat
    @Permissions
    @TssLevel1
    @Workflows
    @WorkflowLevel1
    @Positive
    @ActionAssign
    @NonChangingStatus
    @ChangingStatus
  Scenario Outline: 20-12 Verify that logged user with <User 1 Role> role can assign an alert to another user (<Status Before> -> <Status After>, Assigned)
    When I log into NetReveal as "<User 1 Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value           |
      | Type/Sub-Type          | <Type>          |
      | Alert Source           | <Alert Source>  |
      | Created Between (From) | 01/01/2018      |
      | Active/Inactive        | Active          |
      | Status                 | <Status Before> |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that I see "Assign" button in Key Actions section on Alert Details screen
    When I go to EIM: screen by clicking on "Assign" button on Alert Details screen
    And I add comment in Action Comment Section and click Save button
    And I search for "<User 2 Name>" Name in Find User section on EIM Search User screen
    And I select "<User 2 Name>" from search results list in Matching Users section on EIM Search User screen
    Then I assert that I see that "<User 2 Name>" is displayed in Assigned To field on Alert Details screen
    And I assert that I see alert in status "<Status After>" on Alert Details screen
    And I am on Main Menu
    And I log out

    @EBE000320-1217
    @EBE000320-1036
    Examples:
      | User 1 Role           | User 2 Name    | Status Before | Type | Alert Source | Status After |
      | AML Investigator Role | admin lastname | New           | AML  | SM           | Triage       |
      | AML Investigator Role | admin lastname | Triage        | AML  | SM           | Triage       |
      | AML Investigator Role | admin lastname | Escalated     | AML  | SM           | Escalated    |

      | AML Supervisor Role   | admin lastname | New           | AML  | SM           | Triage       |
      | AML Supervisor Role   | admin lastname | Triage        | AML  | SM           | Triage       |
      | AML Supervisor Role   | admin lastname | Escalated     | AML  | SM           | Escalated    |

  @ignore
    @20-20
    @AML
    @Permissions
    @P3
    @Visibility
    @Negative
    @Functional
  Scenario Outline: 20-20 Verify that logged user with <User> role cannot edit details of <Active/Inactive> Manual AML alert in <Status> status
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value             |
      | Type/Sub-Type          | AML               |
      | Alert Source           | MANUAL            |
      | Created Between (From) | 01/01/2018        |
      | Active/Inactive        | <Active/Inactive> |
      | Status                 | <Status>          |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that I cannot edit the alert's details on the Manual Alert Details screen
    And I am on Main Menu
    And I log out

    @EBE000320-1036
    Examples:
      | User                  | Active/Inactive | Status                      |
      | AML Investigator Role | Inactive        | Linked Closed               |
      | AML Investigator Role | Inactive        | Closed Suspicious           |
      | AML Investigator Role | Inactive        | Closed Non Suspicious       |
      | AML Investigator Role | Inactive        | Closed by Risk Event Triage |

      | AML Supervisor Role   | Inactive        | Linked Closed               |
      | AML Supervisor Role   | Inactive        | Closed Suspicious           |
      | AML Supervisor Role   | Inactive        | Closed Non Suspicious       |
      | AML Supervisor Role   | Inactive        | Closed by Risk Event Triage |

      | AML Read-Only Role    | Active          | Triage                      |
      | AML Read-Only Role    | Active          | Escalated                   |
      | AML Read-Only Role    | Active          | Linked                      |
      | AML Read-Only Role    | Inactive        | Linked Closed               |
      | AML Read-Only Role    | Inactive        | Closed Suspicious           |
      | AML Read-Only Role    | Inactive        | Closed Non Suspicious       |
      | AML Read-Only Role    | Inactive        | Closed by Risk Event Triage |

    @EBE000320-3737
    Examples:
      | User                            | Active/Inactive | Status |
      | AML Read-Only Nordea Bank group | Active          | Triage |

  @ignore
    @20-22
    @AML
    @Positive
    @Functional
    @NetReveal
    @P2
    @EBE000320-1549
  Scenario Outline: 20-22 Verify that for an <Type/Sub-Type> alert, all required alert sub-categories are available on the Manual Alert Details screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value           |
      | Created Between (From) | 01/01/2018      |
      | Type/Sub-Type          | <Type/Sub-Type> |
      | Active/Inactive        | Active          |
      | Alert Source           | MANUAL          |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I select the "BA UAI" alert category on the Manual Alert Details screen
    Then I assert that the following values are present in the Sub-Category dropdown on the Manual Alert Details screen:
      | Branch                |
      | Fraud Operations      |
      | KYC Operations        |
      | Nordea Markets        |
      | Nordea Finance / NFE  |
      | Nordea Life & Pension |
      | Nordea Mortgage Banks |
      | Nordea Trade Finance  |
      | Other                 |
    And I select the "CASH" alert category on the Manual Alert Details screen
    Then I assert that the following values are present in the Sub-Category dropdown on the Manual Alert Details screen:
      | Amount of cash that is deposited does not correspond to the income and lifestyle of the account holder |
      | Amount of cash that is deposited does not correspond with the nature of the business/industry          |
      | Amounts deposited in cash are quickly transferred to a third party                                     |
      | Cash deposits being done in multiple branches and/or ADMs during the same day                          |
      | Cash withdrawals in or near conflict zones                                                             |
      | Customer account receives large transfer of funds which is instantly being withdrawn as cash           |
      | Multiple large ADM deposits                                                                            |
      | Multiple large ATM withdrawals                                                                         |
      | Multiple large cash deposits in branch/cash collection                                                 |
      | Multiple large cash withdrawals in branch                                                              |
    When I select the "CROSS-BORDER" alert category on the Manual Alert Details screen
    Then I assert that the following values are present in the Sub-Category dropdown on the Manual Alert Details screen:
      | Account receives unexpected transfers from abroad, followed by regular, smaller cash withdrawals |
      | Area or state with significant corruption                                                        |
      | Cross-border transactions to/from high-risk jurisdictions                                        |
      | Customer receives money from abroad to immediately transfer this to third countries              |
      | High-level official (PEP/RCA) receives cross-border transactions from private/corporate accounts |
      | Large cash deposits linked to cross-border transactions                                          |
      | Large transfers immediately followed by cash withdrawals or cross-border transfers               |
      | Only account transactions are transfers to or from abroad                                        |
      | Several transactions with offshore/tax haven                                                     |
    When I select the "FRAUD" alert category on the Manual Alert Details screen
    Then I assert that the following values are present in the Sub-Category dropdown on the Manual Alert Details screen:
      | Charity / Medical scam                  |
      | Credit / Debit card fraud               |
      | Fake invoice / CEO fraud                |
      | Identity theft                          |
      | Investment fraud                        |
      | Love scam                               |
      | Phishing scam                           |
      | Prize and lottery fraud / Nigerian scam |
      | Technical support scam                  |
      | Other                                   |
    When I select the "KYC" alert category on the Manual Alert Details screen
    Then I assert that the following values are present in the Sub-Category dropdown on the Manual Alert Details screen:
      | Account activity deviates from customer information/customer profile   |
      | Customer with payment disturbance / payment default                    |
      | Customer is a PEP / Transaction party is a PEP                         |
      | Customer's occupation or salary is not in line with one's transactions |
      | Personal account is used for business-related transactions             |
      | Product and services usage deviates from what customer has stated      |
      | Unusual turnover on the account                                        |
    When I select the "LOANS" alert category on the Manual Alert Details screen
    Then I assert that the following values are present in the Sub-Category dropdown on the Manual Alert Details screen:
      | Customer takes out several consumer loans in a short time                                    |
      | Customer repays several consumer loans in a short time                                       |
      | Installments on loans are paid from a country to which the customer has no stated connection |
      | Loan has been withdrawn as cash                                                              |
      | People that are not related to the customer relationship are repaying the loan               |
      | Relatively large extra installments compared to the customer's income/wealth                 |
      | Repayment of a loan shortly after the establishment of the loan relationship                 |
      | Taking out a loan or extending the loan limit and quickly transferring the money abroad      |
    When I select the "OTHER" alert category on the Manual Alert Details screen
    Then I assert that the following values are present in the Sub-Category dropdown on the Manual Alert Details screen:
      | Excessive use of Mobile Payments                                                              |
      | Excessive use of MSB/PSP                                                                      |
      | Funds are transferred to/from companies in domestic or abroad that provide virtual currencies |
      | Larger exchanges between foreign currencies                                                   |
      | Market Abuse                                                                                  |
      | Other (if no any suitable sub-category)                                                       |
    When I select the "TERRORISM & SANCTIONS" alert category on the Manual Alert Details screen
    Then I assert that the following values are present in the Sub-Category dropdown on the Manual Alert Details screen:
      | Hit on a terrorist or sanction list                                                                                     |
      | Non-transparent transfers to risk areas, especially areas exposed to terrorism                                          |
      | Several payments to travelling agencies/flying companies for purchase of tickets often to companies in conflicted areas |
    When I select the "TRANSACTIONAL ANOMALIES" alert category on the Manual Alert Details screen
    Then I assert that the following values are present in the Sub-Category dropdown on the Manual Alert Details screen:
      | Abnormally many or large payments that are stated to be gambling winnings                               |
      | Dormant account becomes active                                                                          |
      | Receive money from many remitters                                                                       |
      | Returning transaction that matches the sum of recently done transaction ("U-turn" fund transfer)        |
      | Significant change in income and assets in a short time without a logical explanation                   |
      | Third party payment                                                                                     |
      | Transaction does not have clear financial or business rationale                                         |
      | Transaction pattern indicates that the account is only used as a transit account / flow-through account |
      | Transfer of funds is conducted by multiple smaller transactions                                         |
      | Transfer of money to many receivers                                                                     |
    And I am on Main Menu
    And I log out

    Examples:
      | Type/Sub-Type             |
      | AML                       |
      | AML - Suspicious Activity |

  @ignore
  @20-23
  @BasePlat
  @Screens
  @OrganizationUnit
  @Positive
  @Functional
  @P3
  @EBE000320-1520
  @EBE000320-3899
  Scenario: 20-23 Verify that all required Organization Units are available in the Organization Unit dropdown on the Manual Alert Details screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Type/Sub-Type          | AML        |
      | Active/Inactive        | Active     |
      | Alert Source           | MANUAL     |
    And I open first alert from search results list on All Alerts screen
    Then I assert that the following values are present in the Organization Unit dropdown on the Manual Alert Details screen:
      | Nordea Bank Denmark                |
      | Nordea Bank Denmark - Employee     |
      | Nordea Bank FCIIA                  |
      | Nordea Bank FCIIA - Employee       |
      | Nordea Bank Finland                |
      | Nordea Bank Finland - Employee     |
      | Nordea Bank Frankfurt              |
      | Nordea Bank Frankfurt - Employee   |
      | Nordea Bank Frankfurt - Wholesale  |
      | Nordea Bank London                 |
      | Nordea Bank London - Employee      |
      | Nordea Bank London - Wholesale     |
      | Nordea Bank Luxembourg             |
      | Nordea Bank Luxembourg - Employee  |
      | Nordea Bank Luxembourg - Wholesale |
      | Nordea Bank Norway                 |
      | Nordea Bank Norway - Employee      |
      | Nordea Bank Poland                 |
      | Nordea Bank Poland - Employee      |
      | Nordea Bank Shanghai               |
      | Nordea Bank Shanghai - Employee    |
      | Nordea Bank Shanghai - Wholesale   |
      | Nordea Bank Singapore              |
      | Nordea Bank Singapore - Employee   |
      | Nordea Bank Singapore - Wholesale  |
      | Nordea Bank Sweden                 |
      | Nordea Bank Sweden - Employee      |
      | Nordea Group                       |
      | Shared                             |
      | XXDEDUP                            |
    And I am on Main Menu
    And I log out

  @ignore
    @20-25
    @P2
    @AML
    @Permissions
    @Functional
    @Positive
  Scenario Outline: 20-25 Verify that user logged with <User Role> role can access Alert Details screen from My Active Alerts screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                     |
      | Type/Sub-Type          | AML - Suspicious Activity |
      | Created Between (From) | 01/01/2018                |
      | Active/Inactive        | Active                    |
      | Status                 | Triage                    |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I go to EIM: screen by clicking on "Assign" button on Alert Details screen
    And I populate mandatory fields on Action Comment Section and click Save button
    And I search for "<User Name>*" Name in Find User section on EIM Search User screen
    And I click on link with text: "<User Name>"
    Then I assert that I do not see any error or warning message
    When I am on Main Menu
    And I log out
    And I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    And I provide and submit a search criteria on My Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
    And I open the first not locked alert from the search results list on My Alerts screen
    Then I assert that the title of the page contains: "Alert:"
    And I am on Main Menu
    And I log out

    @EBE000320-1036
    Examples:
      | User Role             | User Name                |
      | AML Investigator Role | QA AML Investigator Role |
      | AML Supervisor Role   | QA AML Supervisor Role   |

  @ignore
    @20-26
    @P3
    @AML
    @WLM
    @BasePlat
    @Permissions
    @Functional
    @Positive
  Scenario Outline: 20-26 Verify that the "<User>" user can access the <Type/Sub-Type> <Alert Source> Alert Details screen from the All Alerts screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value           |
      | Created Between (From) | 01/01/2018      |
      | Type/Sub-Type          | <Type/Sub-Type> |
      | Alert Source           | <Alert Source>  |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "<Screen ID>"
    And I am on Main Menu
    And I log out

    @EBE000320-1036
    Examples:
      | User                  | Type/Sub-Type             | Alert Source | Screen ID                     |
      | AML Investigator Role | AML - Suspicious Activity | SM           | AMLNORD__iAlertDetails_SM_v45 |
      | AML Supervisor Role   | AML - Suspicious Activity | SM           | AMLNORD__iAlertDetails_SM_v45 |

    @EBE000320-1036
    @EBE000320-1933
    Examples:
      | User               | Type/Sub-Type             | Alert Source | Screen ID                     |
      | AML Read-Only Role | AML - Suspicious Activity | SM           | AMLNORD__iAlertDetails_SM_v45 |

    @EBE000320-3430
    Examples:
      | User                         | Type/Sub-Type          | Alert Source | Screen ID               |
      | FACP Admin and Support group | Filtering Transactions | Real Time    | NORDWLM__RTAlertDetails |

    @EBE000320-3737
    Examples:
      | User                            | Type/Sub-Type | Alert Source | Screen ID                     |
      | AML Read-Only Nordea Bank group | AML           | SM           | AMLNORD__iAlertDetails_SM_v45 |
      | AML Read-Only Nordea Bank group | AML           | MANUAL       | AML__iAlertDetails_Manual_v32 |

  @ignore
    @P2
    @WLM
    @Sepa
    @Positive
    @MatchHighlight
    @20-47
  Scenario Outline: Verify that match is highlighted in parsed fields section on Alert Details SEPA RT screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Data Source            | <Data Source>          |
      | Message ID             | %<Message ID>          |
    And I sort results by "Age in Days" "ascending" on All Alerts screen
    And I open the first alert from the search results list on All Alerts screen
    Then I assert that I see following highlighted matches in parsed fields section on Alert Details SEPA screen:
      | <Highlighted Matches> |
    And I am on Main Menu
    And I log out

    @EBE000320-4032
    @EBE000320-4032_RT
    Examples:
      | Data Source | Message ID          | Highlighted Matches                                                                                                                                                                                                                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2548#01#1 | charges_information_party_bic_iso2=KP,remittance_invoicee_bicorbei_iso2=KP,header_instructing_agent_bic_iso2=KP,ultimate_debtor_bicorbei_iso2=KP,header_instructed_agent_bic_iso2=KP,debtor_bicorbei_iso2=KP,creditor_bicorbei_iso2=KP,ultimate_creditor_bicorbei_iso2=KP,remittance_invoicer_bicorbei_iso2=KP,instructing_agent_bic_iso2=KP,instructed_agent_bic_iso2=KP |

    @EBE000320-2246
    @EBE000320-2577
    @EBE000320-3530Regression
    @EBE000320-3061Regression
    @EBE000320-3009Regression
    @EBE000320-2995Regression
    Examples:
      | Data Source | Message ID                                        | Highlighted Matches                                                                                                                                                                                |
      | SWIFT_MX    | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4           | creditor_name=Lombard Odier (Europe) SA UK Branch,creditor_address_line=Lombard Odier (Europe) SA UK Branch,debtor_name=Lombard Odier (Europe) SA UK Branch                                        |
      | SWIFT_MX    | SEPA_Highlight_Addres_Line_2#p4                   | creditor_name=Lombard Odier (Europe) SA UK Branch,creditor_address_line=Lombard Odier (Europe) SA UK Branch,debtor_address_line=ROBERT MUGABE,debtor_name=ROBERT MUGABE                            |
      | SWIFT_MX    | SEPA_Highlight_Addres_Line_1_2#p4                 | creditor_name=Lombard Odier (Europe) SA UK Branch,creditor_address_line=Bn Muhadjir Lombard Odier (Europe) SA UK Branch,debtor_name=ROBERT MUGABE,debtor_address_line=ROBERT MUGABE Del Toro Abbas |
      | SWIFT_MX    | 166-CrdtrAcc-tss_l_sanc_ind_iban#p4               | creditor_account=AE991111000307846,debtor_account=AE991111000307846                                                                                                                                |
      | SWIFT_MX    | 112-DbtrAddrssLn-tss_l_sanc_ind_alias_fil#p4      | debtor_name=S Muhadjir,debtor_address_line=S Muhadjir                                                                                                                                              |
      | SWIFT_MX    | 563-RemitInfUnstrctrd-tss_g_sanc_ind_ship_name#p8 | remittance_information_unstructured=Shiba                                                                                                                                                          |
      | SWIFT_MX    | 132-UltmtDbtrNm-tss_l_sanc_ind_alias_mwl#p8       | ultimate_debtor_name=Bn Muhadjir                                                                                                                                                                   |
      | SWIFT_MX    | 124-UltmtCrdtrNm-tss_l_sanc_ind_alias_fwl#p8      | ultimate_creditor_name=Son Muhadjir                                                                                                                                                                |
      | SWIFT_MX    | SEPA_Highlight_009#p4                             | creditor_name=Republic of Iraq Al Iraq,debtor_name=Republic of Iraq Al Iraq,ultimate_debtor_name=Republic of Iraq Al Iraq,ultimate_creditor_name=Republic of Iraq Al Iraq                          |
      | SWIFT_MX    | SEPA_Highlight_010#p4                             | creditor_name=Al Watan Al Masraf Al Zirae,debtor_name=Al Watan Al Masraf Al Zirae,ultimate_debtor_name=Al Watan Al Masraf Al Zirae,ultimate_creditor_name=Al Watan Al Masraf Al Zirae              |
      | SWIFT_MX    | SEPA_Highlight_011#p4                             | remittance_information_unstructured=620005000                                                                                                                                                      |

    @EBE000320-3061
    @EBE000320-2246
    @EBE000320-2577
    Examples:
      | Data Source | Message ID            | Highlighted Matches                                                                                                                                                                                                                                                                                                   |
      | SWIFT_MX    | SEPA_Highlight_007#p4 | creditor_name=Bank Insinger de Beaufort NV (UK Branch),debtor_name=Bank Insinger de Beaufort NV (UK Branch),ultimate_debtor_name=Bank Insinger de Beaufort NV (UK Branch),ultimate_creditor_name=Bank Insinger de Beaufort NV (UK Branch)                                                                             |
      | SWIFT_MX    | SEPA_Highlight_008#p4 | creditor_name=International Union of Public Associations 'Great Don Army',debtor_name=International Union of Public Associations 'Great Don Army',ultimate_debtor_name=International Union of Public Associations 'Great Don Army',ultimate_creditor_name=International Union of Public Associations 'Great Don Army' |


    @EBE000320-3061
    @EBE000320-2246
    @EBE000320-2577
    @EBE000320-4032
    @EBE000320-4032_RT
    Examples:
      | Data Source | Message ID                               | Highlighted Matches                                         |
      | SWIFT_MX    | EBE000320-2625#p3#Concatenated_local#005 | remittance_information_unstructured=91917739900001          |
      | SWIFT_MX    | EBE000320-2625#p3#Concatenated_local#023 | remittance_information_unstructured=919177300000009900001   |
      | SWIFT_MX    | EBE000320-2625#p3#blank_space_global#012 | remittance_information_unstructured=7406784 9010723 9165786 |

    @EBE000320-3009
    @EBE000320-2995Regression
    @EBE000320-3061Regression
    @EBE000320-3530Regression
    @EBE000320-4032
    @EBE000320-4032_RT
    Examples:
      | Data Source | Message ID         | Highlighted Matches                                                                                                                                                                                                                                                      |
      | SWIFT_MX    | EBE000320-2981#001 | creditor_account=1111000624184,creditor_name=ABC Investment & Services Company,debtor_address_line=ABC Investment & Services Company,debtor_name=Robert ' Gabriel < Mugabe,ultimate_creditor_name=Robert & Gabriel < Mugabe,ultimate_debtor_name=Robert 'Gabriel' Mugabe |
      | SWIFT_MX    | EBE000320-2981#002 | creditor_account=1111000624184,creditor_name=ABC Investment < Services Company,debtor_address_line=ABC Investment < Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#003 | creditor_account=1111000624184,creditor_name=ABC Investment > Services Company,debtor_address_line=ABC Investment > Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#004 | creditor_account=1111000624184,creditor_name=ABC Investment ' Services Company,debtor_address_line=ABC Investment ' Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#005 | creditor_account=1111000624184,creditor_name=ABC Investment " Services Company,debtor_address_line=ABC Investment " Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#007 | debtor_account=1111000624184,creditor_name=ABC Investment & Services Company,debtor_address_line=ABC Investment & Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#008 | debtor_account=1111000624184,creditor_name=ABC Investment < Services Company,debtor_address_line=ABC Investment < Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#009 | debtor_account=1111000624184,creditor_name=ABC Investment > Services Company,debtor_address_line=ABC Investment > Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#010 | debtor_account=1111000624184,creditor_name=ABC Investment ' Services Company,debtor_address_line=ABC Investment ' Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#011 | debtor_account=1111000624184,creditor_name=ABC Investment " Services Company,debtor_address_line=ABC Investment " Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#013 | creditor_account=1111000624184,creditor_name=ABC Investment & Services Company,debtor_address_line=ABC Investment & Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#014 | creditor_account=1111000624184,creditor_name=ABC Investment < Services Company,debtor_address_line=ABC Investment < Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#015 | creditor_account=1111000624184,creditor_name=ABC Investment > Services Company,debtor_address_line=ABC Investment > Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#016 | creditor_account=1111000624184,creditor_name=ABC Investment ' Services Company,debtor_address_line=ABC Investment ' Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#017 | creditor_account=1111000624184,creditor_name=ABC Investment " Services Company,debtor_address_line=ABC Investment " Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#019 | debtor_account=1111000624184,creditor_name=ABC Investment & Services Company,debtor_address_line=ABC Investment & Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#020 | debtor_account=1111000624184,creditor_name=ABC Investment < Services Company,debtor_address_line=ABC Investment < Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#021 | debtor_account=1111000624184,creditor_name=ABC Investment > Services Company,debtor_address_line=ABC Investment > Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#022 | debtor_account=1111000624184,creditor_name=ABC Investment ' Services Company,debtor_address_line=ABC Investment ' Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#023 | debtor_account=1111000624184,creditor_name=ABC Investment " Services Company,debtor_address_line=ABC Investment " Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#025 | debtor_account=1111000624184,creditor_name=ABC Investment & Services Company,debtor_address_line=ABC Investment & Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#026 | debtor_account=1111000624184,creditor_name=ABC Investment < Services Company,debtor_address_line=ABC Investment < Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#027 | debtor_account=1111000624184,creditor_name=ABC Investment > Services Company,debtor_address_line=ABC Investment > Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#028 | debtor_account=1111000624184,creditor_name=ABC Investment ' Services Company,debtor_address_line=ABC Investment ' Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#029 | debtor_account=1111000624184,creditor_name=ABC Investment " Services Company,debtor_address_line=ABC Investment " Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#031 | creditor_account=1111000624184,creditor_name=ABC Investment & Services Company,debtor_address_line=ABC Investment & Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#032 | creditor_account=1111000624184,creditor_name=ABC Investment < Services Company,debtor_address_line=ABC Investment < Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#033 | creditor_account=1111000624184,creditor_name=ABC Investment > Services Company,debtor_address_line=ABC Investment > Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#034 | creditor_account=1111000624184,creditor_name=ABC Investment ' Services Company,debtor_address_line=ABC Investment ' Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#035 | creditor_account=1111000624184,creditor_name=ABC Investment " Services Company,debtor_address_line=ABC Investment " Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-3009#001 | creditor_account=1111000624184,creditor_name=ABC Investment " Services Company,debtor_address_line=ABC Investment & Services Company,ultimate_debtor_name=Robert 'Gabriel' Mugabe,ultimate_creditor_name=Robert & Gabriel < Mugabe                                       |
      | SWIFT_MX    | EBE000320-3009#002 | creditor_account=1111000624184,creditor_name=ABC Investment & Services Company,debtor_address_line=ABC Investment & Services Company,ultimate_debtor_name=Robert 'Gabriel' Mugabe,ultimate_creditor_name=Robert & Gabriel < Mugabe                                       |

    @EBE000320-2995
    @EBE000320-3530Regression
    @EBE000320-3061Regression
    @EBE000320-4032
    @EBE000320-4032_RT
    Examples:
      | Data Source | Message ID         | Highlighted Matches                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    |
      | SWIFT_MX    | EBE000320-2995#002 | header_instructing_agent_bic_bic6=CFACUY,header_instructed_agent_bic_bic6=CFACUY,header_settlement_account=1111000846627,remittance_invoicee_name=Robert & Gabriel & Mugabe,remittance_invoicee_address_line=Grupo Falcon S.A,remittance_invoicee_town_name=Isfahan,remittance_invoicee_country=CU,remittance_invoicee_country_of_residence=CU,remittance_invoicee_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicee_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicee_bicorbei_bic6=CFACUY,ultimate_debtor_name=SA UK,ultimate_debtor_address_line=teststs Bandar-Lengeh 2teststs,ultimate_debtor_town_name=Isfahan,ultimate_debtor_country=CU,ultimate_debtor_country_of_residence=CU,ultimate_debtor_organization_issuer=CU Cuba,ultimate_debtor_private_issuer=CU Cuba,ultimate_debtor_contact_details_name=SA UK,ultimate_debtor_bicorbei_bic6=CFACUY,debtor_account=1111000846627,debtor_name=ROBERT XX MUGABE,debtor_address_line=Robert & Gabriel & Mugabe,debtor_town_name=Isfahan,debtor_country=CU,debtor_country_of_residence=CU,debtor_organization_issuer=CU Cuba,debtor_private_issuer=CU Cuba,debtor_contact_details_name=ROBERT XX MUGABE,debtor_bicorbei_bic6=CFACUY,debtor_agent_bic_bic6=CFACUY,creditor_agent_bic_bic6=CFACUY,creditor_bicorbei_bic6=CFACUY,creditor_account=1111000846627,creditor_name=ROBERT XX MUGABE,creditor_address_line=teststs Bandar-Lengeh teststs2,creditor_town_name=Isfahan,creditor_country=CU,creditor_country_of_residence=CU,creditor_organization_issuer=CU Cuba,creditor_private_issuer=CU Cuba,creditor_contact_details_name=ROBERT XX MUGABE,ultimate_creditor_bicorbei_bic6=CFACUY,ultimate_creditor_name=ROBERT XX MUGABE,ultimate_creditor_address_line=teststs Bandar-Lengeh teststs2,ultimate_creditor_town_name=Isfahan,ultimate_creditor_country=CU,ultimate_creditor_country_of_residence=CU,ultimate_creditor_organization_issuer=CU Cuba,ultimate_creditor_private_issuer=CU Cuba,ultimate_creditor_contact_details_name=ROBERT XX MUGABE,remittance_invoicer_bicorbei_bic6=CFACUY,remittance_invoicer_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicer_address_line=Grupo Falcon S.A,remittance_invoicer_town_name=Isfahan,remittance_invoicer_country=CU,remittance_invoicer_country_of_residence=CU,remittance_invoicer_organization_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_information_unstructured=Agricultural, Medical, and Industrial Research Center 7406784,remittance_additional_information=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference_issuer=Agricultural, Medical, and Industrial Research Center,remittance_referred_issuer=Agricultural, Medical, and Industrial Research Center,original_debtor_account=1111000846627,original_debtor_agent_bic_bic6=CFACUY,instructing_agent_bic_bic6=CFACUY,instructed_agent_bic_bic6=CFACUY,creditor_scheme_name=La Frontera Union Galvez Y Cia S En C,creditor_scheme_town_name=Isfahan,creditor_scheme_address_line=Grupo Falcon S.A,creditor_scheme_bicorbei_bic6=CFACUY,creditor_scheme_country=CU,creditor_scheme_country_of_residence=CU,original_creditor_scheme_name=La Frontera Union Galvez Y Cia S En C,original_creditor_scheme_address_line=Grupo Falcon S.A,original_creditor_scheme_bicorbei_bic6=CFACUY,original_creditor_scheme_country_of_residence=CU,original_creditor_scheme_town_name=Isfahan,original_creditor_scheme_country=CU,charges_information_party_bic_bic6=CFACUY                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2995#001 | header_instructing_agent_bic_bic6=CFACUY,header_instructed_agent_bic_bic6=CFACUY,header_settlement_account=1111000846627,remittance_invoicee_name=Robert & Gabriel & Mugabe,remittance_invoicee_address_line=Grupo Falcon S.A,remittance_invoicee_town_name=Isfahan,remittance_invoicee_country=CU,remittance_invoicee_country_of_residence=CU,remittance_invoicee_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicee_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicee_bicorbei_bic6=CFACUY,ultimate_debtor_name=SA UK,ultimate_debtor_address_line=teststs Bandar-Lengeh teststs2,ultimate_debtor_town_name=Isfahan,ultimate_debtor_country=CU,ultimate_debtor_country_of_residence=CU,ultimate_debtor_organization_issuer=CU Cuba,ultimate_debtor_private_issuer=CU Cuba,ultimate_debtor_contact_details_name=SA UK,ultimate_debtor_bicorbei_bic6=CFACUY,debtor_account=1111000846627,debtor_name=ROBERT XX MUGABE,debtor_address_line=Robert & Gabriel & Mugabe,debtor_town_name=Isfahan,debtor_country=CU,debtor_country_of_residence=CU,debtor_organization_issuer=CU Cuba,debtor_private_issuer=CU Cuba,debtor_contact_details_name=ROBERT XX MUGABE,debtor_bicorbei_bic6=CFACUY,debtor_agent_bic_bic6=CFACUY,creditor_agent_bic_bic6=CFACUY,creditor_bicorbei_bic6=CFACUY,creditor_account=1111000846627,creditor_name=ROBERT XX MUGABE,creditor_address_line=teststs Bandar-Lengeh teststs2,creditor_town_name=Isfahan,creditor_country=CU,creditor_country_of_residence=CU,creditor_organization_issuer=CU Cuba,creditor_private_issuer=CU Cuba,creditor_contact_details_name=ROBERT XX MUGABE,ultimate_creditor_bicorbei_bic6=CFACUY,ultimate_creditor_name=ROBERT XX MUGABE,ultimate_creditor_address_line=teststs Bandar-Lengeh teststs2,ultimate_creditor_town_name=Isfahan,ultimate_creditor_country=CU,ultimate_creditor_country_of_residence=CU,ultimate_creditor_organization_issuer=CU Cuba,ultimate_creditor_private_issuer=CU Cuba,ultimate_creditor_contact_details_name=ROBERT XX MUGABE,remittance_invoicer_bicorbei_bic6=CFACUY,remittance_invoicer_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicer_address_line=Grupo Falcon S.A,remittance_invoicer_town_name=Isfahan,remittance_invoicer_country=CU,remittance_invoicer_country_of_residence=CU,remittance_invoicer_organization_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_information_unstructured=Agricultural, Medical, and Industrial Research Center 7406784,remittance_additional_information=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference_issuer=Agricultural, Medical, and Industrial Research Center,remittance_referred_issuer=Agricultural, Medical, and Industrial Research Center,original_debtor_account=1111000846627,original_debtor_agent_bic_bic6=CFACUY,instructing_agent_bic_bic6=CFACUY,instructed_agent_bic_bic6=CFACUY,creditor_scheme_name=La Frontera Union Galvez Y Cia S En C,creditor_scheme_town_name=Isfahan,creditor_scheme_address_line=Grupo Falcon S.A,creditor_scheme_bicorbei_bic6=CFACUY,creditor_scheme_country=CU,creditor_scheme_country_of_residence=CU,original_creditor_scheme_name=La Frontera Union Galvez Y Cia S En C,original_creditor_scheme_address_line=Grupo Falcon S.A,original_creditor_scheme_bicorbei_bic6=CFACUY,original_creditor_scheme_country_of_residence=CU,original_creditor_scheme_town_name=Isfahan,original_creditor_scheme_country=CU,charges_information_party_bic_bic6=CFACUY,remittance_invoicee_organization_issuer=CU Cuba                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2995#003 | header_instructing_agent_bic_bic6=CFACUY,header_instructed_agent_bic_bic6=CFACUY,header_settlement_account=1111000846627,remittance_invoicee_name=Robert & Gabriel & Mugabe,remittance_invoicee_address_line=Grupo Falcon S.A,remittance_invoicee_town_name=Isfahan,remittance_invoicee_country=CU,remittance_invoicee_country_of_residence=CU,remittance_invoicee_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicee_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicee_bicorbei_bic6=CFACUY,ultimate_debtor_name=SA UK,ultimate_debtor_address_line=teststs Bandar-Lengeh teststs,ultimate_debtor_town_name=Isfahan,ultimate_debtor_country=CU,ultimate_debtor_country_of_residence=CU,ultimate_debtor_organization_issuer=CU CUBA,ultimate_debtor_private_issuer=CU CUBA,ultimate_debtor_contact_details_name=SA UK,ultimate_debtor_bicorbei_bic6=CFACUY,debtor_account=1111000846627,debtor_name=ROBERT XX MUGABE,debtor_address_line=Robert & Gabriel & Mugabe,debtor_town_name=Isfahan,debtor_country=CU,debtor_country_of_residence=CU,debtor_organization_issuer=CU CUBA,debtor_private_issuer=CU CUBA,debtor_contact_details_name=ROBERT XX MUGABE,debtor_bicorbei_bic6=CFACUY,debtor_agent_bic_bic6=CFACUY,creditor_agent_bic_bic6=CFACUY,creditor_bicorbei_bic6=CFACUY,creditor_account=1111000846627,creditor_name=ROBERT XX MUGABE,creditor_address_line=teststs Bandar-Lengeh 2teststs,creditor_town_name=Isfahan,creditor_country=CU,creditor_country_of_residence=CU,creditor_organization_issuer=CU CUBA,creditor_private_issuer=CU CUBA,creditor_contact_details_name=ROBERT XX MUGABE,ultimate_creditor_bicorbei_bic6=CFACUY,ultimate_creditor_name=ROBERT XX MUGABE,ultimate_creditor_address_line=teststs Bandar-Lengeh 2teststs,ultimate_creditor_town_name=Isfahan,ultimate_creditor_country=CU,ultimate_creditor_country_of_residence=CU,ultimate_creditor_organization_issuer=CU CUBA,ultimate_creditor_private_issuer=CU CUBA,ultimate_creditor_contact_details_name=ROBERT XX MUGABE,remittance_invoicer_bicorbei_bic6=CFACUY,remittance_invoicer_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicer_address_line=Grupo Falcon S.A,remittance_invoicer_town_name=Isfahan,remittance_invoicer_country=CU,remittance_invoicer_country_of_residence=CU,remittance_invoicer_organization_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_information_unstructured=Agricultural, Medical, and Industrial Research Center 7406784,remittance_additional_information=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference_issuer=Agricultural, Medical, and Industrial Research Center,remittance_referred_issuer=Agricultural, Medical, and Industrial Research Center,original_debtor_account=1111000846627,original_debtor_agent_bic_bic6=CFACUY,instructing_agent_bic_bic6=CFACUY,instructed_agent_bic_bic6=CFACUY,creditor_scheme_name=La Frontera Union Galvez Y Cia S En C,creditor_scheme_town_name=Isfahan,creditor_scheme_address_line=Grupo Falcon S.A,creditor_scheme_bicorbei_bic6=CFACUY,creditor_scheme_country=CU,creditor_scheme_country_of_residence=CU,original_settlement_account=1111000846627,original_creditor_scheme_name=La Frontera Union Galvez Y Cia S En C,original_creditor_scheme_bicorbei_bic6=CFACUY,original_creditor_scheme_country_of_residence=CU,original_creditor_scheme_town_name=Isfahan,original_creditor_scheme_country=CU,charges_information_party_bic_bic6=CFACUY,return_reason_originator_address_line=Grupo Falcon S.A,return_reason_originator_bicorbei_bic6=CFACUY,return_reason_originator_name=La Frontera Union Galvez Y Cia S En C,return_reason_originator_town_name=Isfahan,return_reason_originator_country=CU,return_reason_originator_country_of_residence=CU,return_reason_originator_private_issuer=Agricultural, Medical, and Industrial Research Center,return_reason_additional_information=Agricultural, Medical, and Industrial Research Center 7406784                                                         |
      | SWIFT_MX    | EBE000320-2995#004 | header_instructing_agent_bic_bic6=CFACUY,header_instructed_agent_bic_bic6=CFACUY,header_settlement_account=1111000846627,remittance_invoicee_name=Robert & Gabriel & Mugabe,remittance_invoicee_address_line=Grupo Falcon S.A,remittance_invoicee_town_name=Isfahan,remittance_invoicee_country=CU,remittance_invoicee_country_of_residence=CU,remittance_invoicee_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicee_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicee_bicorbei_bic6=CFACUY,ultimate_debtor_name=SA UK,ultimate_debtor_address_line=teststs Bandar-Lengeh 2teststs,ultimate_debtor_town_name=Isfahan,ultimate_debtor_country=CU,ultimate_debtor_country_of_residence=CU,ultimate_debtor_organization_issuer=CU Cuba,ultimate_debtor_private_issuer=CU Cuba,ultimate_debtor_contact_details_name=SA UK,ultimate_debtor_bicorbei_bic6=CFACUY,debtor_account=1111000846627,debtor_name=ROBERT XX MUGABE,debtor_address_line=Robert & Gabriel & Mugabe,debtor_town_name=Isfahan,debtor_country=CU,debtor_country_of_residence=CU,debtor_organization_issuer=CU Cuba,debtor_private_issuer=CU Cuba,debtor_contact_details_name=ROBERT XX MUGABE,debtor_bicorbei_bic6=CFACUY,debtor_agent_bic_bic6=CFACUY,creditor_agent_bic_bic6=CFACUY,creditor_bicorbei_bic6=CFACUY,creditor_account=1111000846627,creditor_name=ROBERT XX MUGABE,creditor_address_line=teststs Bandar-Lengeh 2teststs,creditor_town_name=Isfahan,creditor_country=CU,creditor_country_of_residence=CU,creditor_organization_issuer=CU Cuba,creditor_private_issuer=CU Cuba,creditor_contact_details_name=ROBERT XX MUGABE,ultimate_creditor_bicorbei_bic6=CFACUY,ultimate_creditor_name=ROBERT XX MUGABE,ultimate_creditor_address_line=teststs Bandar-Lengeh 2teststs,ultimate_creditor_town_name=Isfahan,ultimate_creditor_country=CU,ultimate_creditor_country_of_residence=CU,ultimate_creditor_organization_issuer=CU Cuba,ultimate_creditor_private_issuer=CU Cuba,ultimate_creditor_contact_details_name=ROBERT XX MUGABE,remittance_invoicer_bicorbei_bic6=CFACUY,remittance_invoicer_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicer_address_line=Grupo Falcon S.A,remittance_invoicer_town_name=Isfahan,remittance_invoicer_country=CU,remittance_invoicer_country_of_residence=CU,remittance_invoicer_organization_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_information_unstructured=Agricultural, Medical, and Industrial Research Center 7406784,remittance_additional_information=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference_issuer=Agricultural, Medical, and Industrial Research Center,remittance_referred_issuer=Agricultural, Medical, and Industrial Research Center,original_debtor_account=1111000846627,original_debtor_agent_bic_bic6=CFACUY,instructing_agent_bic_bic6=CFACUY,instructed_agent_bic_bic6=CFACUY,creditor_scheme_name=La Frontera Union Galvez Y Cia S En C,creditor_scheme_town_name=Isfahan,creditor_scheme_address_line=Grupo Falcon S.A,creditor_scheme_bicorbei_bic6=CFACUY,creditor_scheme_country=CU,creditor_scheme_country_of_residence=CU,original_settlement_account=1111000846627,original_creditor_scheme_name=La Frontera Union Galvez Y Cia S En C,original_creditor_scheme_address_line=Grupo Falcon S.A,original_creditor_scheme_bicorbei_bic6=CFACUY,original_creditor_scheme_country_of_residence=CU,original_creditor_scheme_town_name=Isfahan,original_creditor_scheme_country=CU,charges_information_party_bic_bic6=CFACUY,return_reason_originator_address_line=Grupo Falcon S.A,return_reason_originator_bicorbei_bic6=CFACUY,return_reason_originator_name=La Frontera Union Galvez Y Cia S En C,return_reason_originator_town_name=Isfahan,return_reason_originator_country=CU,return_reason_originator_country_of_residence=CU,return_reason_originator_private_issuer=Agricultural, Medical, and Industrial Research Center,return_reason_additional_information=Agricultural, Medical, and Industrial Research Center 7406784 |
      | SWIFT_MX    | EBE000320-2995#005 | header_instructing_agent_bic_bic6=CFACUY,header_instructed_agent_bic_bic6=CFACUY,header_settlement_account=1111000846627,remittance_invoicee_name=Robert & Gabriel & Mugabe,remittance_invoicee_address_line=Grupo Falcon S.A,remittance_invoicee_town_name=Isfahan,remittance_invoicee_country=CU,remittance_invoicee_country_of_residence=CU,remittance_invoicee_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicee_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicee_bicorbei_bic6=CFACUY,ultimate_debtor_name=SA UK,ultimate_debtor_address_line=teststs Bandar-Lengeh 2teststs,ultimate_debtor_town_name=Isfahan,ultimate_debtor_country=CU,ultimate_debtor_country_of_residence=CU,ultimate_debtor_organization_issuer=CU Cuba,ultimate_debtor_private_issuer=CU Cuba,ultimate_debtor_contact_details_name=SA UK,ultimate_debtor_bicorbei_bic6=CFACUY,debtor_account=1111000846627,debtor_name=ROBERT XX MUGABE,debtor_address_line=Robert & Gabriel & Mugabe,debtor_town_name=Isfahan,debtor_country=CU,debtor_country_of_residence=CU,debtor_organization_issuer=CU Cuba,debtor_private_issuer=CU Cuba,debtor_contact_details_name=ROBERT XX MUGABE,debtor_bicorbei_bic6=CFACUY,debtor_agent_bic_bic6=CFACUY,creditor_agent_bic_bic6=CFACUY,creditor_bicorbei_bic6=CFACUY,creditor_account=1111000846627,creditor_name=ROBERT XX MUGABE,creditor_address_line=teststs Bandar-Lengeh 2teststs,creditor_town_name=Isfahan,creditor_country=CU,creditor_country_of_residence=CU,creditor_organization_issuer=CU Cuba,creditor_private_issuer=CU Cuba,creditor_contact_details_name=ROBERT XX MUGABE,ultimate_creditor_bicorbei_bic6=CFACUY,ultimate_creditor_name=ROBERT XX MUGABE,ultimate_creditor_town_name=Isfahan,ultimate_creditor_country=CU,ultimate_creditor_country_of_residence=CU,ultimate_creditor_organization_issuer=CU Cuba,ultimate_creditor_private_issuer=CU Cuba,ultimate_creditor_contact_details_name=ROBERT XX MUGABE,remittance_invoicer_bicorbei_bic6=CFACUY,remittance_invoicer_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicer_address_line=Grupo Falcon S.A,remittance_invoicer_town_name=Isfahan,remittance_invoicer_country=CU,remittance_invoicer_country_of_residence=CU,remittance_invoicer_organization_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_information_unstructured=Agricultural, Medical, and Industrial Research Center 7406784,remittance_additional_information=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference_issuer=Agricultural, Medical, and Industrial Research Center,remittance_referred_issuer=Agricultural, Medical, and Industrial Research Center,instructing_agent_bic_bic6=CFACUY,instructed_agent_bic_bic6=CFACUY,charges_information_party_bic_bic6=CFACUY                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | SWIFT_MX    | EBE000320-2995#006 | header_instructing_agent_bic_bic6=CFACUY,header_instructed_agent_bic_bic6=CFACUY,header_settlement_account=1111000846627,remittance_invoicee_name=Robert & Gabriel & Mugabe,remittance_invoicee_address_line=Grupo Falcon S.A,remittance_invoicee_town_name=Isfahan,remittance_invoicee_country=CU,remittance_invoicee_country_of_residence=CU,remittance_invoicee_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicee_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicee_bicorbei_bic6=CFACUY,ultimate_debtor_name=SA UK,ultimate_debtor_address_line=teststs Bandar-Lengeh 2teststs,ultimate_debtor_town_name=Isfahan,ultimate_debtor_country=CU,ultimate_debtor_country_of_residence=CU,ultimate_debtor_organization_issuer=CU Cuba,ultimate_debtor_private_issuer=CU Cuba,ultimate_debtor_contact_details_name=SA UK,ultimate_debtor_bicorbei_bic6=CFACUY,debtor_account=1111000846627,debtor_name=ROBERT XX MUGABE,debtor_address_line=Robert & Gabriel & Mugabe,debtor_town_name=Isfahan,debtor_country=CU,debtor_country_of_residence=CU,debtor_organization_issuer=CU Cuba,debtor_private_issuer=CU Cuba,debtor_contact_details_name=ROBERT XX MUGABE,debtor_bicorbei_bic6=CFACUY,debtor_agent_bic_bic6=CFACUY,creditor_agent_bic_bic6=CFACUY,creditor_bicorbei_bic6=CFACUY,creditor_account=1111000846627,creditor_name=ROBERT XX MUGABE,creditor_address_line=teststs Bandar-Lengeh 2teststs,creditor_town_name=Isfahan,creditor_country=CU,creditor_country_of_residence=CU,creditor_organization_issuer=CU Cuba,creditor_private_issuer=CU Cuba,creditor_contact_details_name=ROBERT XX MUGABE,ultimate_creditor_bicorbei_bic6=CFACUY,ultimate_creditor_name=ROBERT XX MUGABE,ultimate_creditor_address_line=teststs Bandar-Lengeh 2teststs,ultimate_creditor_town_name=Isfahan,ultimate_creditor_country=CU,ultimate_creditor_country_of_residence=CU,ultimate_creditor_organization_issuer=CU Cuba,ultimate_creditor_private_issuer=CU Cuba,ultimate_creditor_contact_details_name=ROBERT XX MUGABE,remittance_invoicer_bicorbei_bic6=CFACUY,remittance_invoicer_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicer_address_line=Grupo Falcon S.A,remittance_invoicer_town_name=Isfahan,remittance_invoicer_country=CU,remittance_invoicer_country_of_residence=CU,remittance_invoicer_organization_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_information_unstructured=Agricultural, Medical, and Industrial Research Center 7406784,remittance_additional_information=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference_issuer=Agricultural, Medical, and Industrial Research Center,remittance_referred_issuer=Agricultural, Medical, and Industrial Research Center,instructing_agent_bic_bic6=CFACUY,instructed_agent_bic_bic6=CFACUY,charges_information_party_bic_bic6=CFACUY                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |

    @EBE000320-3530
    @EBE000320-3061Regression
    @EBE000320-4032
    @EBE000320-4032_RT
    Examples:
      | Data Source | Message ID         | Highlighted Matches                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |
      | SWIFT_MX    | EBE000320-3530#001 | creditor_name=Movement 'Novorossiya' of Igor Strelkov,ultimate_creditor_name=Bank Insinger de Beaufort NV (UK Branch,debtor_name=Consorcio Venezolano de Industrias Aeronauticas y Servicios Aereos, S.A. "Conviasa,ultimate_debtor_name=Bank Insinger de Beaufort NV (UK Branch,creditor_address_line=Al-Suqaylabiyah,debtor_address_line=Ar-Raqqah,creditor_account=CO991111000625878,debtor_account=CU991111000658178,remittance_information_unstructured=7312816 Muhamet Xhemajli |
      | SWIFT_MX    | EBE000320-3530#002 | creditor_name=People's Union,ultimate_creditor_name=Lombard Odier (Europe) SA UK Branch,debtor_name=Inmobiliaria Estado 29 S.A. de C.V,ultimate_debtor_name=Lombard Odier (Europe) SA UK Branch,creditor_address_line=Hama,debtor_address_line=Al-Thawrah,creditor_account=CO991111000625879,debtor_account=CU991111000624197,remittance_information_unstructured=7406784 Milan Milutinovic                                                                                           |
      | SWIFT_MX    | EBE000320-3530#003 | creditor_name=Sobol,ultimate_creditor_name=Al-Inma Holding Co. for Services Investments,debtor_name=Kutry Management Inc,ultimate_debtor_name=Al-Inma Holding Co. for Services Investments,creditor_address_line=Masyaf,debtor_address_line=Tal Abyad,creditor_account=CO991111000625884,debtor_account=JO991111000624271,remittance_information_unstructured=7206512 Radovac Markovic                                                                                                |
      | SWIFT_MX    | EBE000320-3530#004 | creditor_name=Shams Ur-Rahman Abdul Zahir,ultimate_creditor_name=Patraca, S.A. de C.V,debtor_name=Kutry Management Inc,ultimate_debtor_name=Patraca, S.A. de C.V,creditor_address_line=Muhardeh,debtor_address_line=As-Suwayda,creditor_account=CO991111000625885,debtor_account=JO991111000624272,remittance_information_unstructured=9138056 Nikola Sainovic                                                                                                                        |
      | SWIFT_MX    | EBE000320-3530#005 | creditor_name=Milovan Cicak Bjelica,ultimate_creditor_name=China National Precision Machinery Import/Export Corporation,debtor_name=Sistema de Radio de Sinaloa, S.A. de C.V,ultimate_debtor_name=China National Precision Machinery Import/Export Corporation,creditor_address_line=Salamiyah,debtor_address_line=Salkhad,creditor_account=IR991111000646565,debtor_account=CU991111000624328,remittance_information_unstructured=9051648 Nikola Sainovic                            |
      | SWIFT_MX    | EBE000320-3530#006 | creditor_name=Jorge Luis Garcia Carneiro,ultimate_creditor_name=2904977 Canada, Inc,debtor_name=Comercializadora Colombian Money Exchange Ltda,ultimate_debtor_name=2904977 Canada, Inc,creditor_address_line=Al-Mukharram,debtor_address_line=Shahba,creditor_account=DE991111000649606,debtor_account=ES991111000624365,remittance_information_unstructured=9051636 Nikola Sainovic                                                                                                 |
      | SWIFT_MX    | EBE000320-3530#007 | creditor_name=Se-Bong Paek,ultimate_creditor_name=Al-Haramain : Pakistan Branch,debtor_name=Zidco Holdings,ultimate_debtor_name=Al-Haramain : Pakistan Branch,creditor_address_line=Al-Qusayr,debtor_address_line=Al-Sanamayn,creditor_account=LU991111000649791,debtor_account=MX991111000624386,remittance_information_unstructured=9349667 Nikola Sainovic                                                                                                                         |
      | SWIFT_MX    | EBE000320-3530#008 | creditor_name=Abd-Al-Majid Al-Zindani,ultimate_creditor_name=Metal & Mineral Trade S.A.R.L,debtor_name=Tejar la Mojosa S.A,ultimate_debtor_name=Metal & Mineral Trade S.A.R.L,creditor_address_line=Al-Rastan,debtor_address_line=Daraa,creditor_account=CA991111000658174,debtor_account=CU991111000624387,remittance_information_unstructured=9368003 Nikola Sainovic                                                                                                               |
      | SWIFT_MX    | EBE000320-3530#009 | creditor_name=Abd-Al-Majid Al-Zindani,ultimate_creditor_name=Gazprombank (Joint - Stock Company) (Nizhniy Novgorod Branch,debtor_name=Tejar la Mojosa S.A,ultimate_debtor_name=Gazprombank (Joint - Stock Company) (Nizhniy Novgorod Branch,creditor_address_line=Al-Rastan,debtor_address_line=Daraa,creditor_account=CA991111000658174,debtor_account=CU991111000624387,remittance_information_unstructured=9368003 Nikola Sainovic                                                 |
      | SWIFT_MX    | EBE000320-3530#010 | creditor_name=Abd-Al-Majid Al-Zindani,ultimate_creditor_name=Novikombank (Rostov-Na-Donu Branch,debtor_name=Tejar la Mojosa S.A,ultimate_debtor_name=Novikombank (Rostov-Na-Donu Branch,creditor_address_line=Al-Rastan,debtor_address_line=Daraa,creditor_account=CA991111000658174,debtor_account=CU991111000624387,remittance_information_unstructured=9368003 Nikola Sainovic                                                                                                     |
      | SWIFT_MX    | EBE000320-3530#011 | creditor_name=Se-Bong Paek,ultimate_creditor_name=Sberbank (Main Settlement Centre - Ruble Settlements Only,debtor_name=Zidco Holdings,ultimate_debtor_name=Sberbank (Main Settlement Centre - Ruble Settlements Only,creditor_address_line=Al-Qusayr,debtor_address_line=Al-Sanamayn,creditor_account=LU991111000649791,debtor_account=MX991111000624386,remittance_information_unstructured=9349667 Nikola Sainovic                                                                 |

  @ignore
    @P2
    @WLM
    @Sepa
    @Positive
    @MatchHighlight
    @EBE000320-2246
    @20-48
  Scenario Outline: Verify that match is highlighted in all matches section on Alert Details SEPA RT screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I sort by column: "Alert Identifier" in "DESC" order
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Data Source            | <Data Source>          |
      | Message ID             | %<Message ID>          |
    And I open the first alert from the search results list on All Alerts screen
    Then I assert that I see following highlighted matches in all matches section on Alert Details SEPA RT screen:
      | <Highlighted Matches> |
    And I am on Main Menu
    And I log out

    @EBE000320-2577Regression
    @EBE000320-3009Regression
    Examples:
      | Data Source | Message ID                                        | Highlighted Matches                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    |
      | SWIFT_MX    | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4           | GB,GB,GB,GB,GB,GB,GB,GB,GB,GB,GB,GB,GB,GB,GB,GB,GB,GB,GB,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,SA UK,SA UK,SA UK,SA UK,SA UK,SA UK,SA UK,SA UK,SA UK,SA UK,SA UK,SA UK,SA UK,SA UK,SA UK,SA UK,SA UK,SA UK,SA UK |
      | SWIFT_MX    | SEPA_Highlight_Addres_Line_2#p4                   | GB,SA UK,ROBERT MUGABE,Lombard Odier (Europe) SA UK Branch,ROBERT MUGABE,GB,ROBERT MUGABE,SA UK,Lombard Odier (Europe) SA UK Branch,ROBERT MUGABE                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      |
      | SWIFT_MX    | SEPA_Highlight_Addres_Line_1_2#p4                 | GB,Del Toro Abbas,GB,SA UK,ROBERT MUGABE,Bn Muhadjir,Lombard Odier (Europe) SA UK Branch,ROBERT MUGABE,GB,GB,ROBERT MUGABE,SA UK,Lombard Odier (Europe) SA UK Branch,ROBERT MUGABE,GB,Del Toro Abbas                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |
      | SWIFT_MX    | SEPA_Highlight_001#p4                             | ROBERT MUGABE,ROBERT MUGABE                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
      | SWIFT_MX    | SEPA_Highlight_002#p4                             | ROBERT MUGABE,ROBERT MUGABE                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
      | SWIFT_MX    | SEPA_Highlight_003#p4                             | ROBERT MUGABE,ROBERT MUGABE                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
      | SWIFT_MX    | SEPA_Highlight_004#p4                             | ROBERT MUGABE,ROBERT MUGABE                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
      | SWIFT_MX    | SEPA_Highlight_005#p4                             | ROBERT MUGABEX                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | SWIFT_MX    | SEPA_Highlight_006#p4                             | Guantánamo,USD,Guantánamo,USD,Guantánamo,USD,Guantánamo,USD,Guantánamo,USD,Guantánamo,USD,Guantánamo,USD,Guantánamo,USD,Guantánamo,USD,Guantánamo,USD,Guantánamo,USD,Guantánamo,USD                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    |
      | SWIFT_MX    | 166-CrdtrAcc-tss_l_sanc_ind_iban#p4               | GB,AE991111000307846,AE991111000307846,GB,AE991111000307846,GB,GB,AE991111000307846,AE991111000307846,GB,AE991111000307846,GB,GB,AE991111000307846,AE991111000307846,GB                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |
      | SWIFT_MX    | 570-CrdtrAgntBIC-tss_loc_n_iso#p4                 | IR,IR,IR,IR,IR, IR, IR, IR, IR, IR, IR, IR, IR, IR, IR, IR, IR, IR, IR                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |
      | SWIFT_MX    | 112-DbtrAddrssLn-tss_l_sanc_ind_alias_fil#p4      | GB,GB,S Muhadjir,GB,GB,S Muhadjir,S Muhadjir,S Muhadjir,S Muhadjir,S Muhadjir,GB,GB,S Muhadjir,S Muhadjir,S Muhadjir,S Muhadjir                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
      | SWIFT_MX    | 563-RemitInfUnstrctrd-tss_g_sanc_ind_ship_name#p8 | Shiba                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
      | SWIFT_MX    | 132-UltmtDbtrNm-tss_l_sanc_ind_alias_mwl#p8       | Bn Muhadjir,GB,                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
      | SWIFT_MX    | 124-UltmtCrdtrNm-tss_l_sanc_ind_alias_fwl#p8      | Son Muhadjir,Son Muhadjir,Son Muhadjir,GB,GB,Son Muhadjir,GB,GB,GB,Son Muhadjir,Son Muhadjir                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |

    @EBE000320-3009
    Examples:
      | Data Source | Message ID         | Highlighted Matches                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | SWIFT_MX    | EBE000320-2981#001 | 1111000624184,1111000624184,1111000624184,Robert & Gabriel & Mugabe,Robert Gabriel Mugabe,Robert 'Gabriel' Mugabe,Robert "Gabriel" Mugabe,Robert "Gabriel" Mugabe,Robert & Gabriel < Mugabe,ABC Investment,ABC Investment,Investment & Services Company,Investment & Services Company,Gabriel & Mugabe,Gabriel < Mugabe,Gabriel < Mugabe,Gabriel" Mugabe,Gabriel' Mugabe,Gabriel Mugabe,Robert & Gabriel & Mugabe,Robert & Gabriel < Mugabe,Robert ' Gabriel < Mugabe,Robert "Gabriel" Mugabe,Robert 'Gabriel' Mugabe,Robert Gabriel Mugabe,Robert & Gabriel & Mugabe,Robert & Gabriel < Mugabe,Robert ' Gabriel < Mugabe,Robert "Gabriel" Mugabe,Robert 'Gabriel' Mugabe,Robert Gabriel Mugabe               |
      | SWIFT_MX    | EBE000320-2981#002 | 1111000624184,1111000624184,1111000624184,ABC Investment,ABC Investment,Investment < Services Company,Investment < Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | SWIFT_MX    | EBE000320-2981#003 | 1111000624184,1111000624184,1111000624184,ABC Investment,ABC Investment,Investment > Services Company,Investment > Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | SWIFT_MX    | EBE000320-2981#004 | 1111000624184,1111000624184,1111000624184,ABC Investment,ABC Investment,Investment ' Services Company,Investment ' Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | SWIFT_MX    | EBE000320-2981#005 | 1111000624184,1111000624184,1111000624184,ABC Investment,ABC Investment,Investment " Services Company,Investment " Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | SWIFT_MX    | EBE000320-2981#007 | 1111000624184,1111000624184,1111000624184,ABC Investment,ABC Investment,Investment & Services Company,Investment & Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | SWIFT_MX    | EBE000320-2981#008 | 1111000624184,1111000624184,1111000624184,ABC Investment,ABC Investment,Investment < Services Company,Investment < Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | SWIFT_MX    | EBE000320-2981#009 | 1111000624184,1111000624184,1111000624184,ABC Investment,ABC Investment,Investment > Services Company,Investment > Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | SWIFT_MX    | EBE000320-2981#010 | 1111000624184,1111000624184,1111000624184,ABC Investment,ABC Investment,Investment ' Services Company,Investment ' Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | SWIFT_MX    | EBE000320-2981#011 | 1111000624184,1111000624184,1111000624184,ABC Investment,ABC Investment,Investment " Services Company,Investment " Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | SWIFT_MX    | EBE000320-2981#013 | 1111000624184,1111000624184,1111000624184,ABC Investment,ABC Investment,Investment & Services Company,Investment & Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | SWIFT_MX    | EBE000320-2981#014 | 1111000624184,1111000624184,1111000624184,ABC Investment,ABC Investment,Investment < Services Company,Investment < Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | SWIFT_MX    | EBE000320-2981#015 | 1111000624184,1111000624184,1111000624184,ABC Investment,ABC Investment,Investment > Services Company,Investment > Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | SWIFT_MX    | EBE000320-2981#016 | 1111000624184,1111000624184,1111000624184,ABC Investment,ABC Investment,Investment ' Services Company,Investment ' Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | SWIFT_MX    | EBE000320-2981#017 | 1111000624184,1111000624184,1111000624184,ABC Investment,ABC Investment,Investment " Services Company,Investment " Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | SWIFT_MX    | EBE000320-2981#019 | 1111000624184,1111000624184,1111000624184,ABC Investment,ABC Investment,Investment & Services Company,Investment & Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | SWIFT_MX    | EBE000320-2981#020 | 1111000624184,1111000624184,1111000624184,ABC Investment,ABC Investment,Investment < Services Company,Investment < Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | SWIFT_MX    | EBE000320-2981#021 | 1111000624184,1111000624184,1111000624184,ABC Investment,ABC Investment,Investment > Services Company,Investment > Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | SWIFT_MX    | EBE000320-2981#022 | 1111000624184,1111000624184,1111000624184,ABC Investment,ABC Investment,Investment ' Services Company,Investment ' Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | SWIFT_MX    | EBE000320-2981#023 | 1111000624184,1111000624184,1111000624184,ABC Investment,ABC Investment,Investment " Services Company,Investment " Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | SWIFT_MX    | EBE000320-2981#025 | 1111000624184,1111000624184,ABC Investment,ABC Investment,Investment & Services Company,Investment & Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | SWIFT_MX    | EBE000320-2981#026 | 1111000624184,1111000624184,ABC Investment,ABC Investment,Investment < Services Company,Investment < Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | SWIFT_MX    | EBE000320-2981#027 | 1111000624184,1111000624184,ABC Investment,ABC Investment,Investment > Services Company,Investment > Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | SWIFT_MX    | EBE000320-2981#028 | 1111000624184,1111000624184,ABC Investment,ABC Investment,Investment ' Services Company,Investment ' Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | SWIFT_MX    | EBE000320-2981#029 | 1111000624184,1111000624184,ABC Investment,ABC Investment,Investment " Services Company,Investment " Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | SWIFT_MX    | EBE000320-2981#031 | 1111000624184,1111000624184,ABC Investment,ABC Investment,Investment & Services Company,Investment & Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | SWIFT_MX    | EBE000320-2981#032 | 1111000624184,1111000624184,ABC Investment,ABC Investment,Investment < Services Company,Investment < Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | SWIFT_MX    | EBE000320-2981#033 | 1111000624184,1111000624184,ABC Investment,ABC Investment,Investment > Services Company,Investment > Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | SWIFT_MX    | EBE000320-2981#034 | 1111000624184,1111000624184,ABC Investment,ABC Investment,Investment ' Services Company,Investment ' Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | SWIFT_MX    | EBE000320-2981#035 | 1111000624184,1111000624184,ABC Investment,ABC Investment,Investment " Services Company,Investment " Services Company                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | SWIFT_MX    | EBE000320-3009#001 | 1111000624184,1111000624184,Robert & Gabriel & Mugabe,Robert & Gabriel & Mugabe,Robert & Gabriel & Mugabe,Gabriel & Mugabe,ABC Investment,Investment " Services Company,ABC Investment,Investment & Services Company>,Robert "Gabriel" Mugabe,Robert "Gabriel" Mugabe,Robert "Gabriel" Mugabe,Gabriel" Mugabe,Robert ' Gabriel < Mugabe,Robert ' Gabriel < Mugabe,Robert ' Gabriel < Mugabe,1111000624184,ROBERT"MUGABE,ROBERT"MUGABE,Robert & Gabriel < Mugabe,Robert & Gabriel < Mugabe,Robert & Gabriel < Mugabe,Gabriel < Mugabe,Robert Gabriel Mugabe,Robert Gabriel Mugabe,Robert Gabriel Mugabe,Gabriel Mugabe,Robert 'Gabriel' Mugabe,Robert 'Gabriel' Mugabe,Robert 'Gabriel' Mugabe,Gabriel' Mugabe |
      | SWIFT_MX    | EBE000320-3009#002 | 1111000624184,1111000624184,1111000624184,Robert & Gabriel & Mugabe,Robert Gabriel Mugabe,Robert 'Gabriel' Mugabe,Robert "Gabriel" Mugabe,Robert ' Gabriel < Mugabe,Robert & Gabriel < Mugabe,ABC Investment,ABC Investment,Investment & Services Company,Investment & Services Company,Gabriel & Mugabe,Gabriel Mugabe,Gabriel' Mugabe,Gabriel" Mugabe,Gabriel < Mugabe,Gabriel < Mugabe,Robert "Gabriel" Mugabe,Robert ' Gabriel < Mugabe,Robert & Gabriel < Mugabe,Robert & Gabriel & Mugabe,Robert 'Gabriel' Mugabe,Robert Gabriel Mugabe,Robert & Gabriel & Mugabe,Robert & Gabriel < Mugabe,Robert ' Gabriel < Mugabe,Robert "Gabriel" Mugabe,Robert 'Gabriel' Mugabe,Robert Gabriel Mugabe             |

  @ignore
    @P2
    @WLM
    @Sepa
    @Positive
    @MatchHighlight
    @20-49
  Scenario Outline: Verify that matches are highlighted in complete SWIFT message on Alert Details SEPA RT screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Data Source            | <Data Source>          |
      | Message ID             | %<Message ID>          |
    And I open the first alert from the search results list on All Alerts screen
    And I click on tab with label: "Complete SWIFT Message"
    Then I assert that I see following highlighted matches in complete SWIFT message section on Alert Details SEPA RT screen
      | <Highlighted Matches> |
    And I am on Main Menu
    And I log out

    @EBE000320-3062
    Examples:
      | Data Source | Message ID                               | Highlighted Matches                             |
      | SWIFT_MX    | SEPA_Highlight_006#p4                    | Guantánamo,Guantánamo,Guantánamo,USD            |
      | SWIFT_MX    | EBE000320-2930#001                       | Robert Mugabe,Breco (Eastern Europe) Ltd        |
      | SWIFT_MX    | EBE000320-2930#002                       | Robert Mugabe,Breco (Eastern Europe) Ltd        |
      | SWIFT_MX    | EBE000320-2625#p4#blank_space_global#027 | 7406784,9165786,7406784,9165786,7406784,9165786 |
      | SWIFT_MX    | EBE000320-2625#p8#blank_space_global#028 | 7406784,9165786                                 |
      | SWIFT_MX    | EBE000320-2625#p3#blank_space_global#030 | 7406784,9165786,7406784,9165786,7406784,9165786 |

    @EBE000320-2577Regression
    @EBE000320-2800
    @EBE000320-3009Regression
    Examples:
      | Data Source | Message ID                              | Highlighted Matches                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
      | SWIFT_MX    | 80-CrdtrAddrssLn-tss_l_sanc_ent_name#p4 | Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch |
      | SWIFT_MX    | SEPA_Highlight_001#p4                   | ROBERT MUGABE                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |
      | SWIFT_MX    | SEPA_Highlight_002#p4                   | ROBERT MUGABE                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |
      | SWIFT_MX    | SEPA_Highlight_003#p4                   | ROBERT MUGABE                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |
      | SWIFT_MX    | SEPA_Highlight_004#p4                   | ROBERT MUGABE                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |
      | SWIFT_MX    | SEPA_Highlight_005#p4                   | ROBERT MUGABEX                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
#      | SWIFT_MX    | SEPA_Highlight_006#p4                   | Guantánamo,Guantánamo,Guantánamo,USD                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |

    @EBE000320-2801
    @EBE000320-3009Regression
    Examples:
      | Data Source | Message ID                        | Highlighted Matches                                                                                                            |
      | SWIFT_MX    | SEPA_Highlight_Addres_Line_2#p4   | Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,ROBERT MUGABE,ROBERT MUGABE                            |
      | SWIFT_MX    | SEPA_Highlight_Addres_Line_1_2#p4 | Lombard Odier (Europe) SA UK Branch,Bn Muhadjir,Lombard Odier (Europe) SA UK Branch,ROBERT MUGABE,ROBERT MUGABE,Del Toro Abbas |

    @EBE000320-2802
    @EBE000320-3009Regression
    Examples:
      | Data Source | Message ID                                | Highlighted Matches                                                     |
      | SWIFT_MX    | EBE000320-2625#p4#Concatenated_global#003 | 74067849010723,74067849010723,74067849010723                            |
      | SWIFT_MX    | EBE000320-2625#p8#Concatenated_global#004 | 74067849010723                                                          |
      | SWIFT_MX    | EBE000320-2625#p3#Concatenated_global#006 | 74067849010723,74067849010723,74067849010723                            |
      | SWIFT_MX    | EBE000320-2625#p4#blank_space_global#009  | 7406784,9010723 9165786,7406784,9010723 9165786,7406784,9010723 9165786 |
      | SWIFT_MX    | EBE000320-2625#p8#blank_space_global#010  | 7406784,9010723 9165786                                                 |
      | SWIFT_MX    | EBE000320-2625#p3#blank_space_global#012  | 7406784,9010723 9165786,7406784,9010723 9165786,7406784,9010723 9165786 |
      | SWIFT_MX    | EBE000320-2625#p4#single_global#015       | 7406784,7406784,7406784                                                 |
      | SWIFT_MX    | EBE000320-2625#p8#single_global#016       | 7406784                                                                 |
      | SWIFT_MX    | EBE000320-2625#p3#single_global#018       | 7406784,7406784,7406784                                                 |
      | SWIFT_MX    | EBE000320-2625#p4#Concatenated_global#021 | 740678400000009010723,740678400000009010723,740678400000009010723       |
      | SWIFT_MX    | EBE000320-2625#p8#Concatenated_global#022 | 740678400000009010723                                                   |
      | SWIFT_MX    | EBE000320-2625#p3#Concatenated_global#024 | 740678400000009010723,740678400000009010723,740678400000009010723       |
#      | SWIFT_MX    | EBE000320-2625#p4#blank_space_global#027  | 7406784,9165786,7406784,9165786,7406784,9165786                         |
#      | SWIFT_MX    | EBE000320-2625#p8#blank_space_global#028  | 7406784,9165786                                                         |
#      | SWIFT_MX    | EBE000320-2625#p3#blank_space_global#030  | 7406784,9165786,7406784,9165786,7406784,9165786                         |
      | SWIFT_MX    | SEPA_Highlight_011#p4                     | 620005000,620005000,620005000,620005000                                 |

    @EBE000320-2930
    @EBE000320-3009Regression
    Examples:
      | Data Source | Message ID         | Highlighted Matches                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
#      | SWIFT_MX    | EBE000320-2930#001 | Robert Mugabe,Breco (Eastern Europe) Ltd                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    |
#      | SWIFT_MX    | EBE000320-2930#002 | Robert Mugabe,Breco (Eastern Europe) Ltd                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    |
      | SWIFT_MX    | EBE000320-2930#003 | Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch |
      | SWIFT_MX    | EBE000320-2930#004 | Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch,Lombard Odier (Europe) SA UK Branch |

    @EBE000320-3009
    Examples:
      | Data Source | Message ID         | Highlighted Matches                                                                                                                                                                                                                                                 |
      | SWIFT_MX    | EBE000320-2981#001 | 1111000624184,1111000624184,1111000624184,Robert & Gabriel & Mugabe,Robert Gabriel Mugabe,Robert 'Gabriel' Mugabe,Robert "Gabriel" Mugabe,Robert ' Gabriel < Mugabe,Robert & Gabriel < Mugabe,ABC Investment & Services Company,ABC Investment & Services Company   |
      | SWIFT_MX    | EBE000320-2981#002 | 1111000624184,1111000624184,1111000624184,ABC Investment < Services Company,ABC Investment < Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#003 | 1111000624184,1111000624184,1111000624184,ABC Investment > Services Company,ABC Investment > Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#004 | 1111000624184,1111000624184,1111000624184,ABC Investment ' Services Company,ABC Investment ' Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#005 | 1111000624184,1111000624184,1111000624184,ABC Investment " Services Company,ABC Investment " Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#007 | 1111000624184,1111000624184,1111000624184,ABC Investment & Services Company,ABC Investment & Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#008 | 1111000624184,1111000624184,1111000624184,ABC Investment < Services Company,ABC Investment < Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#009 | 1111000624184,1111000624184,1111000624184,ABC Investment > Services Company,ABC Investment > Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#010 | 1111000624184,1111000624184,1111000624184,ABC Investment ' Services Company,ABC Investment ' Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#011 | 1111000624184,1111000624184,1111000624184,ABC Investment " Services Company,ABC Investment " Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#013 | 1111000624184,1111000624184,1111000624184,ABC Investment & Services Company,ABC Investment & Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#014 | 1111000624184,1111000624184,1111000624184,ABC Investment < Services Company,ABC Investment < Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#015 | 1111000624184,1111000624184,1111000624184,ABC Investment > Services Company,ABC Investment > Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#016 | 1111000624184,1111000624184,1111000624184,ABC Investment ' Services Company,ABC Investment ' Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#017 | 1111000624184,1111000624184,1111000624184,ABC Investment " Services Company,ABC Investment " Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#019 | 1111000624184,1111000624184,1111000624184,ABC Investment & Services Company,ABC Investment & Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#020 | 1111000624184,1111000624184,1111000624184,ABC Investment < Services Company,ABC Investment < Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#021 | 1111000624184,1111000624184,1111000624184,ABC Investment > Services Company,ABC Investment > Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#022 | 1111000624184,1111000624184,1111000624184,ABC Investment ' Services Company,ABC Investment ' Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#023 | 1111000624184,1111000624184,1111000624184,ABC Investment " Services Company,ABC Investment " Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#025 | 1111000624184,1111000624184,1111000624184,ABC Investment & Services Company,ABC Investment & Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#026 | 1111000624184,1111000624184,1111000624184,ABC Investment < Services Company,ABC Investment < Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#027 | 1111000624184,1111000624184,1111000624184,ABC Investment > Services Company,ABC Investment > Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#028 | 1111000624184,1111000624184,1111000624184,ABC Investment ' Services Company,ABC Investment ' Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#029 | 1111000624184,1111000624184,1111000624184,ABC Investment " Services Company,ABC Investment " Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#031 | 1111000624184,1111000624184,1111000624184,ABC Investment & Services Company,ABC Investment & Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#032 | 1111000624184,1111000624184,1111000624184,ABC Investment < Services Company,ABC Investment < Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#033 | 1111000624184,1111000624184,1111000624184,ABC Investment > Services Company,ABC Investment > Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#034 | 1111000624184,1111000624184,1111000624184,ABC Investment ' Services Company,ABC Investment ' Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#035 | 1111000624184,1111000624184,1111000624184,ABC Investment " Services Company,ABC Investment " Services Company                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-3009#001 | 1111000624184,ABC Investment " Services Company, ABC Investment & Services Company,Robert & Gabriel & Mugabe, Robert "Gabriel" Mugabe,Robert ' Gabriel < Mugabe,1111000624184,ROBERT"MUGABE,Robert & Gabriel < Mugabe,Robert Gabriel Mugabe,Robert 'Gabriel' Mugabe |
      | SWIFT_MX    | EBE000320-3009#002 | 1111000624184,Robert & Gabriel & Mugabe,ABC Investment & Services Company,ABC Investment & Services Company,Robert "Gabriel" Mugabe,Robert ' Gabriel < Mugabe,1111000624184,1111000624184,Robert & Gabriel < Mugabe,Robert Gabriel Mugabe, Robert 'Gabriel' Mugabe  |

  @ignore
  @20-52
  @P2
  @WLM
  @Screens
  @Visibility
  @Functional
  @Positive
  @EBE000320-1631
  Scenario: 20-52 Verify that all the necessary fields are available in Watch Record Information Entry section on Alert Details screen for the Person category
    Given There is an alert with "WSR200727000000008408" ID in the database
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                 |
      | Alert ID               | WSR200727000000008408 |
      | Created Between (From) | 01/01/2000            |
      | Type/Sub-Type          | WLM                   |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that general data fields are visible in Watch Record Information Entry section on WLM SEPA Alert Details screen
      | U Id:              |
      | Categorization:    |
      | Record Type:       |
      | Gender:            |
      | Names:             |
      | Country:           |
      | Place Of Birth:    |
      | Addresses:         |
      | Date of Birth:     |
      | Category1:         |
      | Role Datas:        |
      | Category2:         |
      | Id Information:    |
      | Category3:         |
      | Profile Notes:     |
      | Active Status:     |
      | Last Updated Date: |
    And I assert that specific data fields are visible in Watch Record Information Entry section on WLM SEPA Alert Details screen
      | type                 |
      | title                |
      | first name           |
      | middle name          |
      | last name            |
      | maiden name          |
      | full name            |
      | suffix               |
      | original script name |
      | single string name   |
      | country type         |
      | country              |
      | country              |
      | place of birth       |
      | date of birth        |
      | birth notes          |
      | date notes           |
    And I am on Main Menu
    And I log out

  @ignore
  @20-53
  @P2
  @WLM
  @Screens
  @Visibility
  @Functional
  @Positive
  @EBE000320-1631
  Scenario: 20-53 Verify that all the necessary fields are available in Watch Record Information Entry section on Alert Details screen for the Entity category
    Given There is an alert with "WSR200727000000008181" ID in the database
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                 |
      | Alert ID               | WSR200727000000008181 |
      | Created Between (From) | 01/01/2000            |
      | Type/Sub-Type          | WLM                   |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that general data fields are visible in Watch Record Information Entry section on WLM SEPA Alert Details screen
      | U Id:              |
      | Categorization:    |
      | Record Type:       |
      | Names:             |
      | Country:           |
      | Id Information:    |
      | Addresses:         |
      | Category1:         |
      | Category2:         |
      | Id Information:    |
      | Category3:         |
      | Profile Notes:     |
      | Active Status:     |
      | Last Updated Date: |
    And I assert that specific data fields are visible in Watch Record Information Entry section on WLM SEPA Alert Details screen
      | type                 |
      | full name            |
      | original script name |
      | single string name   |
      | country type         |
      | country              |
      | doc id value         |
      | doc id               |
      | doc id type          |
      | doc id notes         |
      | address line         |
      | address city         |
      | address country      |
      | address url          |
      | address_url          |
    And I am on Main Menu
    And I log out

  @ignore
  @20-54
  @P2
  @WLM
  @Screens
  @Visibility
  @Functional
  @Positive
  @EBE000320-1631
  Scenario: 20-54 Verify that all the necessary fields are available in Watch Record Information Entry section on Alert Details screen for the Location category
    Given There is an alert with "WSR200727000000008322" ID in the database
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                 |
      | Alert ID               | WSR200727000000008322 |
      | Created Between (From) | 01/01/2000            |
      | Type/Sub-Type          | WLM                   |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that general data fields are visible in Watch Record Information Entry section on WLM SEPA Alert Details screen
      | U Id:                                   |
      | Categorization:                         |
      | Sanctions Lists / Other Official Lists: |
      | Names:                                  |
      | Country:                                |
      | Category2:                              |
      | Category3:                              |
      | Active Status:                          |
      | Id Information:                         |
      | Profile Notes:                          |
      | Last Updated Date:                      |
    And I assert that specific data fields are visible in Watch Record Information Entry section on WLM SEPA Alert Details screen
      | list definition name |
      | since date           |
      | to date              |
      | type                 |
      | full name            |
      | original script name |
      | single string name   |
      | country type         |
      | country              |
    And I am on Main Menu
    And I log out

  @ignore
  @20-55
  @P2
  @WLM
  @Screens
  @Visibility
  @Functional
  @Positive
  @EBE000320-1631
  Scenario: 20-55 Verify that all the necessary fields are available in Watch Record Information Entry section on Alert Details screen for the Ship category
    Given There is an alert with "WSR200727000000008423" ID in the database
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                 |
      | Alert ID               | WSR200727000000008423 |
      | Created Between (From) | 01/01/2000            |
      | Type/Sub-Type          | WLM                   |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that general data fields are visible in Watch Record Information Entry section on WLM SEPA Alert Details screen
      | U Id:                                   |
      | Categorization:                         |
      | Sanctions Lists / Other Official Lists: |
      | Names:                                  |
      | Vessel Details:                         |
      | Id Information:                         |
      | Addresses:                              |
      | Country:                                |
      | Category2:                              |
      | Category3:                              |
      | Active Status:                          |
      | Id Information:                         |
      | Profile Notes:                          |
      | Last Updated Date:                      |
    And I assert that specific data fields are visible in Watch Record Information Entry section on WLM SEPA Alert Details screen
      | list definition name |
      | since date           |
      | to date              |
      | type                 |
      | full name            |
      | original script name |
      | single_string_name   |
      | vessel call sign     |
      | vessel type          |
      | vessel tonnage       |
      | vessel grt           |
      | vessel owner         |
      | vessel flag          |
      | doc id value         |
      | doc id type          |
      | doc id notes         |
      | address line         |
      | address city         |
      | address country      |
      | address url          |
      | country type         |
      | country              |
      | list_definition_name |
      | since_date           |
      | to_date              |
      | single string name   |
      | doc id               |
      | address_url          |
    And I am on Main Menu
    And I log out

  @ignore
  @20-56
  @P2
  @WLM
  @Screens
  @Visibility
  @Functional
  @Positive
  @EBE000320-1631
  Scenario: 20-56 Verify that all the necessary fields are available in Watch Record Information Entry section on Alert Details screen for the Aircraft category
    Given There is an alert with "WSR200727000000008287" ID in the database
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                 |
      | Alert ID               | WSR200727000000008287 |
      | Created Between (From) | 01/01/2000            |
      | Type/Sub-Type          | WLM                   |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that general data fields are visible in Watch Record Information Entry section on WLM SEPA Alert Details screen
      | U Id:                                   |
      | Categorization:                         |
      | Sanctions Lists / Other Official Lists: |
      | Names:                                  |
      | Id Information:                         |
      | Country:                                |
      | Addresses:                              |
      | Category2:                              |
      | Category3:                              |
      | Active Status:                          |
      | Id Information:                         |
      | Profile Notes:                          |
      | Last Updated Date:                      |
    And I assert that specific data fields are visible in Watch Record Information Entry section on WLM SEPA Alert Details screen
      | list definition_name |
      | since date           |
      | to date              |
      | type                 |
      | full name            |
      | original script name |
      | single string name   |
      | doc id value         |
      | doc id type          |
      | doc id notes         |
      | country type         |
      | country              |
      | address line         |
      | address city         |
      | address country      |
      | address url          |
      | list_definition_name |
      | since_date           |
      | to_date              |
      | doc id               |
      | address_url          |
    And I am on Main Menu
    And I log out

  @ignore
    @20-57
    @P2
    @WLM
    @Screens
    @Visibility
    @Functional
    @Positive
    @EBE000320-1629
    @EBE000320-2713Regression
  Scenario Outline: 20-57 Verify that Parsed Fields section contains data table on WLM SEPA Alert Details screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value         |
      | Created Between (From) | 01/01/2018    |
      | Data Source            | SWIFT_MX      |
      | Type/Sub-Type          | WLM           |
      | Message ID             | %<Message ID> |
    And I open the first alert from the search results list on All Alerts screen
    Then I assert that I can see "Parsed Fields" tab on Alert Details screen
    Then I assert that following fields are visible in order on Parsed Fields section on WLM SEPA Alert Details screen: "<Parsed Fields>"
    And I am on Main Menu
    And I log out

    @EBE000320-2995
    Examples:
      | Message ID                     | Parsed Fields                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |
      | SEPA_TRANSFORMERS_Adress_001_I | transaction_identification, remittance_invoicee_address_line, ultimate_debtor_address_line, debtor_address_line, debtor_address_line_l1, debtor_agent_bic_bic6, debtor_agent_bic_iso2, creditor_agent_bic_bic6, creditor_agent_bic_iso2, creditor_account, creditor_name, creditor_address_line, creditor_address_line_l1, ultimate_creditor_name, ultimate_creditor_address_line, remittance_invoicer_address_line, remittance_information_unstructured                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
      | EBE000320-2995#001             | header_instructing_agent_bic_bic6,header_instructing_agent_bic_iso2,header_instructed_agent_bic_bic6,header_instructed_agent_bic_iso2,header_settlement_account,value_date,transaction_identification,amount,currency,remittance_invoicee_name,remittance_invoicee_address_line,remittance_invoicee_town_name,remittance_invoicee_country,remittance_invoicee_country_of_residence,remittance_invoicee_organization_issuer,remittance_invoicee_private_issuer,remittance_invoicee_contact_details_name,remittance_invoicee_bicorbei_bic6,remittance_invoicee_bicorbei_iso2,ultimate_debtor_name,ultimate_debtor_address_line,ultimate_debtor_town_name,ultimate_debtor_country,ultimate_debtor_country_of_residence,ultimate_debtor_organization_issuer,ultimate_debtor_private_issuer,ultimate_debtor_contact_details_name,ultimate_debtor_bicorbei_bic6,ultimate_debtor_bicorbei_iso2,debtor_account,debtor_name,debtor_address_line,debtor_address_line_l1,debtor_address_line_l2,debtor_town_name,debtor_country,debtor_country_of_residence,debtor_organization_issuer,debtor_private_issuer,debtor_contact_details_name,debtor_bicorbei_bic6,debtor_bicorbei_iso2,debtor_agent_bic_bic6,debtor_agent_bic_iso2,creditor_agent_bic_bic6,creditor_agent_bic_iso2,creditor_bicorbei_bic6,creditor_bicorbei_iso2,creditor_account,creditor_name,creditor_address_line,creditor_address_line_l1,creditor_address_line_l2,creditor_town_name,creditor_country,creditor_country_of_residence,creditor_organization_issuer,creditor_private_issuer,creditor_contact_details_name,ultimate_creditor_bicorbei_bic6,ultimate_creditor_bicorbei_iso2,ultimate_creditor_name,ultimate_creditor_address_line,ultimate_creditor_town_name,ultimate_creditor_country,ultimate_creditor_country_of_residence,ultimate_creditor_organization_issuer,ultimate_creditor_private_issuer,ultimate_creditor_contact_details_name,remittance_invoicer_bicorbei_bic6,remittance_invoicer_bicorbei_iso2,remittance_invoicer_name,remittance_invoicer_address_line,remittance_invoicer_town_name,remittance_invoicer_country,remittance_invoicer_country_of_residence,remittance_invoicer_organization_issuer,remittance_invoicer_private_issuer,remittance_invoicer_contact_details_name,remittance_information_unstructured,remittance_information_unstructured_imo,remittance_additional_information,remittance_additional_information_imo,remittance_creditor_reference,remittance_creditor_reference_imo,remittance_creditor_reference_issuer,remittance_referred_issuer,original_debtor_account,original_debtor_agent_bic_bic6,original_debtor_agent_bic_iso2,instructing_agent_bic_bic6,instructing_agent_bic_iso2,instructed_agent_bic_bic6,instructed_agent_bic_iso2,creditor_scheme_name,creditor_scheme_town_name,creditor_scheme_address_line,creditor_scheme_bicorbei_bic6,creditor_scheme_bicorbei_iso2,creditor_scheme_country,creditor_scheme_country_of_residence,original_creditor_scheme_name,original_creditor_scheme_address_line,original_creditor_scheme_bicorbei_bic6,original_creditor_scheme_bicorbei_iso2,original_creditor_scheme_country_of_residence,original_creditor_scheme_town_name,original_creditor_scheme_country,charges_information_party_bic_bic6,charges_information_party_bic_iso2                                                                                                                                                                                                                                                                                                                                                                                                                       |
      | EBE000320-2995#002             | header_instructing_agent_bic_bic6,header_instructing_agent_bic_iso2,header_instructed_agent_bic_bic6,header_instructed_agent_bic_iso2,header_settlement_account,value_date,transaction_identification,amount,currency,remittance_invoicee_name,remittance_invoicee_address_line,remittance_invoicee_town_name,remittance_invoicee_country,remittance_invoicee_country_of_residence,remittance_invoicee_organization_issuer,remittance_invoicee_private_issuer,remittance_invoicee_contact_details_name,remittance_invoicee_bicorbei_bic6,remittance_invoicee_bicorbei_iso2,ultimate_debtor_name,ultimate_debtor_address_line,ultimate_debtor_town_name,ultimate_debtor_country,ultimate_debtor_country_of_residence,ultimate_debtor_organization_issuer,ultimate_debtor_private_issuer,ultimate_debtor_contact_details_name,ultimate_debtor_bicorbei_bic6,ultimate_debtor_bicorbei_iso2,debtor_account,debtor_name,debtor_address_line,debtor_address_line_l1,debtor_address_line_l2,debtor_town_name,debtor_country,debtor_country_of_residence,debtor_organization_issuer,debtor_private_issuer,debtor_contact_details_name,debtor_bicorbei_bic6,debtor_bicorbei_iso2,debtor_agent_bic_bic6,debtor_agent_bic_iso2,creditor_agent_bic_bic6,creditor_agent_bic_iso2,creditor_bicorbei_bic6,creditor_bicorbei_iso2,creditor_account,creditor_name,creditor_address_line,creditor_address_line_l1,creditor_address_line_l2,creditor_town_name,creditor_country,creditor_country_of_residence,creditor_organization_issuer,creditor_private_issuer,creditor_contact_details_name,ultimate_creditor_bicorbei_bic6,ultimate_creditor_bicorbei_iso2,ultimate_creditor_name,ultimate_creditor_address_line,ultimate_creditor_town_name,ultimate_creditor_country,ultimate_creditor_country_of_residence,ultimate_creditor_organization_issuer,ultimate_creditor_private_issuer,ultimate_creditor_contact_details_name,remittance_invoicer_bicorbei_bic6,remittance_invoicer_bicorbei_iso2,remittance_invoicer_name,remittance_invoicer_address_line,remittance_invoicer_town_name,remittance_invoicer_country,remittance_invoicer_country_of_residence,remittance_invoicer_organization_issuer,remittance_invoicer_private_issuer,remittance_invoicer_contact_details_name,remittance_information_unstructured,remittance_information_unstructured_imo,remittance_additional_information,remittance_additional_information_imo,remittance_creditor_reference,remittance_creditor_reference_imo,remittance_creditor_reference_issuer,remittance_referred_issuer,original_debtor_account,original_debtor_agent_bic_bic6,original_debtor_agent_bic_iso2,instructing_agent_bic_bic6,instructing_agent_bic_iso2,instructed_agent_bic_bic6,instructed_agent_bic_iso2,creditor_scheme_name,creditor_scheme_town_name,creditor_scheme_address_line,creditor_scheme_bicorbei_bic6,creditor_scheme_bicorbei_iso2,creditor_scheme_country,creditor_scheme_country_of_residence,original_creditor_scheme_name,original_creditor_scheme_address_line,original_creditor_scheme_bicorbei_bic6,original_creditor_scheme_bicorbei_iso2,original_creditor_scheme_country_of_residence,original_creditor_scheme_town_name,original_creditor_scheme_country,charges_information_party_bic_bic6,charges_information_party_bic_iso2                                                                                                                                                                                                                                                                                                                                                                                                                       |
      | EBE000320-2995#003             | header_instructing_agent_bic_bic6,header_instructing_agent_bic_iso2,header_instructed_agent_bic_bic6,header_instructed_agent_bic_iso2,header_settlement_account,value_date,transaction_identification,amount,currency,remittance_invoicee_name,remittance_invoicee_address_line,remittance_invoicee_town_name,remittance_invoicee_country,remittance_invoicee_country_of_residence,remittance_invoicee_organization_issuer,remittance_invoicee_private_issuer,remittance_invoicee_contact_details_name,remittance_invoicee_bicorbei_bic6,remittance_invoicee_bicorbei_iso2,ultimate_debtor_name,ultimate_debtor_address_line,ultimate_debtor_town_name,ultimate_debtor_country,ultimate_debtor_country_of_residence,ultimate_debtor_organization_issuer,ultimate_debtor_private_issuer,ultimate_debtor_contact_details_name,ultimate_debtor_bicorbei_bic6,ultimate_debtor_bicorbei_iso2,debtor_account,debtor_name,debtor_address_line,debtor_address_line_l1,debtor_address_line_l2,debtor_town_name,debtor_country,debtor_country_of_residence,debtor_organization_issuer,debtor_private_issuer,debtor_contact_details_name,debtor_bicorbei_bic6,debtor_bicorbei_iso2,debtor_agent_bic_bic6,debtor_agent_bic_iso2,creditor_agent_bic_bic6,creditor_agent_bic_iso2,creditor_bicorbei_bic6,creditor_bicorbei_iso2,creditor_account,creditor_name,creditor_address_line,creditor_address_line_l1,creditor_address_line_l2,creditor_town_name,creditor_country,creditor_country_of_residence,creditor_organization_issuer,creditor_private_issuer,creditor_contact_details_name,ultimate_creditor_bicorbei_bic6,ultimate_creditor_bicorbei_iso2,ultimate_creditor_name,ultimate_creditor_address_line,ultimate_creditor_town_name,ultimate_creditor_country,ultimate_creditor_country_of_residence,ultimate_creditor_organization_issuer,ultimate_creditor_private_issuer,ultimate_creditor_contact_details_name,remittance_invoicer_bicorbei_bic6,remittance_invoicer_bicorbei_iso2,remittance_invoicer_name,remittance_invoicer_address_line,remittance_invoicer_town_name,remittance_invoicer_country,remittance_invoicer_country_of_residence,remittance_invoicer_organization_issuer,remittance_invoicer_private_issuer,remittance_invoicer_contact_details_name,remittance_information_unstructured,remittance_information_unstructured_imo,remittance_additional_information,remittance_additional_information_imo,remittance_creditor_reference,remittance_creditor_reference_imo,remittance_creditor_reference_issuer,remittance_referred_issuer,original_debtor_account,original_debtor_agent_bic_bic6,original_debtor_agent_bic_iso2,instructing_agent_bic_bic6,instructing_agent_bic_iso2,instructed_agent_bic_bic6,instructed_agent_bic_iso2,creditor_scheme_name,creditor_scheme_town_name,creditor_scheme_address_line,creditor_scheme_bicorbei_bic6,creditor_scheme_bicorbei_iso2,creditor_scheme_country,creditor_scheme_country_of_residence,original_settlement_account,original_creditor_scheme_name,original_creditor_scheme_address_line,original_creditor_scheme_bicorbei_bic6,original_creditor_scheme_bicorbei_iso2,original_creditor_scheme_country_of_residence,original_creditor_scheme_town_name,original_creditor_scheme_country,charges_information_party_bic_bic6,charges_information_party_bic_iso2,return_reason_originator_address_line,return_reason_originator_bicorbei_bic6,return_reason_originator_bicorbei_iso2,return_reason_originator_name,return_reason_originator_town_name,return_reason_originator_country,return_reason_originator_country_of_residence,return_reason_originator_private_issuer,return_reason_additional_information,return_reason_additional_information_imo |
      | EBE000320-2995#004             | header_instructing_agent_bic_bic6,header_instructing_agent_bic_iso2,header_instructed_agent_bic_bic6,header_instructed_agent_bic_iso2,header_settlement_account,value_date,transaction_identification,amount,currency,remittance_invoicee_name,remittance_invoicee_address_line,remittance_invoicee_town_name,remittance_invoicee_country,remittance_invoicee_country_of_residence,remittance_invoicee_organization_issuer,remittance_invoicee_private_issuer,remittance_invoicee_contact_details_name,remittance_invoicee_bicorbei_bic6,remittance_invoicee_bicorbei_iso2,ultimate_debtor_name,ultimate_debtor_address_line,ultimate_debtor_town_name,ultimate_debtor_country,ultimate_debtor_country_of_residence,ultimate_debtor_organization_issuer,ultimate_debtor_private_issuer,ultimate_debtor_contact_details_name,ultimate_debtor_bicorbei_bic6,ultimate_debtor_bicorbei_iso2,debtor_account,debtor_name,debtor_address_line,debtor_address_line_l1,debtor_address_line_l2,debtor_town_name,debtor_country,debtor_country_of_residence,debtor_organization_issuer,debtor_private_issuer,debtor_contact_details_name,debtor_bicorbei_bic6,debtor_bicorbei_iso2,debtor_agent_bic_bic6,debtor_agent_bic_iso2,creditor_agent_bic_bic6,creditor_agent_bic_iso2,creditor_bicorbei_bic6,creditor_bicorbei_iso2,creditor_account,creditor_name,creditor_address_line,creditor_address_line_l1,creditor_address_line_l2,creditor_town_name,creditor_country,creditor_country_of_residence,creditor_organization_issuer,creditor_private_issuer,creditor_contact_details_name,ultimate_creditor_bicorbei_bic6,ultimate_creditor_bicorbei_iso2,ultimate_creditor_name,ultimate_creditor_address_line,ultimate_creditor_town_name,ultimate_creditor_country,ultimate_creditor_country_of_residence,ultimate_creditor_organization_issuer,ultimate_creditor_private_issuer,ultimate_creditor_contact_details_name,remittance_invoicer_bicorbei_bic6,remittance_invoicer_bicorbei_iso2,remittance_invoicer_name,remittance_invoicer_address_line,remittance_invoicer_town_name,remittance_invoicer_country,remittance_invoicer_country_of_residence,remittance_invoicer_organization_issuer,remittance_invoicer_private_issuer,remittance_invoicer_contact_details_name,remittance_information_unstructured,remittance_information_unstructured_imo,remittance_additional_information,remittance_additional_information_imo,remittance_creditor_reference,remittance_creditor_reference_imo,remittance_creditor_reference_issuer,remittance_referred_issuer,original_debtor_account,original_debtor_agent_bic_bic6,original_debtor_agent_bic_iso2,instructing_agent_bic_bic6,instructing_agent_bic_iso2,instructed_agent_bic_bic6,instructed_agent_bic_iso2,creditor_scheme_name,creditor_scheme_town_name,creditor_scheme_address_line,creditor_scheme_bicorbei_bic6,creditor_scheme_bicorbei_iso2,creditor_scheme_country,creditor_scheme_country_of_residence,original_settlement_account,original_creditor_scheme_name,original_creditor_scheme_address_line,original_creditor_scheme_bicorbei_bic6,original_creditor_scheme_bicorbei_iso2,original_creditor_scheme_country_of_residence,original_creditor_scheme_town_name,original_creditor_scheme_country,charges_information_party_bic_bic6,charges_information_party_bic_iso2,return_reason_originator_address_line,return_reason_originator_bicorbei_bic6,return_reason_originator_bicorbei_iso2,return_reason_originator_name,return_reason_originator_town_name,return_reason_originator_country,return_reason_originator_country_of_residence,return_reason_originator_private_issuer,return_reason_additional_information,return_reason_additional_information_imo |
      | EBE000320-2995#005             | header_instructing_agent_bic_bic6,header_instructing_agent_bic_iso2,header_instructed_agent_bic_bic6,header_instructed_agent_bic_iso2,header_settlement_account,value_date,transaction_identification,amount,currency,remittance_invoicee_name,remittance_invoicee_address_line,remittance_invoicee_town_name,remittance_invoicee_country,remittance_invoicee_country_of_residence,remittance_invoicee_organization_issuer,remittance_invoicee_private_issuer,remittance_invoicee_contact_details_name,remittance_invoicee_bicorbei_bic6,remittance_invoicee_bicorbei_iso2,ultimate_debtor_name,ultimate_debtor_address_line,ultimate_debtor_town_name,ultimate_debtor_country,ultimate_debtor_country_of_residence,ultimate_debtor_organization_issuer,ultimate_debtor_private_issuer,ultimate_debtor_contact_details_name,ultimate_debtor_bicorbei_bic6,ultimate_debtor_bicorbei_iso2,debtor_account,debtor_name,debtor_address_line,debtor_address_line_l1,debtor_address_line_l2,debtor_town_name,debtor_country,debtor_country_of_residence,debtor_organization_issuer,debtor_private_issuer,debtor_contact_details_name,debtor_bicorbei_bic6,debtor_bicorbei_iso2,debtor_agent_bic_bic6,debtor_agent_bic_iso2,creditor_agent_bic_bic6,creditor_agent_bic_iso2,creditor_bicorbei_bic6,creditor_bicorbei_iso2,creditor_account,creditor_name,creditor_address_line,creditor_address_line_l1,creditor_address_line_l2,creditor_town_name,creditor_country,creditor_country_of_residence,creditor_organization_issuer,creditor_private_issuer,creditor_contact_details_name,ultimate_creditor_bicorbei_bic6,ultimate_creditor_bicorbei_iso2,ultimate_creditor_name,ultimate_creditor_address_line,ultimate_creditor_town_name,ultimate_creditor_country,ultimate_creditor_country_of_residence,ultimate_creditor_organization_issuer,ultimate_creditor_private_issuer,ultimate_creditor_contact_details_name,remittance_invoicer_bicorbei_bic6,remittance_invoicer_bicorbei_iso2,remittance_invoicer_name,remittance_invoicer_address_line,remittance_invoicer_town_name,remittance_invoicer_country,remittance_invoicer_country_of_residence,remittance_invoicer_organization_issuer,remittance_invoicer_private_issuer,remittance_invoicer_contact_details_name,remittance_information_unstructured,remittance_information_unstructured_imo,remittance_additional_information,remittance_additional_information_imo,remittance_creditor_reference,remittance_creditor_reference_imo,remittance_creditor_reference_issuer,remittance_referred_issuer,instructing_agent_bic_bic6,instructing_agent_bic_iso2,instructed_agent_bic_bic6,instructed_agent_bic_iso2,charges_information_party_bic_bic6,charges_information_party_bic_iso2                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      |
      | EBE000320-2995#006             | header_instructing_agent_bic_bic6,header_instructing_agent_bic_iso2,header_instructed_agent_bic_bic6,header_instructed_agent_bic_iso2,header_settlement_account,value_date,transaction_identification,amount,currency,remittance_invoicee_name,remittance_invoicee_address_line,remittance_invoicee_town_name,remittance_invoicee_country,remittance_invoicee_country_of_residence,remittance_invoicee_organization_issuer,remittance_invoicee_private_issuer,remittance_invoicee_contact_details_name,remittance_invoicee_bicorbei_bic6,remittance_invoicee_bicorbei_iso2,ultimate_debtor_name,ultimate_debtor_address_line,ultimate_debtor_town_name,ultimate_debtor_country,ultimate_debtor_country_of_residence,ultimate_debtor_organization_issuer,ultimate_debtor_private_issuer,ultimate_debtor_contact_details_name,ultimate_debtor_bicorbei_bic6,ultimate_debtor_bicorbei_iso2,debtor_account,debtor_name,debtor_address_line,debtor_address_line_l1,debtor_address_line_l2,debtor_town_name,debtor_country,debtor_country_of_residence,debtor_organization_issuer,debtor_private_issuer,debtor_contact_details_name,debtor_bicorbei_bic6,debtor_bicorbei_iso2,debtor_agent_bic_bic6,debtor_agent_bic_iso2,creditor_agent_bic_bic6,creditor_agent_bic_iso2,creditor_bicorbei_bic6,creditor_bicorbei_iso2,creditor_account,creditor_name,creditor_address_line,creditor_address_line_l1,creditor_address_line_l2,creditor_town_name,creditor_country,creditor_country_of_residence,creditor_organization_issuer,creditor_private_issuer,creditor_contact_details_name,ultimate_creditor_bicorbei_bic6,ultimate_creditor_bicorbei_iso2,ultimate_creditor_name,ultimate_creditor_address_line,ultimate_creditor_town_name,ultimate_creditor_country,ultimate_creditor_country_of_residence,ultimate_creditor_organization_issuer,ultimate_creditor_private_issuer,ultimate_creditor_contact_details_name,remittance_invoicer_bicorbei_bic6,remittance_invoicer_bicorbei_iso2,remittance_invoicer_name,remittance_invoicer_address_line,remittance_invoicer_town_name,remittance_invoicer_country,remittance_invoicer_country_of_residence,remittance_invoicer_organization_issuer,remittance_invoicer_private_issuer,remittance_invoicer_contact_details_name,remittance_information_unstructured,remittance_information_unstructured_imo,remittance_additional_information,remittance_additional_information_imo,remittance_creditor_reference,remittance_creditor_reference_imo,remittance_creditor_reference_issuer,remittance_referred_issuer,instructing_agent_bic_bic6,instructing_agent_bic_iso2,instructed_agent_bic_bic6,instructed_agent_bic_iso2,charges_information_party_bic_bic6,charges_information_party_bic_iso2                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      |

  @ignore
    @20-58
    @P2
    @WLM
    @Screens
    @Visibility
    @Functional
    @Positive
    @EBE000320-1629
    @EBE000320-2713Regression
  Scenario Outline: 20-58 Verify that Complete SEPA Message section contains a message in XML format on WLM SEPA Alert Details screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value         |
      | Created Between (From) | 01/01/2000    |
      | Type/Sub-Type          | WLM           |
      | Source                 | Real Time     |
      | Data Source            | SWIFT_MX      |
      | Active/Inactive        | Active        |
      | Message ID             | %<Message ID> |
    And I open the first alert from the search results list on All Alerts screen
    Then I assert that I can see "Complete SWIFT Message" tab on Alert Details screen
    When I click on tab with label: "Complete SWIFT Message"
    Then I assert that "Document xmlns" is visible in Complete SEPA Message section on WLM SEPA Alert Details screen
    And I am on Main Menu
    And I log out

    @EBE000320-1629
    @EBE000320-2713Regression
    @EBE000320-3009Regression
    Examples:
      | Message ID                        |
      | 570-CrdtrAgntBIC-tss_loc_n_iso#p4 |

    @EBE000320-3009
    Examples:
      | Message ID         |
      | EBE000320-2981#001 |
      | EBE000320-2981#002 |
      | EBE000320-2981#003 |
      | EBE000320-2981#004 |
      | EBE000320-2981#005 |
      | EBE000320-2981#007 |
      | EBE000320-2981#008 |
      | EBE000320-2981#009 |
      | EBE000320-2981#010 |
      | EBE000320-2981#011 |
      | EBE000320-2981#013 |
      | EBE000320-2981#014 |
      | EBE000320-2981#015 |
      | EBE000320-2981#016 |
      | EBE000320-2981#017 |
      | EBE000320-2981#019 |
      | EBE000320-2981#020 |
      | EBE000320-2981#021 |
      | EBE000320-2981#022 |
      | EBE000320-2981#023 |
      | EBE000320-2981#025 |
      | EBE000320-2981#026 |
      | EBE000320-2981#027 |
      | EBE000320-2981#028 |
      | EBE000320-2981#029 |
      | EBE000320-2981#031 |
      | EBE000320-2981#032 |
      | EBE000320-2981#033 |
      | EBE000320-2981#034 |
      | EBE000320-2981#035 |
      | EBE000320-3009#001 |
      | EBE000320-3009#002 |

  @ignore
  @20-59
  @P2
  @WLM
  @Screens
  @Visibility
  @Functional
  @Positive
  @EBE000320-1629
  Scenario: 20-59 Verify that Outcome section contains necessary elements on WLM SEPA Alert Details screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2000 |
      | Type/Sub-Type          | WLM        |
      | Source                 | Real Time  |
      | Data Source            | SWIFT_MX   |
      | Active/Inactive        | Active     |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that "Outcome" section is present on Alert Details screen
    And I assert that Outcome section contains following buttons on WLM SEPA Alert Details screen
      | Cancel |
      | Save   |
    And I assert that Outcome section contains "1" dropdown on WLM SEPA Alert Details screen
    And I assert that Outcome section contains "1" text area on WLM SEPA Alert Details screen
    And I am on Main Menu
    And I log out

  @ignore
    @20-60
    @P2
    @WLM
    @Screens
    @Visibility
    @Functional
    @Positive
  Scenario Outline: 20-60 Verify that bottom Key Actions section contains the same elements as primary Key Actions section on WLM SEPA Alert Details screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value             |
      | Created Between (From) | 01/01/2000        |
      | Type/Sub-Type          | WLM               |
      | Source                 | <Source>          |
      | Data Source            | SWIFT_MX          |
      | Active/Inactive        | <Active/Inactive> |
      | Status                 | <Status>          |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that 'Parsed Fields' section is displayed by default on WLM SEPA Alert Details screen
    And I assert that bottom Key Actions section is the same as primary Key Actions section on WLM SEPA Alert Details screen
    And I am on Main Menu
    And I log out

    @EBE000320-1629
    @EBE000320-2713
    Examples:
      | Active/Inactive | Status                  | Source    |
      | Active          | L1 New                  | Real Time |
      | Active          | L1 Review Requested     | Real Time |
      | Active          | L2 Pending              | Real Time |
      | Active          | L2 Awaiting Information | Real Time |
      | Active          | L2 Information Received | Real Time |
      | Active          | L2 Review Requested     | Real Time |
      | Active          | L3 Pending              | Real Time |
      | Active          | L3 Review Requested     | Real Time |
      | Active          | L3 Awaiting Information | Real Time |
      | Active          | L3 Information Received | Real Time |
      | Active          | L3 Awaiting Advice      | Real Time |
      | Active          | L3 Advice Received      | Real Time |
      | Inactive        | L1 Released             | Real Time |
      | Inactive        | L2 Released             | Real Time |
      | Inactive        | L3 Released             | Real Time |
      | Inactive        | L3 Cancelled            | Real Time |
      | Inactive        | L3 Frozen               | Real Time |
      | Inactive        | L3 Seized               | Real Time |

  @ignore
    @20-61
    @P2
    @WLM
    @Permissions
    @Functional
    @Positive
    @CPL
  Scenario Outline: 20-61 Verify that logged user with <User Role> role can add alert to CPL via workflow action on alert in <Status Before> status on WLM SEPA Alert Details screen
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "<View>"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value           |
      | Created Between (From) | 01/01/2000      |
      | Data Source            | SWIFT_MX        |
      | Active/Inactive        | Active          |
      | Status                 | <Status Before> |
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
    And I log into NetReveal as "CPL Administrator Role"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->CPL Requests"
    And I search for requests with "New" status on CPL Requests screen
    And I filter results by "Comment" column with "<Comment>" value
    Then I assert that I see at least one request in Selected Requests table on CPL Requests screen
    When I open request in the "1" row on by clicking on its ID on CPL Requests screen
    Then I assert that 'VALID_TO_DATE' value equals today's date plus "90" days on Cancelled Payment List Entry screen
    When I clear value of "VALID_TO_DATE" field on Cancelled Payment List Entry screen
    Then I assert that "VALID_TO_DATE" field is empty on Cancelled Payment List Entry screen
    When I perform "Add" key action on Cancelled Payment List Entry screen
    Then I assert that I see an error or warning message
    And I assert that 'VALID_TO_DATE' value equals today's date plus "90" days on Cancelled Payment List Entry screen
    When I perform "Add" key action on Cancelled Payment List Entry screen
    Then I assert that I do not see any error or warning message
    And I am on Main Menu
    And I log out

    @EBE000320-2288
    Examples:
      | User Role                          | View                         | Outcome | Action | Status Before           | Comment                        |
      | L3 TSS Sanction Investigator group | Watch List Manager Sanctions | Cancel  | Cancel | L3 Pending              | L3 Review Requested Cancel     |
      | L3 TSS Sanction Investigator group | Watch List Manager Sanctions | Cancel  | Cancel | L3 Review Requested     | L3 Review Requested Cancel     |
      | L3 TSS Sanction Investigator group | Watch List Manager Sanctions | Cancel  | Cancel | L3 Awaiting Information | L3 Awaiting Information Cancel |
      | L3 TSS Sanction Investigator group | Watch List Manager Sanctions | Cancel  | Cancel | L3 Information Received | L3 Information Received Cancel |
      | L3 TSS Sanction Investigator group | Watch List Manager Sanctions | Cancel  | Cancel | L3 Advice Received      | L3 Advice Received Cancel      |
      | L3 TSS Sanction Investigator group | Watch List Manager Sanctions | Freeze  | Cancel | L3 Pending              | L3 Review Requested Cancel     |
      | L3 TSS Sanction Investigator group | Watch List Manager Sanctions | Freeze  | Freeze | L3 Review Requested     | L3 Review Requested Freeze     |
      | L3 TSS Sanction Investigator group | Watch List Manager Sanctions | Freeze  | Freeze | L3 Awaiting Information | L3 Awaiting Information Freeze |
      | L3 TSS Sanction Investigator group | Watch List Manager Sanctions | Freeze  | Freeze | L3 Information Received | L3 Information Received Freeze |
      | L3 TSS Sanction Investigator group | Watch List Manager Sanctions | Freeze  | Freeze | L3 Advice Received      | L3 Advice Received Freeze      |

    @EBE000320-2288
    @EBE000320-2873Regression
    @EBE000320-3016
    @EBE000320-3016Regression
    @EBE000320-2875Regression
    Examples:
      | User Role                          | View                         | Outcome | Action | Status Before | Comment           |
      | L3 TSS Sanction Investigator group | Watch List Manager Sanctions | Cancel  | Cancel | L3 Pending    | L3 Pending Cancel |

  @ignore
    @20-62
    @P2
    @WLM
    @Screens
    @Functional
    @Positive
    @EBE000320-2288
    @CPL
  Scenario Outline: 20-62 Verify that Originally blocked payment section is displayed properly for CPL alerts on WLM SEPA Alert Details screen
    Given I have file "<Request message>" available in SVN
    When I log into NetReveal as "L3 TSS Sanction Investigator group"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Add Payment to CPL"
    And I insert request message from SVN "<Request message>" file into message box on Add Payment to CPL screen
    And I insert "<Requestor's comment>" into comment box on Add Payment to CPL screen
    And I click on "Submit" button on Add Payment to CPL screen
    Then I assert that I do not see any error or warning message
    When I am on Main Menu
    And I log out
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->CPL Requests"
    And I search for requests with "New" status on CPL Requests screen
    And I filter results by "Comment" column with "<Requestor's comment>" value
    Then I assert that I see at least one request in Selected Requests table on CPL Requests screen
    When I sort by column: "Last Updated" in "DESC" order
    And I open request in the "1" row on by clicking on its ID on CPL Requests screen
    And I perform "Add" key action on Cancelled Payment List Entry screen
    Then I assert that I do not see any error or warning message
    When I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Standard Lists"
    And I open list "Cancelled Payments list" on Standard List Manager screen
    And I rebuild all indexes on Standard Lists Manager screen
    Then I assert that I do not see any error or warning message
    When I am on Main Menu
    And I open menu item: "Watchlist Manager->Single Lookup"
    And I change Data Source to "SWIFT_MX" on Single Lookup screen
    And I provide following values to Datasource fields section on Single Lookup screen
      | creditor_account | <IBAN> |
      | debtor_account   | <IBAN> |
    And I process values with storing alerts on Single Lookup screen
    Then I assert that I do not see any error or warning message
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "<View>"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2000 |
      | Type/Sub-Type          | WLM        |
      | Active/Inactive        | Active     |
      | Status                 | L1 New     |
    And I filter results by "Detection Check" column with "cpl" value
    And I sort by column: "Alert Identifier" in "DESC" order
    Then I assert that I see at least one alert in Matching Alerts section on All Alerts screen
    When I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that "Watch Record Information Entry" section is not present on Alert Details screen
    And I assert that "Originally blocked payment" section is present on Alert Details screen
    And I assert that Originally blocked payment section contains "<Requestor's comment>" comment on WLM SEPA Alert Details screen
    And I assert that Originally blocked payment section contains parsed message on WLM SEPA Alert Details screen
      | account_in XXXASDASDFG                        |
      | account_out XXXASDASDFG                       |
      | agent_bic_in DEUTDEF0                         |
      | agent_bic_out NDEANOKKVPU                     |
      | amount 40                                     |
      | beneficiary_account XXXASDASDFG               |
      | beneficiary_address_line Jana Nowaka          |
      | beneficiary_address_line_l1 Jurek Odbieracz   |
      | beneficiary_address_line_l2 Jana Nowaka       |
      | beneficiary_agent_bic NDEANOKKVPU             |
      | beneficiary_agent_bic_bic6 NDEANO             |
      | beneficiary_agent_bic_iso2 NO                 |
      | beneficiary_name Jurek Odbieracz              |
      | creditor_account XXXASDASDFG                  |
      | creditor_address_line Jana Nowaka             |
      | creditor_address_line_l1 Jurek Odbieracz      |
      | creditor_address_line_l2 Jana Nowaka          |
      | creditor_agent_bic NDEANOKKVPU                |
      | creditor_agent_bic_bic6 NDEANO                |
      | creditor_agent_bic_iso2 NO                    |
      | creditor_country CU                           |
      | creditor_name Jurek Odbieracz                 |
      | currency EUR                                  |
      | debtor_account XXXASDASDFG                    |
      | debtor_address_line Jerzy Wysylacz            |
      | debtor_address_line_l1 8139 GOOD STREET       |
      | debtor_address_line_l2 Jerzy Wysylacz         |
      | debtor_agent_bic DEUTDEF0                     |
      | debtor_agent_bic_bic6 DEUTDE                  |
      | debtor_agent_bic_iso2 DE                      |
      | debtor_country CU                             |
      | debtor_name Jerzy Wysylacz                    |
      | direction I                                   |
      | interbank_settlement_amount_currency EUR      |
      | message_identification autoTest_cplAlert02    |
      | mti pacs.008.001.01                           |
      | ordering_account XXXASDASDFG                  |
      | ordering_address_line Jerzy Wysylacz          |
      | ordering_address_line_l1 8139 GOOD STREET     |
      | ordering_address_line_l2 Jerzy Wysylacz       |
      | ordering_agent_bic DEUTDEF0                   |
      | ordering_agent_bic_bic6 DEUTDE                |
      | ordering_agent_bic_iso2 DE                    |
      | ordering_name Jerzy Wysylacz                  |
      | organisation_in NDEANOKKVPU                   |
      | organisation_in_bic6 NDEANO                   |
      | organisation_in_iso2 NO                       |
      | organisation_out DEUTDEF0                     |
      | organisation_out_bic6 DEUTDE                  |
      | organisation_out_iso2 DE                      |
      | receiver_bic NDEANOKKVPU                      |
      | remittance_information_unstructured Jan Nowak |
      | sender_bic DEUTDEF0                           |
      | total_settlement_amount_currency E...         |
    And I am on Main Menu
    And I log out

    Examples:
      | Request message             | Requestor's comment | View               | IBAN        |
      | cplReqestsTestMessage02.xml | autoTest_cplAlert02 | Watch List Manager | XXXASDASDFG |

  @ignore
    @20-88
    @P2
    @WLM
    @Sepa
  Scenario Outline: 20-88 Verify that values in message details tab are correctly displayed in the respective fields on Alert Details screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I sort by column: "Alert Identifier" in "DESC" order
    And I provide and submit a search criteria on All Alerts screen:
      | field         | value                  |
      | Alert Source  | Real Time              |
      | Type/Sub-Type | Filtering Transactions |
      | Message ID    | <Msg Id>               |
    Then I assert that all matching alerts have "<Msg Id>" as message id on All Alerts screen
    When I open the first alert from the search results list on All Alerts screen
    Then I assert that I can see following data message details tab on SEPA Alert Details screen:
      | Receiver BIC   | Sender BIC   | MT   | Value Date   | Amount   | Currency   | I/O   |
      | <Receiver BIC> | <Sender BIC> | <MT> | <Value Date> | <Amount> | <Currency> | <I/O> |
    When I click on tab with label: "Alert Details"
    Then I assert that that message id is equal to "<Msg Id>" in Alert Details tab on SEPA Alert Details screen
    And I am on Main Menu
    And I log out

    @EBE000320-2431
    Examples:
      | Msg Id                | Receiver BIC | Sender BIC  | MT                | Value Date | Amount  | Currency | I/O |
      | EBE000320-2431#001#p3 | RECEGBXXXXX  | AAAAGBXXXXX | FIToFICstmrCdtTrf | 10/09/2020 | 100,000 | EUR      | O   |
      | EBE000320-2431#002#p4 | RECEGBXXXXX  | AAAAGBXXXXX | PmtRtr            | 10/09/2020 | 10,000  | EUR      | O   |
      | EBE000320-2431#003#p8 | RECEGBXXXXX  | AAAAGBXXXXX | FIToFICstmrCdtTrf | 10/09/2020 | 100,000 | EUR      | O   |
      | EBE000320-2431#004#p3 | AAAAGBXXXXX  | SENDGBXXXXX | FIToFICstmrCdtTrf | 10/09/2020 | 100,000 | EUR      | I   |
      | EBE000320-2431#005#p4 | AAAAGBXXXXX  | SENDGBXXXXX | PmtRtr            | 10/09/2020 | 10,000  | EUR      | I   |
      | EBE000320-2431#006#p8 | AAAAGBXXXXX  | SENDGBXXXXX | FIToFICstmrCdtTrf | 10/09/2020 | 100,000 | EUR      | I   |

  @ignore
    @20-89
    @P2
    @WLM
    @Sepa
    @Screens
    @Positive
    @EBE000320-2547
  Scenario Outline: 20-89 Verify that Pacs.008 Cross Border Outbound Message containing sanctioned data generate separate matches
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I sort by column: "Alert Identifier" in "DESC" order
    And I provide and submit a search criteria on All Alerts screen:
      | field         | value                  |
      | Alert Source  | Real Time              |
      | Type/Sub-Type | Filtering Transactions |
      | Message ID    | <Msg Id>               |
    And I open the first alert from the search results list on All Alerts screen
    And I open the "All Matches" tab on the WLM SEPA RT Alert Details screen
    Then I assert that in "Check Name" column I can see "<Check name>" values in All Matches tab on the WLM SEPA RT Alert Details screen
    And I assert that in "Match Data" column I can see "<Match data>" values in All Matches tab on the WLM SEPA RT Alert Details screen
    And I am on Main Menu
    And I log out

    Examples:
      | Msg Id     | Check name                                                                                                                                                                                                                | Match data                                                                                                                                                                                                                                                                                                                                 |
      | TEST2547#1 | Remittance Information Unstructured against Global Sanctions Ship MMSI, Remittance Information Unstructured against Global Sanctions Ship MMSI, Remittance Information Unstructured against Global Sanctions Aircraft MSN | remittance_information_unstructured = 209511000abcd 215000818abcd Concatenated Free Text Match >= 95% 215000818, remittance_information_unstructured = 209511000abcd 215000818abcd Concatenated Free Text Match >= 95% 209511000, remittance_information_unstructured = 209511000abcd 215000818abcd Concatenated Free Text Match >= 95% 20 |

  @20-93
    @ignore
    @P3
    @Functional
    @Positive
    @AML
    @Screens
    @Visibility
  Scenario Outline: 20-93 Verify that the "<Section>" section is present on the <Alert Source> AML Alert Details screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value          |
      | Created Between (From) | 01/01/2018     |
      | Type/Sub-Type          | AML            |
      | Alert Source           | <Alert Source> |
      | Active/Inactive        | Active         |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "<Screen ID>"
    And I assert that "<Section>" section is present on Alert Details screen
    And I am on Main Menu
    And I log out

    @EBE000320-3010
    Examples:
      | Section               | Alert Source | Screen ID                     |
      | Historical AML Alerts | SM           | AMLNORD__iAlertDetails_SM_v45 |
      | Historical AML Alerts | MANUAL       | AML__iAlertDetails_Manual_v32 |

  @20-94
    @ignore
    @P3
    @Functional
    @Positive
    @AML
    @Screens
    @Visibility
    @EBE000320-3010
  Scenario Outline: 20-94 Verify that only required columns are present in the Historical AML Alerts section on the <Alert Source> AML Alert Details screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value          |
      | Created Between (From) | 01/01/2018     |
      | Type/Sub-Type          | AML            |
      | Alert Source           | <Alert Source> |
      | Active/Inactive        | Active         |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "<Screen ID>"
    And I assert that only the following columns are present in the Historical AML Alerts table on the AML Alert Details screen:
      | Alert Identifier |
      | Description      |
      | Age in days      |
      | Priority         |
      | Status           |
      | Case ID          |
      | Case Name        |
      | Comment          |
    And I am on Main Menu
    And I log out

    Examples:
      | Alert Source | Screen ID                     |
      | SM           | AMLNORD__iAlertDetails_SM_v45 |
      | MANUAL       | AML__iAlertDetails_Manual_v32 |

  @ignore
    @20-95
    @P2
    @WLM
    @Sepa
    @EBE000320-3252
  Scenario Outline: 20-95 Verify that audit log doesn't contains <cm> tags
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I sort by column: "Alert Identifier" in "DESC" order
    And I provide and submit a search criteria on All Alerts screen:
      | field         | value                  |
      | Alert Source  | Real Time              |
      | Type/Sub-Type | Filtering Transactions |
      | Message ID    | %<Message ID>          |
    And I open the first alert from the search results list on All Alerts screen
    And I open the "Audit Log" tab on the WLM SEPA RT Alert Details screen
    Then I assert that none of the comments contain "<cm>" on WLM SEPA RT Alert Details screen
    And I assert that none of the comments contain "</cm>" on WLM SEPA RT Alert Details screen
    And I am on Main Menu
    And I log out

    Examples:
      | Message ID            |
      | EBE000320-2511#001#p3 |
      | EBE000320-2511#002#p3 |
      | EBE000320-2511#003#p4 |
      | EBE000320-2511#004#p4 |
      | EBE000320-2511#005#p4 |
      | EBE000320-2511#006#p8 |
      | EBE000320-2511#007#p8 |
      | EBE000320-2511#008#p8 |
      | EBE000320-2511#009#p4 |
      | EBE000320-2511#010#p4 |
      | EBE000320-2511#011#p4 |
      | EBE000320-2511#012#p4 |
      | EBE000320-2511#013#p8 |
      | EBE000320-2511#014#p4 |
      | EBE000320-2511#015#p3 |

  @20-96
    @ignore
    @P3
    @Functional
    @Positive
    @AML
    @Screens
    @Visibility
  Scenario Outline: 20-96 Verify that correct alert values are present in the Historical AML Alerts section on the <Alert Source> AML Alert Details screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field    | value      |
      | Alert ID | <Alert ID> |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "<Screen ID>"
    And I assert that correct alert values are present in the Historical AML Alerts table on the AML Alert Details screen:
      | Alert Identifier   | Description   | Age in days   | Priority   | Status   | Case ID   | Case Name   | Comment   |
      | <Alert Identifier> | <Description> | <Age In Days> | <Priority> | <Status> | <Case ID> | <Case Name> | <Comment> |
    And I am on Main Menu
    And I log out

    @EBE000320-3010
    Examples:
      | Alert ID       | Alert Source | Screen ID                     | Alert Identifier | Description      | Age In Days | Priority | Status | Case ID    | Case Name           | Comment                                |
      | A2021021922340 | SM           | AMLNORD__iAlertDetails_SM_v45 | A2102139944      | Historical alert | 0           | Medium   | Linked | C210201456 | Historical case 123 | Copying Entity Link from Alert to Case |
      | A2102022363    | MANUAL       | AML__iAlertDetails_Manual_v32 | A2102139944      | Historical alert | 0           | Medium   | Linked | C210201456 | Historical case 123 | Copying Entity Link from Alert to Case |

  @20-97
    @ignore
    @Functional
    @Negative
    @AML
    @BasePlat
    @Permissions
    @Visibility
    @ActionUnavailable
  Scenario Outline: 20-97 Verify that the "<User>" user cannot see the "<Action>" action button under the "<Tab>" tab on the <Alert Source> AML Alert Details screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value          |
      | Created Between (From) | 01/01/2018     |
      | Type/Sub-Type          | AML            |
      | Alert Source           | <Alert Source> |
      | Active/Inactive        | Active         |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I click on tab with label: "<Tab>"
    Then I assert that I cannot see the "<Action>" action button on the AML Alert Details screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            | Alert Source | Tab                       | Action                                               |
      | AML Read-Only Nordea Bank group | MANUAL       | Notes                     | Add Note to Alert                                    |
      | AML Read-Only Nordea Bank group | MANUAL       | AML Alerts                | Send notification                                    |
      | AML Read-Only Nordea Bank group | MANUAL       | AML Alerts                | Send Email                                           |
      | AML Read-Only Nordea Bank group | MANUAL       | AML Alerts                | Create new task and associate with selected alert(s) |
      | AML Read-Only Nordea Bank group | MANUAL       | AML Alerts                | Link alert(s) to a new case                          |
      | AML Read-Only Nordea Bank group | MANUAL       | AML Alerts                | Link selected alert(s) to the current case           |
      | AML Read-Only Nordea Bank group | MANUAL       | AML Alerts                | Link alert(s) to an existing case                    |
      | AML Read-Only Nordea Bank group | MANUAL       | AML Alerts                | Assign                                               |
      | AML Read-Only Nordea Bank group | MANUAL       | AML Alerts                | Key Actions                                          |
      | AML Read-Only Nordea Bank group | SM           | Subject Details           | Add Note                                             |
      | AML Read-Only Nordea Bank group | SM           | Customer Accounts         | Link selected account(s) to the current case         |
      | AML Read-Only Nordea Bank group | SM           | Customer Accounts         | Link selected account(s) to the current alert        |
      | AML Read-Only Nordea Bank group | SM           | Contributing Transactions | Create a new case on selected Transaction(s)         |
      | AML Read-Only Nordea Bank group | SM           | Contributing Transactions | Link selected Transaction(s) to the current case     |
      | AML Read-Only Nordea Bank group | SM           | Contributing Transactions | Link selected Transaction(s) to an existing case     |
      | AML Read-Only Nordea Bank group | SM           | Contributing Transactions | Create a new alert on selected Transaction(s)        |
      | AML Read-Only Nordea Bank group | SM           | Contributing Transactions | Link transaction(s) to current alert                 |
      | AML Read-Only Nordea Bank group | SM           | Notes                     | Add Note to Alert                                    |
      | AML Read-Only Nordea Bank group | SM           | AML Alerts                | Send notification                                    |
      | AML Read-Only Nordea Bank group | SM           | AML Alerts                | Send Email                                           |
      | AML Read-Only Nordea Bank group | SM           | AML Alerts                | Create new task and associate with selected alert(s) |
      | AML Read-Only Nordea Bank group | SM           | AML Alerts                | Link alert(s) to a new case                          |
      | AML Read-Only Nordea Bank group | SM           | AML Alerts                | Link selected alert(s) to the current case           |
      | AML Read-Only Nordea Bank group | SM           | AML Alerts                | Link alert(s) to an existing case                    |
      | AML Read-Only Nordea Bank group | SM           | AML Alerts                | Assign                                               |
      | AML Read-Only Nordea Bank group | SM           | AML Alerts                | Key Actions                                          |
      | AML Read-Only Nordea Bank group | SM           | Cross Filter View         | Create a new case on selected Transaction(s)         |
      | AML Read-Only Nordea Bank group | SM           | Cross Filter View         | Link selected Transaction(s) to the current case     |
      | AML Read-Only Nordea Bank group | SM           | Cross Filter View         | Link selected Transaction(s) to an existing case     |
      | AML Read-Only Nordea Bank group | SM           | Cross Filter View         | Create a new alert on selected Transaction(s)        |
      | AML Read-Only Nordea Bank group | SM           | Cross Filter View         | Link transaction(s) to current alert                 |
      | AML Read-Only Nordea Bank group | SM           | List View                 | Create a new case on selected Transaction(s)         |
      | AML Read-Only Nordea Bank group | SM           | List View                 | Link selected Transaction(s) to the current case     |
      | AML Read-Only Nordea Bank group | SM           | List View                 | Link selected Transaction(s) to an existing case     |
      | AML Read-Only Nordea Bank group | SM           | List View                 | Create a new alert on selected Transaction(s)        |

  @20-98
    @ignore
    @Functional
    @Negative
    @AML
    @BasePlat
    @Permissions
    @Visibility
    @AddNoteAction
    @ActionUnavailable
  Scenario Outline: 20-98 Verify that the "<User>" user cannot perform the "Add Note" action under the "AML Alerts" tab on the <Alert Source> AML Alert Details screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field    | value      |
      | Alert ID | <Alert ID> |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I click on tab with label: "AML Alerts"
    And I select the first alert under the AML Alerts tab on the AML Alert Details screen
    And I click button with description: "Add note"
    Then I assert that I cannot see the Save button in the Add Note pop-up window on the AML Alert Details screen
    And I click on the Cancel button in the Add Note pop-up window on the AML Alert Details screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            | Alert ID       | Alert Source |
      | AML Read-Only Nordea Bank group | A2021042726923 | SM           |
      | AML Read-Only Nordea Bank group | A2104026930    | MANUAL       |

  @20-99
    @ignore
    @Functional
    @Negative
    @AML
    @BasePlat
    @Permissions
    @Visibility
    @SaveAction
    @ActionUnavailable
  Scenario Outline: 20-99 Verify that the "<User>" user cannot save alert's details under the "Alert Management" tab on the SM AML Alert Details screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Type/Sub-Type          | AML        |
      | Alert Source           | SM         |
      | Active/Inactive        | Active     |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I click on tab with label: "Alert Management"
    Then I assert that I cannot save the alert's details on the SM AML Alert Details screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            |
      | AML Read-Only Nordea Bank group |

  @20-100
    @ignore
    @Functional
    @Negative
    @AML
    @BasePlat
    @Permissions
    @Visibility
    @FalsePositiveAction
    @ActionUnavailable
  Scenario Outline: 20-100 Verify that the "<User>" user cannot perform the "False Positive" action on the SM AML Alert Details screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Type/Sub-Type          | AML        |
      | Alert Source           | SM         |
      | Active/Inactive        | Active     |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I select the first match in the Alert Detection table on the SM AML Alert Details screen
    And I click button with label: "False Positive"
    Then I assert that I cannot see the Save button in the False Positive pop-up window on the SM AML Alert Details screen
    And I click on the Cancel button in the False Positive pop-up window on the SM AML Alert Details screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            |
      | AML Read-Only Nordea Bank group |

  @20-101
    @ignore
    @Functional
    @Negative
    @AML
    @BasePlat
    @Permissions
    @Visibility
    @SaveAction
    @ActionUnavailable
  Scenario Outline: 20-101 Verify that the "<User>" user cannot save a comment in the "Invest. Comment" section on the SM AML Alert Details screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Generic"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value      |
      | Created Between (From) | 01/01/2018 |
      | Type/Sub-Type          | AML        |
      | Alert Source           | SM         |
      | Active/Inactive        | Active     |
    And I open the first not locked alert from the search results list on All Alerts screen
    Then I assert that I cannot see the Save button in the Invest Comment section on the SM AML Alert Details screen
    And I am on Main Menu
    And I log out

    @P3
    @EBE000320-3737
    Examples:
      | User                            |
      | AML Read-Only Nordea Bank group |

  @ignore
    @P2
    @WLM
    @Sepa
    @Positive
    @MatchHighlight
    @20-114
  Scenario Outline: Verify that match is highlighted in parsed fields section on Alert Details SEPA Batch screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Alert ID               | WSR%                   |
      | Created Between (From) | 01/01/2018             |
      | Alert Source           | Batch                  |
      | Type/Sub-Type          | Filtering Transactions |
      | Data Source            | <Data Source>          |
      | Message ID             | %<Message ID>          |
    And I sort results by "Age in Days" "ascending" on All Alerts screen
    And I open the first alert from the search results list on All Alerts screen
    Then I assert that I see following highlighted matches in parsed fields section on Alert Details SEPA screen:
      | <Highlighted Matches> |
    And I am on Main Menu
    And I log out

    # Before executing below test cases, you need to process all batch files from Project Share file:
    # Quality Assurance > Test Data > SEPA > EBE000320-3946 FT_05 TSS SEPA R1 Highlighting issue in Mandatory Parsed fields > messages for highlighting EBE000320-3946.zip

    @EBE000320-4032
    @EBE000320-4032_BB
    Examples:
      | Data Source | Message ID          | Highlighted Matches                                                                                                                                                                                                                                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2548#01#1 | charges_information_party_bic_iso2=KP,remittance_invoicee_bicorbei_iso2=KP,header_instructing_agent_bic_iso2=KP,ultimate_debtor_bicorbei_iso2=KP,header_instructed_agent_bic_iso2=KP,debtor_bicorbei_iso2=KP,creditor_bicorbei_iso2=KP,ultimate_creditor_bicorbei_iso2=KP,remittance_invoicer_bicorbei_iso2=KP,instructing_agent_bic_iso2=KP,instructed_agent_bic_iso2=KP |

    @EBE000320-4032
    @EBE000320-4032_BB
    Examples:
      | Data Source | Message ID                               | Highlighted Matches                                         |
      | SWIFT_MX    | EBE000320-2625#p3#Concatenated_local#005 | remittance_information_unstructured=91917739900001          |
      | SWIFT_MX    | EBE000320-2625#p3#Concatenated_local#023 | remittance_information_unstructured=919177300000009900001   |
      | SWIFT_MX    | EBE000320-2625#p3#blank_space_global#012 | remittance_information_unstructured=7406784 9010723 9165786 |

    @EBE000320-4032
    @EBE000320-4032_BB
    Examples:
      | Data Source | Message ID         | Highlighted Matches                                                                                                                                                                                                                                                      |
      | SWIFT_MX    | EBE000320-2981#001 | creditor_account=1111000624184,creditor_name=ABC Investment & Services Company,debtor_address_line=ABC Investment & Services Company,debtor_name=Robert ' Gabriel < Mugabe,ultimate_creditor_name=Robert & Gabriel < Mugabe,ultimate_debtor_name=Robert 'Gabriel' Mugabe |
      | SWIFT_MX    | EBE000320-2981#002 | creditor_account=1111000624184,creditor_name=ABC Investment < Services Company,debtor_address_line=ABC Investment < Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#003 | creditor_account=1111000624184,creditor_name=ABC Investment > Services Company,debtor_address_line=ABC Investment > Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#004 | creditor_account=1111000624184,creditor_name=ABC Investment ' Services Company,debtor_address_line=ABC Investment ' Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#005 | creditor_account=1111000624184,creditor_name=ABC Investment " Services Company,debtor_address_line=ABC Investment " Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#007 | debtor_account=1111000624184,creditor_name=ABC Investment & Services Company,debtor_address_line=ABC Investment & Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#008 | debtor_account=1111000624184,creditor_name=ABC Investment < Services Company,debtor_address_line=ABC Investment < Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#009 | debtor_account=1111000624184,creditor_name=ABC Investment > Services Company,debtor_address_line=ABC Investment > Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#010 | debtor_account=1111000624184,creditor_name=ABC Investment ' Services Company,debtor_address_line=ABC Investment ' Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#011 | debtor_account=1111000624184,creditor_name=ABC Investment " Services Company,debtor_address_line=ABC Investment " Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#013 | creditor_account=1111000624184,creditor_name=ABC Investment & Services Company,debtor_address_line=ABC Investment & Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#014 | creditor_account=1111000624184,creditor_name=ABC Investment < Services Company,debtor_address_line=ABC Investment < Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#015 | creditor_account=1111000624184,creditor_name=ABC Investment > Services Company,debtor_address_line=ABC Investment > Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#016 | creditor_account=1111000624184,creditor_name=ABC Investment ' Services Company,debtor_address_line=ABC Investment ' Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#017 | creditor_account=1111000624184,creditor_name=ABC Investment " Services Company,debtor_address_line=ABC Investment " Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#019 | debtor_account=1111000624184,creditor_name=ABC Investment & Services Company,debtor_address_line=ABC Investment & Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#020 | debtor_account=1111000624184,creditor_name=ABC Investment < Services Company,debtor_address_line=ABC Investment < Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#021 | debtor_account=1111000624184,creditor_name=ABC Investment > Services Company,debtor_address_line=ABC Investment > Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#022 | debtor_account=1111000624184,creditor_name=ABC Investment ' Services Company,debtor_address_line=ABC Investment ' Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#023 | debtor_account=1111000624184,creditor_name=ABC Investment " Services Company,debtor_address_line=ABC Investment " Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#025 | debtor_account=1111000624184,creditor_name=ABC Investment & Services Company,debtor_address_line=ABC Investment & Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#026 | debtor_account=1111000624184,creditor_name=ABC Investment < Services Company,debtor_address_line=ABC Investment < Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#027 | debtor_account=1111000624184,creditor_name=ABC Investment > Services Company,debtor_address_line=ABC Investment > Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#028 | debtor_account=1111000624184,creditor_name=ABC Investment ' Services Company,debtor_address_line=ABC Investment ' Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#029 | debtor_account=1111000624184,creditor_name=ABC Investment " Services Company,debtor_address_line=ABC Investment " Services Company                                                                                                                                       |
      | SWIFT_MX    | EBE000320-2981#031 | creditor_account=1111000624184,creditor_name=ABC Investment & Services Company,debtor_address_line=ABC Investment & Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#032 | creditor_account=1111000624184,creditor_name=ABC Investment < Services Company,debtor_address_line=ABC Investment < Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#033 | creditor_account=1111000624184,creditor_name=ABC Investment > Services Company,debtor_address_line=ABC Investment > Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#034 | creditor_account=1111000624184,creditor_name=ABC Investment ' Services Company,debtor_address_line=ABC Investment ' Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2981#035 | creditor_account=1111000624184,creditor_name=ABC Investment " Services Company,debtor_address_line=ABC Investment " Services Company                                                                                                                                     |
      | SWIFT_MX    | EBE000320-3009#001 | creditor_account=1111000624184,creditor_name=ABC Investment " Services Company,debtor_address_line=ABC Investment & Services Company,ultimate_debtor_name=Robert 'Gabriel' Mugabe,ultimate_creditor_name=Robert & Gabriel < Mugabe                                       |
      | SWIFT_MX    | EBE000320-3009#002 | creditor_account=1111000624184,creditor_name=ABC Investment & Services Company,debtor_address_line=ABC Investment & Services Company,ultimate_debtor_name=Robert 'Gabriel' Mugabe,ultimate_creditor_name=Robert & Gabriel < Mugabe                                       |

    @EBE000320-4032
    @EBE000320-4032_BB
    Examples:
      | Data Source | Message ID         | Highlighted Matches                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    |
      | SWIFT_MX    | EBE000320-2995#002 | header_instructing_agent_bic_bic6=CFACUY,header_instructed_agent_bic_bic6=CFACUY,header_settlement_account=1111000846627,remittance_invoicee_name=Robert & Gabriel & Mugabe,remittance_invoicee_address_line=Grupo Falcon S.A,remittance_invoicee_town_name=Isfahan,remittance_invoicee_country=CU,remittance_invoicee_country_of_residence=CU,remittance_invoicee_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicee_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicee_bicorbei_bic6=CFACUY,ultimate_debtor_name=SA UK,ultimate_debtor_address_line=teststs Bandar-Lengeh 2teststs,ultimate_debtor_town_name=Isfahan,ultimate_debtor_country=CU,ultimate_debtor_country_of_residence=CU,ultimate_debtor_organization_issuer=CU Cuba,ultimate_debtor_private_issuer=CU Cuba,ultimate_debtor_contact_details_name=SA UK,ultimate_debtor_bicorbei_bic6=CFACUY,debtor_account=1111000846627,debtor_name=ROBERT XX MUGABE,debtor_address_line=Robert & Gabriel & Mugabe,debtor_town_name=Isfahan,debtor_country=CU,debtor_country_of_residence=CU,debtor_organization_issuer=CU Cuba,debtor_private_issuer=CU Cuba,debtor_contact_details_name=ROBERT XX MUGABE,debtor_bicorbei_bic6=CFACUY,debtor_agent_bic_bic6=CFACUY,creditor_agent_bic_bic6=CFACUY,creditor_bicorbei_bic6=CFACUY,creditor_account=1111000846627,creditor_name=ROBERT XX MUGABE,creditor_address_line=teststs Bandar-Lengeh teststs2,creditor_town_name=Isfahan,creditor_country=CU,creditor_country_of_residence=CU,creditor_organization_issuer=CU Cuba,creditor_private_issuer=CU Cuba,creditor_contact_details_name=ROBERT XX MUGABE,ultimate_creditor_bicorbei_bic6=CFACUY,ultimate_creditor_name=ROBERT XX MUGABE,ultimate_creditor_address_line=teststs Bandar-Lengeh teststs2,ultimate_creditor_town_name=Isfahan,ultimate_creditor_country=CU,ultimate_creditor_country_of_residence=CU,ultimate_creditor_organization_issuer=CU Cuba,ultimate_creditor_private_issuer=CU Cuba,ultimate_creditor_contact_details_name=ROBERT XX MUGABE,remittance_invoicer_bicorbei_bic6=CFACUY,remittance_invoicer_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicer_address_line=Grupo Falcon S.A,remittance_invoicer_town_name=Isfahan,remittance_invoicer_country=CU,remittance_invoicer_country_of_residence=CU,remittance_invoicer_organization_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_information_unstructured=Agricultural, Medical, and Industrial Research Center 7406784,remittance_additional_information=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference_issuer=Agricultural, Medical, and Industrial Research Center,remittance_referred_issuer=Agricultural, Medical, and Industrial Research Center,original_debtor_account=1111000846627,original_debtor_agent_bic_bic6=CFACUY,instructing_agent_bic_bic6=CFACUY,instructed_agent_bic_bic6=CFACUY,creditor_scheme_name=La Frontera Union Galvez Y Cia S En C,creditor_scheme_town_name=Isfahan,creditor_scheme_address_line=Grupo Falcon S.A,creditor_scheme_bicorbei_bic6=CFACUY,creditor_scheme_country=CU,creditor_scheme_country_of_residence=CU,original_creditor_scheme_name=La Frontera Union Galvez Y Cia S En C,original_creditor_scheme_address_line=Grupo Falcon S.A,original_creditor_scheme_bicorbei_bic6=CFACUY,original_creditor_scheme_country_of_residence=CU,original_creditor_scheme_town_name=Isfahan,original_creditor_scheme_country=CU,charges_information_party_bic_bic6=CFACUY                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2995#001 | header_instructing_agent_bic_bic6=CFACUY,header_instructed_agent_bic_bic6=CFACUY,header_settlement_account=1111000846627,remittance_invoicee_name=Robert & Gabriel & Mugabe,remittance_invoicee_address_line=Grupo Falcon S.A,remittance_invoicee_town_name=Isfahan,remittance_invoicee_country=CU,remittance_invoicee_country_of_residence=CU,remittance_invoicee_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicee_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicee_bicorbei_bic6=CFACUY,ultimate_debtor_name=SA UK,ultimate_debtor_address_line=teststs Bandar-Lengeh teststs2,ultimate_debtor_town_name=Isfahan,ultimate_debtor_country=CU,ultimate_debtor_country_of_residence=CU,ultimate_debtor_organization_issuer=CU Cuba,ultimate_debtor_private_issuer=CU Cuba,ultimate_debtor_contact_details_name=SA UK,ultimate_debtor_bicorbei_bic6=CFACUY,debtor_account=1111000846627,debtor_name=ROBERT XX MUGABE,debtor_address_line=Robert & Gabriel & Mugabe,debtor_town_name=Isfahan,debtor_country=CU,debtor_country_of_residence=CU,debtor_organization_issuer=CU Cuba,debtor_private_issuer=CU Cuba,debtor_contact_details_name=ROBERT XX MUGABE,debtor_bicorbei_bic6=CFACUY,debtor_agent_bic_bic6=CFACUY,creditor_agent_bic_bic6=CFACUY,creditor_bicorbei_bic6=CFACUY,creditor_account=1111000846627,creditor_name=ROBERT XX MUGABE,creditor_address_line=teststs Bandar-Lengeh teststs2,creditor_town_name=Isfahan,creditor_country=CU,creditor_country_of_residence=CU,creditor_organization_issuer=CU Cuba,creditor_private_issuer=CU Cuba,creditor_contact_details_name=ROBERT XX MUGABE,ultimate_creditor_bicorbei_bic6=CFACUY,ultimate_creditor_name=ROBERT XX MUGABE,ultimate_creditor_address_line=teststs Bandar-Lengeh teststs2,ultimate_creditor_town_name=Isfahan,ultimate_creditor_country=CU,ultimate_creditor_country_of_residence=CU,ultimate_creditor_organization_issuer=CU Cuba,ultimate_creditor_private_issuer=CU Cuba,ultimate_creditor_contact_details_name=ROBERT XX MUGABE,remittance_invoicer_bicorbei_bic6=CFACUY,remittance_invoicer_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicer_address_line=Grupo Falcon S.A,remittance_invoicer_town_name=Isfahan,remittance_invoicer_country=CU,remittance_invoicer_country_of_residence=CU,remittance_invoicer_organization_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_information_unstructured=Agricultural, Medical, and Industrial Research Center 7406784,remittance_additional_information=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference_issuer=Agricultural, Medical, and Industrial Research Center,remittance_referred_issuer=Agricultural, Medical, and Industrial Research Center,original_debtor_account=1111000846627,original_debtor_agent_bic_bic6=CFACUY,instructing_agent_bic_bic6=CFACUY,instructed_agent_bic_bic6=CFACUY,creditor_scheme_name=La Frontera Union Galvez Y Cia S En C,creditor_scheme_town_name=Isfahan,creditor_scheme_address_line=Grupo Falcon S.A,creditor_scheme_bicorbei_bic6=CFACUY,creditor_scheme_country=CU,creditor_scheme_country_of_residence=CU,original_creditor_scheme_name=La Frontera Union Galvez Y Cia S En C,original_creditor_scheme_address_line=Grupo Falcon S.A,original_creditor_scheme_bicorbei_bic6=CFACUY,original_creditor_scheme_country_of_residence=CU,original_creditor_scheme_town_name=Isfahan,original_creditor_scheme_country=CU,charges_information_party_bic_bic6=CFACUY,remittance_invoicee_organization_issuer=CU Cuba                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
      | SWIFT_MX    | EBE000320-2995#003 | header_instructing_agent_bic_bic6=CFACUY,header_instructed_agent_bic_bic6=CFACUY,header_settlement_account=1111000846627,remittance_invoicee_name=Robert & Gabriel & Mugabe,remittance_invoicee_address_line=Grupo Falcon S.A,remittance_invoicee_town_name=Isfahan,remittance_invoicee_country=CU,remittance_invoicee_country_of_residence=CU,remittance_invoicee_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicee_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicee_bicorbei_bic6=CFACUY,ultimate_debtor_name=SA UK,ultimate_debtor_address_line=teststs Bandar-Lengeh teststs,ultimate_debtor_town_name=Isfahan,ultimate_debtor_country=CU,ultimate_debtor_country_of_residence=CU,ultimate_debtor_organization_issuer=CU CUBA,ultimate_debtor_private_issuer=CU CUBA,ultimate_debtor_contact_details_name=SA UK,ultimate_debtor_bicorbei_bic6=CFACUY,debtor_account=1111000846627,debtor_name=ROBERT XX MUGABE,debtor_address_line=Robert & Gabriel & Mugabe,debtor_town_name=Isfahan,debtor_country=CU,debtor_country_of_residence=CU,debtor_organization_issuer=CU CUBA,debtor_private_issuer=CU CUBA,debtor_contact_details_name=ROBERT XX MUGABE,debtor_bicorbei_bic6=CFACUY,debtor_agent_bic_bic6=CFACUY,creditor_agent_bic_bic6=CFACUY,creditor_bicorbei_bic6=CFACUY,creditor_account=1111000846627,creditor_name=ROBERT XX MUGABE,creditor_address_line=teststs Bandar-Lengeh 2teststs,creditor_town_name=Isfahan,creditor_country=CU,creditor_country_of_residence=CU,creditor_organization_issuer=CU CUBA,creditor_private_issuer=CU CUBA,creditor_contact_details_name=ROBERT XX MUGABE,ultimate_creditor_bicorbei_bic6=CFACUY,ultimate_creditor_name=ROBERT XX MUGABE,ultimate_creditor_address_line=teststs Bandar-Lengeh 2teststs,ultimate_creditor_town_name=Isfahan,ultimate_creditor_country=CU,ultimate_creditor_country_of_residence=CU,ultimate_creditor_organization_issuer=CU CUBA,ultimate_creditor_private_issuer=CU CUBA,ultimate_creditor_contact_details_name=ROBERT XX MUGABE,remittance_invoicer_bicorbei_bic6=CFACUY,remittance_invoicer_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicer_address_line=Grupo Falcon S.A,remittance_invoicer_town_name=Isfahan,remittance_invoicer_country=CU,remittance_invoicer_country_of_residence=CU,remittance_invoicer_organization_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_information_unstructured=Agricultural, Medical, and Industrial Research Center 7406784,remittance_additional_information=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference_issuer=Agricultural, Medical, and Industrial Research Center,remittance_referred_issuer=Agricultural, Medical, and Industrial Research Center,original_debtor_account=1111000846627,original_debtor_agent_bic_bic6=CFACUY,instructing_agent_bic_bic6=CFACUY,instructed_agent_bic_bic6=CFACUY,creditor_scheme_name=La Frontera Union Galvez Y Cia S En C,creditor_scheme_town_name=Isfahan,creditor_scheme_address_line=Grupo Falcon S.A,creditor_scheme_bicorbei_bic6=CFACUY,creditor_scheme_country=CU,creditor_scheme_country_of_residence=CU,original_settlement_account=1111000846627,original_creditor_scheme_name=La Frontera Union Galvez Y Cia S En C,original_creditor_scheme_bicorbei_bic6=CFACUY,original_creditor_scheme_country_of_residence=CU,original_creditor_scheme_town_name=Isfahan,original_creditor_scheme_country=CU,charges_information_party_bic_bic6=CFACUY,return_reason_originator_address_line=Grupo Falcon S.A,return_reason_originator_bicorbei_bic6=CFACUY,return_reason_originator_name=La Frontera Union Galvez Y Cia S En C,return_reason_originator_town_name=Isfahan,return_reason_originator_country=CU,return_reason_originator_country_of_residence=CU,return_reason_originator_private_issuer=Agricultural, Medical, and Industrial Research Center,return_reason_additional_information=Agricultural, Medical, and Industrial Research Center 7406784                                                         |
      | SWIFT_MX    | EBE000320-2995#004 | header_instructing_agent_bic_bic6=CFACUY,header_instructed_agent_bic_bic6=CFACUY,header_settlement_account=1111000846627,remittance_invoicee_name=Robert & Gabriel & Mugabe,remittance_invoicee_address_line=Grupo Falcon S.A,remittance_invoicee_town_name=Isfahan,remittance_invoicee_country=CU,remittance_invoicee_country_of_residence=CU,remittance_invoicee_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicee_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicee_bicorbei_bic6=CFACUY,ultimate_debtor_name=SA UK,ultimate_debtor_address_line=teststs Bandar-Lengeh 2teststs,ultimate_debtor_town_name=Isfahan,ultimate_debtor_country=CU,ultimate_debtor_country_of_residence=CU,ultimate_debtor_organization_issuer=CU Cuba,ultimate_debtor_private_issuer=CU Cuba,ultimate_debtor_contact_details_name=SA UK,ultimate_debtor_bicorbei_bic6=CFACUY,debtor_account=1111000846627,debtor_name=ROBERT XX MUGABE,debtor_address_line=Robert & Gabriel & Mugabe,debtor_town_name=Isfahan,debtor_country=CU,debtor_country_of_residence=CU,debtor_organization_issuer=CU Cuba,debtor_private_issuer=CU Cuba,debtor_contact_details_name=ROBERT XX MUGABE,debtor_bicorbei_bic6=CFACUY,debtor_agent_bic_bic6=CFACUY,creditor_agent_bic_bic6=CFACUY,creditor_bicorbei_bic6=CFACUY,creditor_account=1111000846627,creditor_name=ROBERT XX MUGABE,creditor_address_line=teststs Bandar-Lengeh 2teststs,creditor_town_name=Isfahan,creditor_country=CU,creditor_country_of_residence=CU,creditor_organization_issuer=CU Cuba,creditor_private_issuer=CU Cuba,creditor_contact_details_name=ROBERT XX MUGABE,ultimate_creditor_bicorbei_bic6=CFACUY,ultimate_creditor_name=ROBERT XX MUGABE,ultimate_creditor_address_line=teststs Bandar-Lengeh 2teststs,ultimate_creditor_town_name=Isfahan,ultimate_creditor_country=CU,ultimate_creditor_country_of_residence=CU,ultimate_creditor_organization_issuer=CU Cuba,ultimate_creditor_private_issuer=CU Cuba,ultimate_creditor_contact_details_name=ROBERT XX MUGABE,remittance_invoicer_bicorbei_bic6=CFACUY,remittance_invoicer_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicer_address_line=Grupo Falcon S.A,remittance_invoicer_town_name=Isfahan,remittance_invoicer_country=CU,remittance_invoicer_country_of_residence=CU,remittance_invoicer_organization_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_information_unstructured=Agricultural, Medical, and Industrial Research Center 7406784,remittance_additional_information=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference_issuer=Agricultural, Medical, and Industrial Research Center,remittance_referred_issuer=Agricultural, Medical, and Industrial Research Center,original_debtor_account=1111000846627,original_debtor_agent_bic_bic6=CFACUY,instructing_agent_bic_bic6=CFACUY,instructed_agent_bic_bic6=CFACUY,creditor_scheme_name=La Frontera Union Galvez Y Cia S En C,creditor_scheme_town_name=Isfahan,creditor_scheme_address_line=Grupo Falcon S.A,creditor_scheme_bicorbei_bic6=CFACUY,creditor_scheme_country=CU,creditor_scheme_country_of_residence=CU,original_settlement_account=1111000846627,original_creditor_scheme_name=La Frontera Union Galvez Y Cia S En C,original_creditor_scheme_address_line=Grupo Falcon S.A,original_creditor_scheme_bicorbei_bic6=CFACUY,original_creditor_scheme_country_of_residence=CU,original_creditor_scheme_town_name=Isfahan,original_creditor_scheme_country=CU,charges_information_party_bic_bic6=CFACUY,return_reason_originator_address_line=Grupo Falcon S.A,return_reason_originator_bicorbei_bic6=CFACUY,return_reason_originator_name=La Frontera Union Galvez Y Cia S En C,return_reason_originator_town_name=Isfahan,return_reason_originator_country=CU,return_reason_originator_country_of_residence=CU,return_reason_originator_private_issuer=Agricultural, Medical, and Industrial Research Center,return_reason_additional_information=Agricultural, Medical, and Industrial Research Center 7406784 |
      | SWIFT_MX    | EBE000320-2995#005 | header_instructing_agent_bic_bic6=CFACUY,header_instructed_agent_bic_bic6=CFACUY,header_settlement_account=1111000846627,remittance_invoicee_name=Robert & Gabriel & Mugabe,remittance_invoicee_address_line=Grupo Falcon S.A,remittance_invoicee_town_name=Isfahan,remittance_invoicee_country=CU,remittance_invoicee_country_of_residence=CU,remittance_invoicee_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicee_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicee_bicorbei_bic6=CFACUY,ultimate_debtor_name=SA UK,ultimate_debtor_address_line=teststs Bandar-Lengeh 2teststs,ultimate_debtor_town_name=Isfahan,ultimate_debtor_country=CU,ultimate_debtor_country_of_residence=CU,ultimate_debtor_organization_issuer=CU Cuba,ultimate_debtor_private_issuer=CU Cuba,ultimate_debtor_contact_details_name=SA UK,ultimate_debtor_bicorbei_bic6=CFACUY,debtor_account=1111000846627,debtor_name=ROBERT XX MUGABE,debtor_address_line=Robert & Gabriel & Mugabe,debtor_town_name=Isfahan,debtor_country=CU,debtor_country_of_residence=CU,debtor_organization_issuer=CU Cuba,debtor_private_issuer=CU Cuba,debtor_contact_details_name=ROBERT XX MUGABE,debtor_bicorbei_bic6=CFACUY,debtor_agent_bic_bic6=CFACUY,creditor_agent_bic_bic6=CFACUY,creditor_bicorbei_bic6=CFACUY,creditor_account=1111000846627,creditor_name=ROBERT XX MUGABE,creditor_address_line=teststs Bandar-Lengeh 2teststs,creditor_town_name=Isfahan,creditor_country=CU,creditor_country_of_residence=CU,creditor_organization_issuer=CU Cuba,creditor_private_issuer=CU Cuba,creditor_contact_details_name=ROBERT XX MUGABE,ultimate_creditor_bicorbei_bic6=CFACUY,ultimate_creditor_name=ROBERT XX MUGABE,ultimate_creditor_town_name=Isfahan,ultimate_creditor_country=CU,ultimate_creditor_country_of_residence=CU,ultimate_creditor_organization_issuer=CU Cuba,ultimate_creditor_private_issuer=CU Cuba,ultimate_creditor_contact_details_name=ROBERT XX MUGABE,remittance_invoicer_bicorbei_bic6=CFACUY,remittance_invoicer_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicer_address_line=Grupo Falcon S.A,remittance_invoicer_town_name=Isfahan,remittance_invoicer_country=CU,remittance_invoicer_country_of_residence=CU,remittance_invoicer_organization_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_information_unstructured=Agricultural, Medical, and Industrial Research Center 7406784,remittance_additional_information=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference_issuer=Agricultural, Medical, and Industrial Research Center,remittance_referred_issuer=Agricultural, Medical, and Industrial Research Center,instructing_agent_bic_bic6=CFACUY,instructed_agent_bic_bic6=CFACUY,charges_information_party_bic_bic6=CFACUY                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
      | SWIFT_MX    | EBE000320-2995#006 | header_instructing_agent_bic_bic6=CFACUY,header_instructed_agent_bic_bic6=CFACUY,header_settlement_account=1111000846627,remittance_invoicee_name=Robert & Gabriel & Mugabe,remittance_invoicee_address_line=Grupo Falcon S.A,remittance_invoicee_town_name=Isfahan,remittance_invoicee_country=CU,remittance_invoicee_country_of_residence=CU,remittance_invoicee_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicee_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicee_bicorbei_bic6=CFACUY,ultimate_debtor_name=SA UK,ultimate_debtor_address_line=teststs Bandar-Lengeh 2teststs,ultimate_debtor_town_name=Isfahan,ultimate_debtor_country=CU,ultimate_debtor_country_of_residence=CU,ultimate_debtor_organization_issuer=CU Cuba,ultimate_debtor_private_issuer=CU Cuba,ultimate_debtor_contact_details_name=SA UK,ultimate_debtor_bicorbei_bic6=CFACUY,debtor_account=1111000846627,debtor_name=ROBERT XX MUGABE,debtor_address_line=Robert & Gabriel & Mugabe,debtor_town_name=Isfahan,debtor_country=CU,debtor_country_of_residence=CU,debtor_organization_issuer=CU Cuba,debtor_private_issuer=CU Cuba,debtor_contact_details_name=ROBERT XX MUGABE,debtor_bicorbei_bic6=CFACUY,debtor_agent_bic_bic6=CFACUY,creditor_agent_bic_bic6=CFACUY,creditor_bicorbei_bic6=CFACUY,creditor_account=1111000846627,creditor_name=ROBERT XX MUGABE,creditor_address_line=teststs Bandar-Lengeh 2teststs,creditor_town_name=Isfahan,creditor_country=CU,creditor_country_of_residence=CU,creditor_organization_issuer=CU Cuba,creditor_private_issuer=CU Cuba,creditor_contact_details_name=ROBERT XX MUGABE,ultimate_creditor_bicorbei_bic6=CFACUY,ultimate_creditor_name=ROBERT XX MUGABE,ultimate_creditor_address_line=teststs Bandar-Lengeh 2teststs,ultimate_creditor_town_name=Isfahan,ultimate_creditor_country=CU,ultimate_creditor_country_of_residence=CU,ultimate_creditor_organization_issuer=CU Cuba,ultimate_creditor_private_issuer=CU Cuba,ultimate_creditor_contact_details_name=ROBERT XX MUGABE,remittance_invoicer_bicorbei_bic6=CFACUY,remittance_invoicer_name=La Frontera Union Galvez Y Cia S En C,remittance_invoicer_address_line=Grupo Falcon S.A,remittance_invoicer_town_name=Isfahan,remittance_invoicer_country=CU,remittance_invoicer_country_of_residence=CU,remittance_invoicer_organization_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_private_issuer=Agricultural, Medical, and Industrial Research Center,remittance_invoicer_contact_details_name=La Frontera Union Galvez Y Cia S En C,remittance_information_unstructured=Agricultural, Medical, and Industrial Research Center 7406784,remittance_additional_information=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference=Agricultural, Medical, and Industrial Research Center 7406784,remittance_creditor_reference_issuer=Agricultural, Medical, and Industrial Research Center,remittance_referred_issuer=Agricultural, Medical, and Industrial Research Center,instructing_agent_bic_bic6=CFACUY,instructed_agent_bic_bic6=CFACUY,charges_information_party_bic_bic6=CFACUY                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |

    @EBE000320-4032
    @EBE000320-4032_BB
    Examples:
      | Data Source | Message ID         | Highlighted Matches                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |
      | SWIFT_MX    | EBE000320-3530#001 | creditor_name=Movement 'Novorossiya' of Igor Strelkov,ultimate_creditor_name=Bank Insinger de Beaufort NV (UK Branch,debtor_name=Consorcio Venezolano de Industrias Aeronauticas y Servicios Aereos, S.A. "Conviasa,ultimate_debtor_name=Bank Insinger de Beaufort NV (UK Branch,creditor_address_line=Al-Suqaylabiyah,debtor_address_line=Ar-Raqqah,creditor_account=CO991111000625878,debtor_account=CU991111000658178,remittance_information_unstructured=7312816 Muhamet Xhemajli |
      | SWIFT_MX    | EBE000320-3530#002 | creditor_name=People's Union,ultimate_creditor_name=Lombard Odier (Europe) SA UK Branch,debtor_name=Inmobiliaria Estado 29 S.A. de C.V,ultimate_debtor_name=Lombard Odier (Europe) SA UK Branch,creditor_address_line=Hama,debtor_address_line=Al-Thawrah,creditor_account=CO991111000625879,debtor_account=CU991111000624197,remittance_information_unstructured=7406784 Milan Milutinovic                                                                                           |
      | SWIFT_MX    | EBE000320-3530#003 | creditor_name=Sobol,ultimate_creditor_name=Al-Inma Holding Co. for Services Investments,debtor_name=Kutry Management Inc,ultimate_debtor_name=Al-Inma Holding Co. for Services Investments,creditor_address_line=Masyaf,debtor_address_line=Tal Abyad,creditor_account=CO991111000625884,debtor_account=JO991111000624271,remittance_information_unstructured=7206512 Radovac Markovic                                                                                                |
      | SWIFT_MX    | EBE000320-3530#004 | creditor_name=Shams Ur-Rahman Abdul Zahir,ultimate_creditor_name=Patraca, S.A. de C.V,debtor_name=Kutry Management Inc,ultimate_debtor_name=Patraca, S.A. de C.V,creditor_address_line=Muhardeh,debtor_address_line=As-Suwayda,creditor_account=CO991111000625885,debtor_account=JO991111000624272,remittance_information_unstructured=9138056 Nikola Sainovic                                                                                                                        |
      | SWIFT_MX    | EBE000320-3530#005 | creditor_name=Milovan Cicak Bjelica,ultimate_creditor_name=China National Precision Machinery Import/Export Corporation,debtor_name=Sistema de Radio de Sinaloa, S.A. de C.V,ultimate_debtor_name=China National Precision Machinery Import/Export Corporation,creditor_address_line=Salamiyah,debtor_address_line=Salkhad,creditor_account=IR991111000646565,debtor_account=CU991111000624328,remittance_information_unstructured=9051648 Nikola Sainovic                            |
      | SWIFT_MX    | EBE000320-3530#006 | creditor_name=Jorge Luis Garcia Carneiro,ultimate_creditor_name=2904977 Canada, Inc,debtor_name=Comercializadora Colombian Money Exchange Ltda,ultimate_debtor_name=2904977 Canada, Inc,creditor_address_line=Al-Mukharram,debtor_address_line=Shahba,creditor_account=DE991111000649606,debtor_account=ES991111000624365,remittance_information_unstructured=9051636 Nikola Sainovic                                                                                                 |
      | SWIFT_MX    | EBE000320-3530#007 | creditor_name=Se-Bong Paek,ultimate_creditor_name=Al-Haramain : Pakistan Branch,debtor_name=Zidco Holdings,ultimate_debtor_name=Al-Haramain : Pakistan Branch,creditor_address_line=Al-Qusayr,debtor_address_line=Al-Sanamayn,creditor_account=LU991111000649791,debtor_account=MX991111000624386,remittance_information_unstructured=9349667 Nikola Sainovic                                                                                                                         |
      | SWIFT_MX    | EBE000320-3530#008 | creditor_name=Abd-Al-Majid Al-Zindani,ultimate_creditor_name=Metal & Mineral Trade S.A.R.L,debtor_name=Tejar la Mojosa S.A,ultimate_debtor_name=Metal & Mineral Trade S.A.R.L,creditor_address_line=Al-Rastan,debtor_address_line=Daraa,creditor_account=CA991111000658174,debtor_account=CU991111000624387,remittance_information_unstructured=9368003 Nikola Sainovic                                                                                                               |
      | SWIFT_MX    | EBE000320-3530#009 | creditor_name=Abd-Al-Majid Al-Zindani,ultimate_creditor_name=Gazprombank (Joint - Stock Company) (Nizhniy Novgorod Branch,debtor_name=Tejar la Mojosa S.A,ultimate_debtor_name=Gazprombank (Joint - Stock Company) (Nizhniy Novgorod Branch,creditor_address_line=Al-Rastan,debtor_address_line=Daraa,creditor_account=CA991111000658174,debtor_account=CU991111000624387,remittance_information_unstructured=9368003 Nikola Sainovic                                                 |
      | SWIFT_MX    | EBE000320-3530#010 | creditor_name=Abd-Al-Majid Al-Zindani,ultimate_creditor_name=Novikombank (Rostov-Na-Donu Branch,debtor_name=Tejar la Mojosa S.A,ultimate_debtor_name=Novikombank (Rostov-Na-Donu Branch,creditor_address_line=Al-Rastan,debtor_address_line=Daraa,creditor_account=CA991111000658174,debtor_account=CU991111000624387,remittance_information_unstructured=9368003 Nikola Sainovic                                                                                                     |
      | SWIFT_MX    | EBE000320-3530#011 | creditor_name=Se-Bong Paek,ultimate_creditor_name=Sberbank (Main Settlement Centre - Ruble Settlements Only,debtor_name=Zidco Holdings,ultimate_debtor_name=Sberbank (Main Settlement Centre - Ruble Settlements Only,creditor_address_line=Al-Qusayr,debtor_address_line=Al-Sanamayn,creditor_account=LU991111000649791,debtor_account=MX991111000624386,remittance_information_unstructured=9349667 Nikola Sainovic                                                                 |