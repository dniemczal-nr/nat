@all
@common
@P2
@DomainPermission
Feature: [DOMAINS][P2][DNBPLATMIG-2981] Processing - Domains permissions

  Background:
    Given I open environment

  @DNBPLATMIG-2981
  Scenario Outline: [AC S3] Norinvest and Norcontrol user can see all WLM type in My Alert > watchlist view
    When I log into application by login: "<user>" and password: "Password1"
    And I select menu option: "My Work->My Alerts->My Active Alerts" to call screen
    And I maximize Search My Alerts section
    And I select View with name: "Generic"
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
    And I do not see following values in list
      | VALUE                        | LIST NAME |
      | WLM - Filtering Transactions | DOMAIN_ID |
      | WLM - Employee               | DOMAIN_ID |
      | WLM                          | DOMAIN_ID |
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I open section with text: "Supplementary Attributes" if it is not opened
    Then I see following values in dropdown field
      | VALUE                     | DROPDOWN FIELD NAME |
      | AML - External            | DOMAIN_ID           |
      | AML - Manual              | DOMAIN_ID           |
      | AML - Suspicious Activity | DOMAIN_ID           |
      | CDD - Customer Acceptance | DOMAIN_ID           |
      | CDD - ODD                 | DOMAIN_ID           |
      | WLM - Sanctions & PEP     | DOMAIN_ID           |
    And I do not see following values in list
      | VALUE                        | LIST NAME |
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
    When I select View with name: "Watch List Manager"
    And I click button with label: "Clear"
    And I open section with text: "Supplementary Attributes" if it is not opened
    Then I see following values in dropdown field
      | VALUE                 | DROPDOWN FIELD NAME |
      | WLM - Sanctions & PEP | DOMAIN_ID           |
    And I do not see following values in list
      | VALUE                        | LIST NAME |
      | WLM - Filtering Transactions | DOMAIN_ID |
      | WLM - Employee               | DOMAIN_ID |
      | WLM                          | DOMAIN_ID |
    When I select menu option: "Back Office->Accounts" to call screen
    And I enter value: "* " to text field: "ACCOUNT_NAME"
    And I click button with label: "Search"
    And I click on first link in field "ACCOUNT_SOURCE_REF_ID" in section name: "Matching Accounts"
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
    And I do not see following values in list
      | VALUE                        | LIST NAME   |
      | AML                          | DOMAIN_CODE |
      | AML - Employee               | DOMAIN_CODE |
      | AML - External Employee      | DOMAIN_CODE |
      | CDD                          | DOMAIN_CODE |
      | CDD - Employee               | DOMAIN_CODE |
      | ODD                          | DOMAIN_CODE |
      | ODD - Employee               | DOMAIN_CODE |
      | WLM - Filtering Transactions | DOMAIN_CODE |
      | WLM - Employee               | DOMAIN_CODE |
      | WLM                          | DOMAIN_CODE |
    When I select menu option: "Back Office->Subjects->Associated Parties" to call screen
    And I enter value: "* " to text field: "ASSOCIATED_PARTY_NAME"
    And I click button with label: "Search"
    And I click on first link in field "ASSOCIATED_PARTY_NAME" in section name: "Matching Associated Parties"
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
    And I do not see following values in list
      | VALUE                        | LIST NAME   |
      | AML                          | DOMAIN_CODE |
      | AML - Employee               | DOMAIN_CODE |
      | AML - External Employee      | DOMAIN_CODE |
      | CDD                          | DOMAIN_CODE |
      | CDD - Employee               | DOMAIN_CODE |
      | ODD                          | DOMAIN_CODE |
      | ODD - Employee               | DOMAIN_CODE |
      | WLM - Filtering Transactions | DOMAIN_CODE |
      | WLM - Employee               | DOMAIN_CODE |
      | WLM                          | DOMAIN_CODE |
    And I logout from application

    Examples:
      | user                           |
      | dnb_norwegian_aml_investigator |
      | dnb_norwegian_aml_controller   |

  @DNBPLATMIG-2981
  Scenario Outline: [AC S3] Norinvest and Norcontrol user can see all WLM type in My Alert > watchlist view
    When I log into application by login: "<user>" and password: "Password1"
    And I select menu option: "My Work->My Alerts->My Active Alerts" to call screen
    And I maximize Search My Alerts section
    And I select View with name: "Generic"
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
    And I do not see following values in list
      | VALUE                        | LIST NAME |
      | WLM - Filtering Transactions | DOMAIN_ID |
      | WLM - Employee               | DOMAIN_ID |
      | WLM                          | DOMAIN_ID |
    When I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I open section with text: "Supplementary Attributes" if it is not opened
    Then I see following values in dropdown field
      | VALUE                     | DROPDOWN FIELD NAME |
      | AML - External            | DOMAIN_ID           |
      | AML - Manual              | DOMAIN_ID           |
      | AML - Suspicious Activity | DOMAIN_ID           |
      | CDD - Customer Acceptance | DOMAIN_ID           |
      | CDD - ODD                 | DOMAIN_ID           |
      | WLM - Sanctions & PEP     | DOMAIN_ID           |
    And I do not see following values in list
      | VALUE                        | LIST NAME |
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
    When I select View with name: "Watch List Manager"
    And I click button with label: "Clear"
    And I open section with text: "Supplementary Attributes" if it is not opened
    Then I see following values in dropdown field
      | VALUE                 | DROPDOWN FIELD NAME |
      | WLM - Sanctions & PEP | DOMAIN_ID           |
    And I do not see following values in list
      | VALUE                        | LIST NAME |
      | WLM - Filtering Transactions | DOMAIN_ID |
      | WLM - Employee               | DOMAIN_ID |
      | WLM                          | DOMAIN_ID |
