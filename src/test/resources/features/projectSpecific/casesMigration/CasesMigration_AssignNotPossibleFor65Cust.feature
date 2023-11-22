@all
@casesMigration
@P2
@CM_AssignNotPossibleFor65Cust
Feature: [CASESMIGRATION][P2][DNBPLATMIG-4330] Cases Migration - Assign the selected alert for Case Owner' should be not possible to perform on migrated cases

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-4330_1
  Scenario Outline: [AC S12] Creating alerts and case
    When I send "1" number of messages with name: "DNBPLATMIG-4330_Cust65.xml"
    And I create "AML" alert on customer with id: "<custID>"
    And I create "AML" alert on customer with id: "<custID>"
    And I go to Customer with id: "<custID>"
    And I click on tab with part of label: "Summary"
    And I click on tab with part of label: "Cases"
    And I create new Case from Customer by toolbar button with caseNarrative: "AT COMMENT", type: "<caseType>", organizationUnit: "Norway PM"
    Then I see page with title: "EIM: <caseType> Case:"
    When I click Key Action button with label: "Assign"
    And I enter value: "<assignedToUser>" to text field: "USER_NAME"
    And I select value: "<distinguishedGroup>" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "cell_EIM_UserNameResults" in section name: "Matching Users"
    And I click button with label: "Save"
    And I logout from application

    Examples:
      | custID      | caseType     | assignedToUser   | distinguishedGroup               |
      | 11104804278 | AML - Manual | Aml Investigator | Prg-NR_Norway_LC_Altinn_Case-DNB |

  @DNBPLATMIG-4330_2
  Scenario Outline: [AC S12] Validating in All Alerts Page
    When I select menu option: "Group Work->All Alerts" to call screen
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
      | custName     | view               | alertID | columnName    |
      | Emilie Haavi | Watch List Manager | WCR%    | Subject Name  |
      | Emilie Haavi | Generic            | A*      | Main Customer |

  @DNBPLATMIG-4330_3
  Scenario Outline: [AC S12] Validating in Home Page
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
      | custName     |
      | Emilie Haavi |