@all
@common
@P3
@CreateCaseScreenCategory

Feature: [Case][P3] Create Case - For Cash Category

  Background:
    Given I open environment

  @DNBPLATMIG-2917
  Scenario Outline: [AC S1] Create Case - For Cash Category : Sub -category : Large case Deposit and Unusual Foreign exchange
  is missing
    Then I am on login page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "My Work->My Cases->Create AML Case" to call screen
    And I enter value: "test" to text field: "CASE_NARRATIVE"
    And I select value: "<domain>" from dropdown list: "DOMAIN_ID"
    And I select value: "Cash" from dropdown list with name: "DOM_REP_REASON_CODE_PARENT"
    And I see following values in dropdown field
      | VALUE                           | DROPDOWN FIELD NAME |
      | Large cash deposit amount(s)    | DOM_REP_REASON_CODE |
      | Large cash withdrawal amount(s) | DOM_REP_REASON_CODE |
      | Large volume of cash deposits   | DOM_REP_REASON_CODE |
      | Multiple cash deposits          | DOM_REP_REASON_CODE |
      | Multiple cash withdrawals       | DOM_REP_REASON_CODE |
      | Unusual foreign exchange        | DOM_REP_REASON_CODE |
    And I clear step specific jiras
    And I select value: "Cheque" from dropdown list with name: "DOM_REP_REASON_CODE_PARENT"
    And I see following values in dropdown field
      | VALUE                                   | DROPDOWN FIELD NAME |
      | Large cheque transaction amount(s)      | DOM_REP_REASON_CODE |
      | Large volume of cheque transactions     | DOM_REP_REASON_CODE |
      | Multiple cheques from different sources | DOM_REP_REASON_CODE |
    And I select value: "Deposits" from dropdown list with name: "DOM_REP_REASON_CODE_PARENT"
    And I see following values in dropdown field
      | VALUE                             | DROPDOWN FIELD NAME |
      | Deposit(s) from high risk country | DOM_REP_REASON_CODE |
      | Multiple Branches                 | DOM_REP_REASON_CODE |
      | Unusual safe deposit box activity | DOM_REP_REASON_CODE |
      | Unusually high deposit amount(s)  | DOM_REP_REASON_CODE |
      | Unusually high deposit volume     | DOM_REP_REASON_CODE |
    And I select value: "Other" from dropdown list with name: "DOM_REP_REASON_CODE_PARENT"
    And I see following values in dropdown field
      | VALUE               | DROPDOWN FIELD NAME |
      | Intended Use breach | DOM_REP_REASON_CODE |
      | Tip off             | DOM_REP_REASON_CODE |
    And I select value: "Suspicious Presentation" from dropdown list with name: "DOM_REP_REASON_CODE_PARENT"
    And I see following values in dropdown field
      | VALUE                                        | DROPDOWN FIELD NAME |
      | Branch distant from customer address         | DOM_REP_REASON_CODE |
      | Customer reluctant to provide information    | DOM_REP_REASON_CODE |
      | Identification concerns                      | DOM_REP_REASON_CODE |
      | Incomplete/Inconsistent customer information | DOM_REP_REASON_CODE |
      | Suspicious behaviour                         | DOM_REP_REASON_CODE |
    And I select value: "Hanne Ness ÅseVibstad Dødsbo, AB Number: BA86763" from multi-choice dropdown list with name: "DNB_REPORTING_EMPLOYEE"
    And I select value: "Norway Eiendom" from dropdown list: "ORGANIZATION_UNIT"
    And I click button with label: "Save"
    And I logout from application

    Examples:
      | domain                       |
      | AML                          |
      | AML - Suspicious Activity    |
      | AML - Manual                 |
      | AML - External               |
      | AML - External Employee      |
      | AML - Employee               |
      | CDD - Employee               |
      | CDD - Customer Acceptance    |
      | ODD - Employee               |
      | CDD - ODD                    |
      | WLM - Sanctions & PEP        |
      | WLM - Employee               |

  @DNBPLATMIG-1012
  Scenario: [AC S7] Want to be able to search for employees in DNB when filling out a name (would like suggestions of
  AB number candidates)
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "My Work->My Cases->Create AML Case" to call screen
    And I enter value: "test" to text field: "CASE_NARRATIVE"
    And I select value: "AML - Manual" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Denmark PB" from dropdown list with name: "ORGANIZATION_UNIT"
    And I select value: "Hanne Ness ÅseVibstad Dødsbo, AB Number: BA86763" from multi-choice dropdown list with name: "DNB_REPORTING_EMPLOYEE"
    And I select value: "Elnaz Åge-WillyLystad, AB Number: BA86761" from multi-choice dropdown list with name: "DNB_REPORTING_EMPLOYEE"
    And I click button with label: "Save"
    Then I see warning containing message: "You can only choose one employee from the list."
    And I logout from application