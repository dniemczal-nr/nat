#mvn clean verify -Dtags="@63" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@63
@TransactionWorklistScreen
@NetReveal

Feature: 63 Transaction Worklist Screen

  Background:
    Given I open NetReveal Environment

  @ignore
  @63-1
  @BasePlat
  @Screens
  @OrganizationUnit
  @Positive
  @Functional
  @P3
  @EBE000320-1520
  @EBE000320-3899
  Scenario: 63-1 Verify that all required Organization Units are available in the Organization Unit dropdown on the Transaction Worklist screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Worklist"
    Then I assert that the following values are present in the Organization Unit dropdown on the Transaction Worklist screen:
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
    And I am on Main Menu
    And I log out

#  63-2 TEMPORARILY NOT FOR TESTING DUE TO LACK OF TEST DATA
  @ignore
  @63-2
  @BasePlat
  @Screens
  @Visibility
  @OrganizationUnit
  @Positive
  @Functional
  @NetReveal
  @P3
  @EBE000320-1520
  Scenario: 63-2 Verify that filtering by given Organization Unit works correctly in the Selected Transactions section on the Transaction Worklist screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Worklist"
    And I search transactions by alert date from: "01/01/2018" on the Transaction Worklist screen
    Then I filter the search results by given Organization Unit and I see corresponding entries on the Transaction Worklist screen:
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
    And I am on Main Menu
    And I log out

  @ignore
  @63-3
  @Positive
  @WLM
  @Screens
  @BasePlat
  Scenario Outline: Verify that "<User>" can open alert from Transaction Worklist screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Worklist"
    And I open the first not locked alert from the search results list on Transaction Worklist screen
    Then I assert that I do not see any error or warning message
    And I am on Main Menu
    And I log out

  @EBE000320-1630
    Examples:
      | User                          |
      | L1 Investigator Role          |
      | L1 Trainee Role               |
      | L2 Investigator Role          |
      | L2 Trainee Role               |
      | L3 Sanction Investigator Role |
      | L3 Fraud Investigator Role    |
      | L3 Sanction Trainee Role      |
      | L3 Fraud Trainee Role         |

  @EBE000320-1652
    Examples:
      | User                                             |
      | L1 TSS Investigator DK group                     |
      | L1 TSS Trainee DK group                          |
      | L2 TSS Investigator DK group                     |
      | L2 TSS Trainee DK group                          |
      | L3 TSS Sanction Investigator DK group            |
      | L3 TSS Fraud Investigator DK group               |
      | L3 TSS Sanction Trainee DK group                 |
      | L3 TSS Fraud Trainee DK group                    |
      | L3 TSS International Units Investigator GB group |
      | L3 TSS International Units Investigator CN group |

  @ignore
  @63-4
  @Screens
  @BasePlat
  @Positive
  @NetReveal
  @Permissions
  @P1
  Scenario Outline: Verify that <User> see only <Options> org units options on Transaction Worklist screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Worklist"
    Then I assert that I see only "<Options>" options in org unit dropdown on Transaction Worklist screen
    And I am on Main Menu
    And I log out

  @EBE000320-1652
    Examples:
      | User                                             | Options                                                      |
      | L1 TSS Investigator DK group                     | Nordea Bank Denmark,Shared                                   |
      | L1 TSS Trainee DK group                          | Nordea Bank Denmark,Shared                                   |
      | L2 TSS Investigator DK group                     | Nordea Bank Denmark,Shared                                   |
      | L2 TSS Trainee DK group                          | Nordea Bank Denmark,Shared                                   |
      | L3 TSS Sanction Investigator DK group            | Nordea Bank Denmark,Shared                                   |
      | L3 TSS Fraud Investigator DK group               | Nordea Bank Denmark,Shared                                   |
      | L3 TSS Sanction Trainee DK group                 | Nordea Bank Denmark,Shared                                   |
      | L3 TSS Fraud Trainee DK group                    | Nordea Bank Denmark,Shared                                   |
      | L3 TSS International Units Investigator GB group | Nordea Bank London,Nordea Bank London - Wholesale,Shared     |
      | L3 TSS International Units Investigator CN group | Nordea Bank Shanghai,Nordea Bank Shanghai - Wholesale,Shared |

  @ignore
  @63-5
  @Screens
  @Positive
  @SEPA
  @NetReveal
  Scenario Outline: 63-5 Verify that values in Selected Transactions section are correctly displayed on Transaction Worklist screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Worklist"
    And I provide and submit a search criteria on Transaction Worklist screen:
      | field                   | value                   |
      | Transaction Reference   | <Transaction Reference> |
      | Alert Date Between From | 01/10/2010              |
    Then I assert that following data is in Selected Transactions section on Transaction Worklist screen
      | Transaction Reference   | Related Transaction Reference   | I/O   | Sender BIC   | Receiver BIC   | UETR   | Value Date   | Currency   | Amount   | Message Id   | Local Instrument Code   | Category Purpose Code   |
      | <Transaction Reference> | <Related Transaction Reference> | <I/O> | <Sender BIC> | <Receiver BIC> | <UETR> | <Value Date> | <Currency> | <Amount> | <Message Id> | <Local Instrument Code> | <Category Purpose Code> |
    And I am on Main Menu
    And I log out

    @EBE000320-2431
    @EBE000320-3005
    Examples:
      | Transaction Reference      | Related Transaction Reference   | I/O | Sender BIC  | Receiver BIC | UETR | Value Date | Currency | Amount  | Message Id            | Local Instrument Code | Category Purpose Code |
      | EBE000320-2431#TxID#001#p3 |                                 | O   | AAAAGBXXXXX | RECEGBXXXXX  |      | 10/09/2020 | EUR      | 100,000 | EBE000320-2431#001#p3 | EDOC                  | CODE                  |
      | EBE000320-2431#TxID#002#p4 | EBE000320-2431#OrgnlTxId#002#p4 | O   | AAAAGBXXXXX | RECEGBXXXXX  |      | 10/09/2020 | EUR      | 10,000  | EBE000320-2431#002#p4 | EDOC                  | CODE                  |
      | EBE000320-2431#TxID#003#p8 |                                 | O   | AAAAGBXXXXX | RECEGBXXXXX  |      | 10/09/2020 | EUR      | 100,000 | EBE000320-2431#003#p8 | EDOC                  | CODE                  |
      | EBE000320-2431#TxID#004#p3 |                                 | I   | SENDGBXXXXX | AAAAGBXXXXX  |      | 10/09/2020 | EUR      | 100,000 | EBE000320-2431#004#p3 | EDOC                  | CODE                  |
      | EBE000320-2431#TxID#005#p4 | EBE000320-2431#OrgnlTxId#005#p4 | I   | SENDGBXXXXX | AAAAGBXXXXX  |      | 10/09/2020 | EUR      | 10,000  | EBE000320-2431#005#p4 | EDOC                  | CODE                  |
      | EBE000320-2431#TxID#006#p8 |                                 | I   | SENDGBXXXXX | AAAAGBXXXXX  | UETR | 10/09/2020 | EUR      | 100,000 | EBE000320-2431#006#p8 | EDOC                  | CODE                  |
