@all
@common
@P2
@DomainPermission
Feature: [DOMAINS][P2][DNBPLATMIG-2981] Processing - Domains permissions

  Background:
    Given I open environment

  @DNBPLATMIG-2981
  Scenario Outline: [AC S3] Norinvest and Norcontrol user can see all WLM type in My Alert > watchlist view - adding entry to Associated Parties
    When I run DB update: "INSERT INTO <update>"

    Examples:
      | update                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    |
      | ASSOCIATED_NAMES (ASSOC_NAME_ID, ORGANISATION_FLAG, PARTY_TYPE_CODE, DELETED_FLAG, ASSOCIATED_NAMES, FIRST_NAME, LAST_NAME, COMPANY_NAME) VALUES ((SELECT NVL(MAX(ASSOC_NAME_ID),0)+1 FROM ASSOCIATED_NAMES), 'Y', 'C', 'N', 'Atena', 'Test', 'Testovsky', 'Test Inc.')                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |
      | ACCOUNTS (ACCOUNT_ID, ACCOUNT_SOURCE_UNIQUE_ID, ACCOUNT_SOURCE_REF_ID, ACCOUNT_NAME, PRIMARY_CUSTOMER_ID, ACCOUNT_STATUS_CODE, CURRENCY_CODE, BRANCH_ID, RELATIONSHIP_MGR_ID, PRODUCT_SOURCE_TYPE_CODE, ORG_UNIT_CODE, ORG_UNIT_ID, DATE_OPENED, ACCOUNT_BALANCE, CREDIT_DEBIT_CODE, OVERDRAFT_LIMIT, PRIMARY_CARD_ID, FULL_ADDRESS, CITY, COUNTRY_CODE, HOLDING_BANK_NAME, CURRENCY_CODE_BASE, ACCOUNT_BALANCE_BASE) VALUES ('ACCTEST-' \|\| (SELECT TO_CHAR(MAX(TO_NUMBER(REPLACE(REGEXP_SUBSTR(ACCOUNT_ID, '-\d{1,3}-'), '-')))+1) FROM ACCOUNTS) \|\| '-20090105', 'ACCTEST-' \|\| (SELECT TO_CHAR(MAX(TO_NUMBER(REPLACE(REGEXP_SUBSTR(ACCOUNT_SOURCE_UNIQUE_ID, '-\d{1,3}-'), '-')))+1) FROM ACCOUNTS) \|\| '-20090105', 'REFACCTEST' \|\| (SELECT TO_CHAR(MAX(TO_NUMBER(REPLACE(REGEXP_SUBSTR(ACCOUNT_ID, '-\d{1,3}-'), '-')))+1) FROM ACCOUNTS) \|\| '20090105', 'HENRY CAVILL (124)', '0101076080B', 'ACTIVE', 'USD', '11', '4', '13', 'PBDK', '1095', TO_DATE('17-JUL-05'), '26516.51', 'D', '19208.11', 'CARD-' \|\| (SELECT TO_CHAR(MAX(TO_NUMBER(REPLACE(REGEXP_SUBSTR(PRIMARY_CARD_ID, '-\d{1,3}-'), '-')))+1) FROM ACCOUNTS) \|\| '-20090105' , 'City, TL', 'City', 'TL', 'Southwestern National Bank', 'EUR', '106066.04') |
      | CUSTOMER_ACCOUNT_LINK (ACCOUNT_ID, CUSTOMER_ID, CUSTOMER_ROLE, FROM_DATE, TO_DATE) VALUES ('ACCTEST-' \|\| (SELECT TO_CHAR(MAX(TO_NUMBER(REPLACE(REGEXP_SUBSTR(ACCOUNT_ID, '-\d{1,3}-'), '-')))) FROM ACCOUNTS) \|\| '-20090105', 'Newonce224', 'MAIN', TO_DATE('01-JAN-09'), TO_DATE('31-DEC-99'))                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |

  @DNBPLATMIG-2981
  Scenario Outline: [AC S3] Norinvest and Norcontrol user can see all WLM type in My Alert > watchlist view - <menuItem>
    When I log into application by login: "<user>" and password: "Password1"
    And I select menu option: "<menuItem>" to call screen
    And I select View with name: "Generic"
    And I maximise section: "<mainSection>"
    And I open section with text: "<section>" if it is not opened
    And I wait here for several seconds
    And I click button with label: "Clear"
    Then I see following values in dropdown field
      | VALUE                     | DROPDOWN FIELD NAME |
      | AML - External            | DOMAIN_ID           |
      | AML - Manual              | DOMAIN_ID           |
      | AML - Suspicious Activity | DOMAIN_ID           |
      | CDD - Customer Acceptance | DOMAIN_ID           |
      | CDD - ODD                 | DOMAIN_ID           |
      | WLM - Sanctions & PEP     | DOMAIN_ID           |
    And I do not see following values in list
      | VALUE                        | list NAME |
      | AML                          | DOMAIN_ID |
      | AML - Employee               | DOMAIN_ID |
      | AML - External Employee      | DOMAIN_ID |
      | CDD                          | DOMAIN_ID |
      | CDD - Employee               | DOMAIN_ID |
      | ODD                          | DOMAIN_ID |
      | ODD - Employee               | DOMAIN_ID |
      | WLM - Filtering Transactions | DOMAIN_ID |
      | WLM - Employee               | DOMAIN_ID |
      | WLM                          | DOMAIN_ID |
    And I select View with name: "Watch List Manager"
    And I click button with label: "Clear"
    And I open section with text: "Supplementary Attributes" if it is not opened
    Then I see following values in dropdown field
      | VALUE                 | DROPDOWN FIELD NAME |
      | WLM - Sanctions & PEP | DOMAIN_ID           |
    But I do not see following values in list
      | VALUE                        | LIST NAME |
      | WLM - Filtering Transactions | DOMAIN_ID |
      | WLM - Employee               | DOMAIN_ID |
      | WLM                          | DOMAIN_ID |
    And I logout from application

    Examples:
      | user                           | menuItem                             | mainSection       | section                  |
      | dnb_norwegian_aml_investigator | My Work->My Alerts->My Active Alerts | Search My Alerts  | Core Attributes          |
      | dnb_norwegian_aml_controller   | My Work->My Alerts->My Active Alerts | Search My Alerts  | Core Attributes          |
      | dnb_ne_invest_control          | My Work->My Alerts->My Active Alerts | Search My Alerts  | Core Attributes          |
      | dnb_norwegian_aml_investigator | Group Work->All Alerts               | Search for Alerts | Supplementary Attributes |
      | dnb_norwegian_aml_controller   | Group Work->All Alerts               | Search for Alerts | Supplementary Attributes |
      | dnb_ne_invest_control          | Group Work->All Alerts               | Search for Alerts | Supplementary Attributes |

  @DNBPLATMIG-2981
  Scenario Outline: [AC S3] Norinvest and Norcontrol user can see all WLM type in My Alert > watchlist view - <menuItem>
    When I log into application by login: "<user>" and password: "Password1"
    And I select menu option: "Back Office-><menuItem>" to call screen
    And I enter value: "* " to text field: "<textField>"
    And I click button with label: "Search"
    And I click on first link in field "<field>" in section name: "Matching <section>"
    And I click element with label: "Alerts"
    And I click button with label: "Clear"
    Then I see following values in dropdown field
      | VALUE                     | DROPDOWN FIELD NAME |
      | AML - External            | DOMAIN_CODE         |
      | AML - Manual              | DOMAIN_CODE         |
      | AML - Suspicious Activity | DOMAIN_CODE         |
      | CDD - Customer Acceptance | DOMAIN_CODE         |
      | CDD - ODD                 | DOMAIN_CODE         |
      | WLM - Sanctions & PEP     | DOMAIN_CODE         |
    But I do not see following values in list
      | VALUE                   | LIST NAME   |
      | AML                     | DOMAIN_CODE |
      | AML - Employee          | DOMAIN_CODE |
      | AML - External Employee | DOMAIN_CODE |
      | CDD                     | DOMAIN_CODE |
      | CDD - Employee          | DOMAIN_CODE |
      | ODD                     | DOMAIN_CODE |
      | ODD - Employee          | DOMAIN_CODE |
      | WLM - Employee          | DOMAIN_CODE |
      | WLM                     | DOMAIN_CODE |
    And I logout from application

    Examples:
      | user                           | menuItem                     | textField             | field                 | section            |
      | dnb_norwegian_aml_investigator | Accounts                     | ACCOUNT_NAME          | ACCOUNT_SOURCE_REF_ID | Accounts           |
      | dnb_norwegian_aml_controller   | Accounts                     | ACCOUNT_NAME          | ACCOUNT_SOURCE_REF_ID | Accounts           |
      | dnb_norwegian_aml_investigator | Subjects->Associated Parties | ASSOCIATED_PARTY_NAME | ASSOCIATED_PARTY_NAME | Associated Parties |
      | dnb_norwegian_aml_controller   | Subjects->Associated Parties | ASSOCIATED_PARTY_NAME | ASSOCIATED_PARTY_NAME | Associated Parties |
      | dnb_ne_invest_control          | Subjects->Associated Parties | ASSOCIATED_PARTY_NAME | ASSOCIATED_PARTY_NAME | Associated Parties |

    # Created account doesn't show up in Accounts Page - workaround as navigating from customer
  @DNBPLATMIG-2981
  Scenario Outline: [AC S3] Norinvest and Norcontrol user can see all WLM type in My Alert > watchlist view - <menuItem>
    When I log into application by login: "dnb_ne_invest_control" and password: "Password1"
    And I go to Customer with id: "<custID>"
    And I click on first link in field "ACCOUNT_NAME" in section name: "Accounts List"
    And I click element with label: "Alerts"
    And I click button with label: "Clear"
    Then I see following values in dropdown field
      | VALUE                     | DROPDOWN FIELD NAME |
      | AML - External            | DOMAIN_CODE         |
      | AML - Manual              | DOMAIN_CODE         |
      | AML - Suspicious Activity | DOMAIN_CODE         |
      | CDD - Customer Acceptance | DOMAIN_CODE         |
      | CDD - ODD                 | DOMAIN_CODE         |
      | WLM - Sanctions & PEP     | DOMAIN_CODE         |
    But I do not see following values in list
      | VALUE                   | LIST NAME   |
      | AML                     | DOMAIN_CODE |
      | AML - Employee          | DOMAIN_CODE |
      | AML - External Employee | DOMAIN_CODE |
      | CDD                     | DOMAIN_CODE |
      | CDD - Employee          | DOMAIN_CODE |
      | ODD                     | DOMAIN_CODE |
      | ODD - Employee          | DOMAIN_CODE |
      | WLM - Employee          | DOMAIN_CODE |
      | WLM                     | DOMAIN_CODE |
    And I logout from application

    Examples:
      | custID      |
      | 0101076080B |