#    When I select menu option: "Back Office->Accounts" to call screen
#    And I enter value: "* " to text field: "ACCOUNT_NAME"
#    And I click button with label: "Search"
#    And I click on first link in field "ACCOUNT_SOURCE_REF_ID" in section name: "Matching Accounts"
#    And I click element with label: "Alerts"
#    And I click button with label: "Clear"
#    Then I see following values in dropdown field
#      | VALUE                     | DROPDOWN FIELD NAME |
#      | AML - External            | DOMAIN_CODE         |
#      | AML - Manual              | DOMAIN_CODE         |
#      | AML - Suspicious Activity | DOMAIN_CODE         |
#      | CDD - Customer Acceptance | DOMAIN_CODE         |
#      | CDD - ODD                 | DOMAIN_CODE         |
#      | WLM - Sanctions & PEP     | DOMAIN_CODE         |
#    And I do not see following values in list
#      | VALUE                        | LIST NAME   |
#      | AML                          | DOMAIN_CODE |
#      | AML - Employee               | DOMAIN_CODE |
#      | AML - External Employee      | DOMAIN_CODE |
#      | CDD                          | DOMAIN_CODE |
#      | CDD - Employee               | DOMAIN_CODE |
#      | ODD                          | DOMAIN_CODE |
#      | ODD - Employee               | DOMAIN_CODE |
#      | WLM - Filtering Transactions | DOMAIN_CODE |
#      | WLM - Employee               | DOMAIN_CODE |
#      | WLM                          | DOMAIN_CODE |
    When I select menu option: "Back Office->Subjects->Associated Parties" to call screen
    And I enter value: "* " to text field: "ASSOCIATED_PARTY_NAME"
    And I click button with label: "Search"
    And I click on first link in field "ASSOCIATED_PARTY_NAME" in section name: "Matching Associated Parties"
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
    And I do not see following values in list
      | VALUE                        | LIST NAME   |
      | AML                          | DOMAIN_CODE |
      | AML - Employee               | DOMAIN_CODE |
      | AML - External Employee      | DOMAIN_CODE |
      | CDD                          | DOMAIN_CODE |
      | CDD - Employee               | DOMAIN_CODE |
      | ODD                          | DOMAIN_CODE |
      | ODD - Employee               | DOMAIN_CODE |
      | WLM - Filtering Transactions | DOMAIN_CODE |
      | WLM - Employee               | DOMAIN_CODE |
      | WLM                          | DOMAIN_CODE |
    And I logout from application

    Examples:
      | user                  |
      | dnb_ne_invest_control |
