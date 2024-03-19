@all
@common
@P2
@DomainPermission
Feature: [DOMAINS][P2][DNBPLATMIG-2981] Common - Domains permissions

  Background:
    Given I open environment

  @DNBPLATMIG-2981
  Scenario Outline: [AC S3] Norinvest and Norcontrol user can see all WLM type in My Alert > watchlist view - adding entry to Accounts
    When I insert new entry into accounts and customer account link tables with values: accountName: "<accountName>", customerId: "<custId>", orgUnitCode: "<orgUnitCode>"

    Examples:
      | accountName             | custId  | orgUnitCode |
      | PATRICK CHINAMASA (124) | MS_04.1 | LCFI        |

  @DNBPLATMIG-2981
  Scenario: [AC S3] Norinvest and Norcontrol user can see all WLM type in My Alert > watchlist view - adding entry to Associated Parties
    When I run DB update: "INSERT INTO ASSOCIATED_NAMES (ASSOC_NAME_ID, ORGANISATION_FLAG, PARTY_TYPE_CODE, DELETED_FLAG, ASSOCIATED_NAMES, FIRST_NAME, LAST_NAME, COMPANY_NAME) VALUES ((SELECT NVL(MAX(ASSOC_NAME_ID),0)+1 FROM ASSOCIATED_NAMES), 'Y', 'C', 'N', 'Atena', 'Test', 'Testovsky', 'Test Inc.')"

  @DNBPLATMIG-2981
  Scenario Outline: [AC S3] Norinvest and Norcontrol user can see all WLM type in My Alert > watchlist view - <menuItem>
    When I log into application by login: "<user>" and password: "Password1"
    And I change user: "<user>" settings if there is force change password screen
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
      | custID  |
      | MS_04.1 |