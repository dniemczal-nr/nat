#mvn clean verify -Dtags="@63" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@63
@TransactionWorklistScreen

Feature: 63 Transaction Worklist Screen

  Background:
    Given I open NetReveal Environment

  @ignore
  @63-1
  @OrganizationUnit
  @Positive
  @Functional
  @NetReveal
  @P2
  @EBE000320-1520
  Scenario: 63-1 Verify that all required Organization Units are available in the Organization Unit dropdown on the Transaction Worklist screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Worklist"
    Then I assert that the following values are present in the Organization Unit dropdown on the Transaction Worklist screen:
      | Nordea Bank Denmark                |
      | Nordea Bank Denmark - CBB          |
      | Nordea Bank Denmark - Employee     |
      | Nordea Bank Denmark - PeB          |
      | Nordea Bank Denmark - Wealth       |
      | Nordea Bank Denmark - Wholesale    |
      | Nordea Bank Estonia                |
      | Nordea Bank Estonia - Employee     |
      | Nordea Bank Finland                |
      | Nordea Bank Finland - CBB          |
      | Nordea Bank Finland - Employee     |
      | Nordea Bank Finland - PeB          |
      | Nordea Bank Finland - Wealth       |
      | Nordea Bank Finland - Wholesale    |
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
      | Nordea Bank Norway - CBB           |
      | Nordea Bank Norway - Employee      |
      | Nordea Bank Norway - PeB           |
      | Nordea Bank Norway - Wealth        |
      | Nordea Bank Norway - Wholesale     |
      | Nordea Bank Poland                 |
      | Nordea Bank Poland - Employee      |
      | Nordea Bank Shanghai               |
      | Nordea Bank Shanghai - Employee    |
      | Nordea Bank Shanghai - Wholesale   |
      | Nordea Bank Singapore              |
      | Nordea Bank Singapore - Employee   |
      | Nordea Bank Singapore - Wholesale  |
      | Nordea Bank Sweden                 |
      | Nordea Bank Sweden - CBB           |
      | Nordea Bank Sweden - Employee      |
      | Nordea Bank Sweden - PeB           |
      | Nordea Bank Sweden - Wealth        |
      | Nordea Bank Sweden - Wholesale     |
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
  @P2
  @EBE000320-1520
  Scenario: 63-2 Verify that filtering by given Organization Unit works correctly in the Selected Transactions section on the Transaction Worklist screen
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Worklist"
    And I search transactions by alert date from: "01/01/2018" on the Transaction Worklist screen
    Then I filter the search results by given Organization Unit and I see corresponding entries on the Transaction Worklist screen:
      | Nordea Bank Denmark                |
      | Nordea Bank Denmark - CBB          |
      | Nordea Bank Denmark - Employee     |
      | Nordea Bank Denmark - PeB          |
      | Nordea Bank Denmark - Wealth       |
      | Nordea Bank Denmark - Wholesale    |
      | Nordea Bank Estonia                |
      | Nordea Bank Estonia - Employee     |
      | Nordea Bank Finland                |
      | Nordea Bank Finland - CBB          |
      | Nordea Bank Finland - Employee     |
      | Nordea Bank Finland - PeB          |
      | Nordea Bank Finland - Wealth       |
      | Nordea Bank Finland - Wholesale    |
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
      | Nordea Bank Norway - CBB           |
      | Nordea Bank Norway - Employee      |
      | Nordea Bank Norway - PeB           |
      | Nordea Bank Norway - Wealth        |
      | Nordea Bank Norway - Wholesale     |
      | Nordea Bank Poland                 |
      | Nordea Bank Poland - Employee      |
      | Nordea Bank Shanghai               |
      | Nordea Bank Shanghai - Employee    |
      | Nordea Bank Shanghai - Wholesale   |
      | Nordea Bank Singapore              |
      | Nordea Bank Singapore - Employee   |
      | Nordea Bank Singapore - Wholesale  |
      | Nordea Bank Sweden                 |
      | Nordea Bank Sweden - CBB           |
      | Nordea Bank Sweden - Employee      |
      | Nordea Bank Sweden - PeB           |
      | Nordea Bank Sweden - Wealth        |
      | Nordea Bank Sweden - Wholesale     |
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
      | User                         |
      | TSS L1 Investigator          |
      | TSS L1 Trainee               |
      | TSS L2 Investigator          |
      | TSS L2 Trainee               |
      | TSS L3 Sanction Investigator |
      | TSS L3 Fraud Investigator    |
      | TSS L3 Sanctions Trainee     |
      | TSS L3 Fraud Trainee         |

  @EBE000320-1652
    Examples:
      | User                                          |
      | TSS L1 Investigator DK group                  |
      | TSS L1 Trainee DK group                       |
      | TSS L2 Investigator DK group                  |
      | TSS L2 Trainee DK group                       |
      | Sanctions Response Unit Investigator DK group |
      | Fraud Response Unit Investigator DK group     |
      | TSS L3 Sanction Trainee DK group              |
      | TSS L3 Fraud Trainee DK group                 |
      | International Units Investigator GB group     |
      | International Units Investigator CN group     |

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
      | User                                          | Options                                                      |
      | TSS L1 Investigator DK group                  | Nordea Bank Denmark,Shared                                   |
      | TSS L1 Trainee DK group                       | Nordea Bank Denmark,Shared                                   |
      | TSS L2 Investigator DK group                  | Nordea Bank Denmark,Shared                                   |
      | TSS L2 Trainee DK group                       | Nordea Bank Denmark,Shared                                   |
      | Sanctions Response Unit Investigator DK group | Nordea Bank Denmark,Shared                                   |
      | Fraud Response Unit Investigator DK group     | Nordea Bank Denmark,Shared                                   |
      | TSS L3 Sanction Trainee DK group              | Nordea Bank Denmark,Shared                                   |
      | TSS L3 Fraud Trainee DK group                 | Nordea Bank Denmark,Shared                                   |
      | International Units Investigator GB group     | Nordea Bank London,Nordea Bank London - Wholesale,Shared     |
      | International Units Investigator CN group     | Nordea Bank Shanghai,Nordea Bank Shanghai - Wholesale,Shared |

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
