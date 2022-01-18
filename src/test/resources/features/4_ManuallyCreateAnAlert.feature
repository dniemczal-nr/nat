#mvn clean verify -Dtags="@4" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@4

Feature: 4 Manually create an alert

  Background:
    Given I open NetReveal Environment

  @ignore
  @4-1
  @NetReveal
  @P1
  @AML
  @AMLSuspActivity
  @EBE000320-1036
  @Sanity4-1
  Scenario: 4-1 Manually create an AML - Suspicious Activity alert
    When I log into NetReveal as "AML Investigator Role"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    Then I assert that I see multiple Organization Unit on Create Alert screen:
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
    When I provide and submit following values on Create Alert screen:
      | field             | value                     |
      | Description       | [AUTOTEST] Testing        |
      | Type/Sub-Type     | AML - Suspicious Activity |
      | Organization Unit | Shared                    |
      | Alert Reason      | Money Laundering          |
      | Score             | 1                         |
    Then I assert that I see successfully created Manual Alert with alert ID, status and description
    And I am on Main Menu
    And I log out

  @4-2
  @Sanity
  @Sanity4-2
  @Alerts
  @ManualAlert
  @AML
  @EIM
  @BasePlat
  @Positive
  @CreateAlert
  @OpenJDK
  @EBE000320-978
  Scenario: 4-2 Verify possibility of manually creating an alert in EIM from My Alerts and linking it to an existing case
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    When I provide and submit following values on Create Alert screen:
      | field             | value               |
      | Description       | [AUTOTEST] Testing  |
      | Type/Sub-Type     | AML                 |
      | Organization Unit | Nordea Bank Denmark |
      | Alert Reason      | Money Laundering    |
      | Score             | 120                 |
    And I note down opened alertID on Alert Details screen
    And I go to EIM: screen by clicking on "Link to Existing Case" button on Alert Details screen
    And I search for cases with following data on Eim Search Cases screen:
      | field         | value |
      | Type/Sub-Type | AML   |
    And I select first case and save it's identifier on Eim Search Cases screen
    And I get case name by case identifier from Database
    And I add comment in Action Comment Section and click Save button
    Then I assert that I can see selected case name on Manual Alert Details screen
    And I assert that I see alert in status "Linked" on Alert Details screen
    And I am on Main Menu
    And I log out

  @ignore
  @4-3
  @Alerts
  @ManualAlert
  @AML
  @EIM
  @BasePlat
  @Positive
  @CreateAlert
  @SubCategory
  @EBE000320-1036
  Scenario Outline: 4-3 Verify that for the <Type/Sub-Type> domain, all required alert sub-categories are available on the Create Alert screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I provide and submit the following values in the first step on the Create Alert screen:
      | field             | value               |
      | Description       | [AUTOTEST] Testing  |
      | Type/Sub-Type     | <Type/Sub-Type>     |
      | Organization Unit | Nordea Bank Denmark |
    And I select the "KYC" alert category on the Create Alert screen
    Then I assert that the following values are present in the Sub-Category dropdown on the Create Alert screen:
      | Account activity deviates from customer information/customer profile   |
      | Customer with payment disturbance / payment default                    |
      | Customer is a PEP / Transaction party is a PEP                         |
      | Customer's occupation or salary is not in line with one's transactions |
      | Personal account is used for business-related transactions             |
      | Product and services usage deviates from what customer has stated      |
      | Unusual turnover on the account                                        |
    When I select the "TRANSACTIONAL ANOMALIES" alert category on the Create Alert screen
    Then I assert that the following values are present in the Sub-Category dropdown on the Create Alert screen:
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
    When I select the "CASH" alert category on the Create Alert screen
    Then I assert that the following values are present in the Sub-Category dropdown on the Create Alert screen:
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
    When I select the "CROSS-BORDER" alert category on the Create Alert screen
    Then I assert that the following values are present in the Sub-Category dropdown on the Create Alert screen:
      | Account receives unexpected transfers from abroad, followed by regular, smaller cash withdrawals |
      | Area or state with significant corruption                                                        |
      | Cross-border transactions to/from high-risk jurisdictions                                        |
      | Customer receives money from abroad to immediately transfer this to third countries              |
      | High-level official (PEP/RCA) receives cross-border transactions from private/corporate accounts |
      | Large cash deposits linked to cross-border transactions                                          |
      | Large transfers immediately followed by cash withdrawals or cross-border transfers               |
      | Only account transactions are transfers to or from abroad                                        |
      | Several transactions with offshore/tax haven                                                     |
    When I select the "LOANS" alert category on the Create Alert screen
    Then I assert that the following values are present in the Sub-Category dropdown on the Create Alert screen:
      | Customer takes out several consumer loans in a short time                                    |
      | Customer repays several consumer loans in a short time                                       |
      | Installments on loans are paid from a country to which the customer has no stated connection |
      | Loan has been withdrawn as cash                                                              |
      | People that are not related to the customer relationship are repaying the loan               |
      | Relatively large extra installments compared to the customer's income/wealth                 |
      | Repayment of a loan shortly after the establishment of the loan relationship                 |
      | Taking out a loan or extending the loan limit and quickly transferring the money abroad      |
    When I select the "TERRORISM & SANCTIONS" alert category on the Create Alert screen
    Then I assert that the following values are present in the Sub-Category dropdown on the Create Alert screen:
      | Hit on a terrorist or sanction list                                                                                     |
      | Non-transparent transfers to risk areas, especially areas exposed to terrorism                                          |
      | Several payments to travelling agencies/flying companies for purchase of tickets often to companies in conflicted areas |
    When I select the "OTHER" alert category on the Create Alert screen
    Then I assert that the following values are present in the Sub-Category dropdown on the Create Alert screen:
      | Excessive use of Mobile Payments                                                              |
      | Excessive use of MSB/PSP                                                                      |
      | Funds are transferred to/from companies in domestic or abroad that provide virtual currencies |
      | Larger exchanges between foreign currencies                                                   |
      | Market Abuse                                                                                  |
      | Other (if no any suitable sub-category)                                                       |
    When I select the "FRAUD" alert category on the Create Alert screen
    Then I assert that the following values are present in the Sub-Category dropdown on the Create Alert screen:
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
    When I select the "BA UAI" alert category on the Create Alert screen
    Then I assert that the following values are present in the Sub-Category dropdown on the Create Alert screen:
      | Branch                |
      | Fraud Operations      |
      | KYC Operations        |
      | Nordea Markets        |
      | Nordea Finance / NFE  |
      | Nordea Life & Pension |
      | Nordea Mortgage Banks |
      | Nordea Trade Finance  |
      | Other                 |
    And I am on Main Menu
    And I log out

    Examples:
      | Type/Sub-Type             |
      | AML                       |
      | AML - Suspicious Activity |

  @4-4
  @Alerts
  @ManualAlert
  @AlertDetailsScreen
  @AML
  @BasePlat
  @Positive
  @CreateAlert
  @OrgUnit
  @FCIIAInsteadEstonia
  @EBE000320-1036
  @EBE000320-3899
  Scenario: 4-4 Verify that all required Organization Units are available in the Organization Unit dropdown on the Create Alert screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    Then I assert that the following values are present in the Organization Unit dropdown on the Create Alert screen:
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
    When I provide and submit the following values in the first step on the Create Alert screen:
      | field             | value               |
      | Description       | [AUTOTEST] Testing  |
      | Type/Sub-Type     | AML                 |
      | Organization Unit | Nordea Bank Denmark |
    Then I assert that the following values are present in the Organization Unit dropdown on the Create Alert screen:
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