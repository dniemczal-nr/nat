@all
@common
@aml
@P2
@AlertCommentCopiedToCase
Feature: [AML][P2] Processing - Alert comment copied to Case

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"
    And I create new Alert with alertDescription: "Automated Test", type: "AML - Manual", organizationUnit: "Norway Eiendom", score: "99"
    And I click AML Key Action button with label: "Reassign"

  @DNBPLATMIG-459
    @DNBPLATMIG-2154
  Scenario Outline: [DNBPLATMIG-459][DNBPLATMIG-2154] Link to New Case
    When I select value: "Other" from dropdown list with name: "REASON_CODE"
    And I enter value: "Test assign" to text field: "COMMENT"
    And I click button with label: "Save"
    And I enter value: "%test 1%" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I wait here for: "2" seconds
    And I select tab: "Audit" in Assemble and View Alert Information menu
    Then I see value: "Test assign" in field: "cell_EIM_AuditComment" in row: "1" in section id: "EIM_AlertAuditLogResults"
    And I see value: "Other" in field: "cell_EIM_AuditReason" in row: "1" in section id: "EIM_AlertAuditLogResults"
    When I click AML Key Action button with label: "Reassign"
    And I select value: "Alert Ready for Treatment" from dropdown list with name: "REASON_CODE"
    And I enter value: "<value>" to text field: "COMMENT"
    And I click button with label: "Save"
    And I enter value: "%test 1%" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I wait here for: "2" seconds
    Then I see value: "<value>" in field: "cell_EIM_AuditComment" in row: "1" in section id: "EIM_AlertAuditLogResults"
    And I see value: "Alert Ready for Treatment" in field: "cell_EIM_AuditReason" in row: "1" in section id: "EIM_AlertAuditLogResults"
    When I click on link with text: "Alert Details"
    And I click AML Key Action button with label: "Link To New Case"
    And I select value: "Cash" from dropdown list with name: "DOM_REP_REASON_CODE_PARENT"
    Then I see following values in dropdown field
      | VALUE                           | DROPDOWN FIELD NAME |
      | Large cash deposit amount(s)    | DOM_REP_REASON_CODE |
      | Large cash withdrawal amount(s) | DOM_REP_REASON_CODE |
      | Large volume of cash deposits   | DOM_REP_REASON_CODE |
      | Multiple cash deposits          | DOM_REP_REASON_CODE |
      | Multiple cash withdrawals       | DOM_REP_REASON_CODE |
      | Unusual foreign exchange        | DOM_REP_REASON_CODE |
    When I select value: "Cheque" from dropdown list with name: "DOM_REP_REASON_CODE_PARENT"
    Then I see following values in dropdown field
      | VALUE                                   | DROPDOWN FIELD NAME |
      | Large cheque transaction amount(s)      | DOM_REP_REASON_CODE |
      | Large volume of cheque transactions     | DOM_REP_REASON_CODE |
      | Multiple cheques from different sources | DOM_REP_REASON_CODE |
    When I select value: "Deposits" from dropdown list with name: "DOM_REP_REASON_CODE_PARENT"
    Then I see following values in dropdown field
      | VALUE                             | DROPDOWN FIELD NAME |
      | Deposit(s) from high risk country | DOM_REP_REASON_CODE |
      | Multiple Branches                 | DOM_REP_REASON_CODE |
      | Unusual safe deposit box activity | DOM_REP_REASON_CODE |
      | Unusually high deposit amount(s)  | DOM_REP_REASON_CODE |
      | Unusually high deposit volume     | DOM_REP_REASON_CODE |
    When I select value: "Other" from dropdown list with name: "DOM_REP_REASON_CODE_PARENT"
    Then I see following values in dropdown field
      | VALUE               | DROPDOWN FIELD NAME |
      | Intended Use breach | DOM_REP_REASON_CODE |
      | Tip off             | DOM_REP_REASON_CODE |
    When I select value: "Suspicious Presentation" from dropdown list with name: "DOM_REP_REASON_CODE_PARENT"
    Then I see following values in dropdown field
      | VALUE                                        | DROPDOWN FIELD NAME |
      | Branch distant from customer address         | DOM_REP_REASON_CODE |
      | Customer reluctant to provide information    | DOM_REP_REASON_CODE |
      | Identification concerns                      | DOM_REP_REASON_CODE |
      | Incomplete/Inconsistent customer information | DOM_REP_REASON_CODE |
      | Suspicious behaviour                         | DOM_REP_REASON_CODE |
    And I see value: "<value>" in text field: "CASE_NARRATIVE"
    When I click button with label: "Save"
    Then I see value: "<value>" in text field: "CASE_NARRATIVE"
    When I logout from application
    Then I am on login page

    Examples:
      | value              |
      | Test for treatment |

  @DNBPLATMIG-459
  Scenario Outline: [DNBPLATMIG-459] Toolbar button
    When I select value: "Re-assign in absence" from dropdown list with name: "REASON_CODE"
    And I enter value: "Re-assign in absence test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I enter value: "%test 1%" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I select tab: "Audit" in Assemble and View Alert Information menu
    Then I see value: "Re-assign in absence test" in field: "cell_EIM_AuditComment" in row: "1" in section id: "EIM_AlertAuditLogResults"
    And I see value: "Re-assign in absence" in field: "cell_EIM_AuditReason" in row: "1" in section id: "EIM_AlertAuditLogResults"
    When I click AML Key Action button with label: "Reassign"
    And I select value: "Other" from dropdown list with name: "REASON_CODE"
    And I enter value: "<value>" to text field: "COMMENT"
    And I click button with label: "Save"
    And I enter value: "%test 1%" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I select tab: "Audit" in Assemble and View Alert Information menu
    Then I see value: "<value>" in field: "cell_EIM_AuditComment" in row: "1" in section id: "EIM_AlertAuditLogResults"
    And I see value: "Other" in field: "cell_EIM_AuditReason" in row: "1" in section id: "EIM_AlertAuditLogResults"
    And I click on link with text: "Alert Details"
    When I run test for following jira stories: "DNBPLATMIG-5115"
    And I click icon button with hint: "Create New Case"
    Then I see value: "New Case" in text field: "CASE_NAME"
    When I enter value: "text" to text field: "CASE_NARRATIVE"
    And I click button with label: "Save"
    Then I see value: "text" in field: "CASE_NARRATIVE"
    When I logout from application
    Then I am on login page

    Examples:
      | value      |
      | other test |

  @DNBPLATMIG-622
  Scenario Outline: [DNBPLATMIG-622] One click
    When I select value: "Other" from dropdown list with name: "REASON_CODE"
    And I enter value: "<value>" to text field: "COMMENT"
    And I click button with label: "Save"
    And I enter value: "%test 1%" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I select tab: "Audit" in Assemble and View Alert Information menu
    Then I see value: "<value>" in field: "cell_EIM_AuditComment" in row: "1" in section id: "EIM_AlertAuditLogResults"
    And I see value: "Other" in field: "cell_EIM_AuditReason" in row: "1" in section id: "EIM_AlertAuditLogResults"
    When I click AML Key Action button with label: "Reassign"
    And I select value: "Re-assign in absence" from dropdown list with name: "REASON_CODE"
    And I enter value: "Re-assign in absence test" to text field: "COMMENT"
    And I click button with label: "Save"
    And I enter value: "%test 1%" to text field: "USER_NAME"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_AlertUserNameResults" in section name: "Matching Users"
    And I select tab: "Audit" in Assemble and View Alert Information menu
    Then I see value: "Re-assign in absence test" in field: "cell_EIM_AuditComment" in row: "1" in section id: "EIM_AlertAuditLogResults"
    And I see value: "Re-assign in absence" in field: "cell_EIM_AuditReason" in row: "1" in section id: "EIM_AlertAuditLogResults"
    And I click on link with text: "Alert Details"
    And I create new Case from Alert by one click with type: "AML - Manual"
    And I run test for following jira stories: "DNBPLATMIG-5115"
    Then I see value: "Re-assign in absence test" in field: "CASE_NARRATIVE"
    When I clear step specific jiras
    And I logout from application
    Then I am on login page

    Examples:
      | value      |
      | other test |