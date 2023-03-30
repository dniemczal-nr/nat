@all
@common
@P2
@CM_AssignNotPossibleFor65Cust
Feature: [CASESMIGRATION][P2] Screen - Assign the selected alert for Case Owner' should be not possible to perform on migrated cases

  Background:
    Given I open environment

  @DNBPLATMIG-4330
    @DNBPLATMIG-4330_1
  Scenario Outline: [AC S12] Assign the selected alert for Case Owner' should be not possible to perform on migrated cases - creating alerts and case
    When I log into application by login: "<user>" and password: "<password>"
    And I create "AML" alert on customer with id: "<custID>"
    And I create "AML" alert on customer with id: "<custID>"
    And I go to Customer with id: "<custID>"
    And I click on tab with part of label: "Summary"
    And I click on tab with part of label: "Cases"
    And I create new Case from Customer by toolbar button with caseNarrative: "AT COMMENT", type: "<caseType>", organizationUnit: "Norway PM"
    Then I see page with title: "EIM: <caseType> Case:"
    When I assign case to the user: "AML Investigator" from Case Details Page
    And I logout from application

    Examples:
      | user  | password | custID      | caseType     |
      | admin | password | 11104804278 | AML - Manual |

  @DNBPLATMIG-4330_2
  Scenario Outline: [AC S12] Assign the selected alert for Case Owner' should be not possible to perform on migrated cases - validating in All Alerts Page
    When I log into application by login: "<user>" and password: "<password>"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "<view>"
    And I enter value: "<alertID>" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    And I add column "<columnName>" to Table
    And I enter value: "<custName>" to filter field: "<columnName>"
    And I click icon button with hint: "Related Cases"
    Then I assert if following buttons are disabled
      | IDENTIFIER            | COLUMN NAME  | BUTTON TITLE                                | IS DISABLED | ROW |
      | Haavi, Emilie         | RelatedCases | Assign the selected alert to the Case Owner | N           | 1   |
      | (H) RANA RANA         | RelatedCases | Assign the selected alert to the Case Owner | Y           | 2   |
      | (H) Kalland, Ragnhild | RelatedCases | Assign the selected alert to the Case Owner | Y           | 3   |
      | (H) Haavi, Emilie     | RelatedCases | Assign the selected alert to the Case Owner | Y           | 4   |
    And I click icon button with hint: "Close" in popup section
    And I logout from application

    Examples:
      | user  | password | custName     | view               | alertID | columnName    |
      | admin | password | Emilie Haavi | Watch List Manager | WCR%    | Subject Name  |
      | admin | password | Emilie Haavi | Generic            | A*      | Main Customer |

  @DNBPLATMIG-4330_3
  Scenario Outline: [AC S12] Assign the selected alert for Case Owner' should be not possible to perform on migrated cases - validating in Home Page
    When I log into application by login: "<user>" and password: "<password>"
    Then I see page with title: "Home Page"
    When I click on tab with part of label: "AML Alerts"
    And I enter value: "<custName>" to filter field: "Main Customer"
    And I hove over element with title: "Related Cases"
    Then I assert if following buttons are disabled
      | IDENTIFIER            | COLUMN NAME  | BUTTON TITLE                                | IS DISABLED | ROW |
      | Haavi, Emilie         | RelatedCases | Assign the selected alert to the Case Owner | N           | 1   |
      | (H) RANA RANA         | RelatedCases | Assign the selected alert to the Case Owner | Y           | 2   |
      | (H) Kalland, Ragnhild | RelatedCases | Assign the selected alert to the Case Owner | Y           | 3   |
      | (H) Haavi, Emilie     | RelatedCases | Assign the selected alert to the Case Owner | Y           | 4   |
    And I logout from application
    Examples:
      | user  | password | custName     |
      | admin | password | Emilie Haavi |