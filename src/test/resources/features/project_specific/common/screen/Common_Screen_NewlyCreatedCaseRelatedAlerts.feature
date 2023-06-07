@all
@screen
@P2
@Common_NewlyCreatedCaseRelatedAlerts
Feature: [Common][P2][DNBPLATMIG-4107] Screen - Newly created 7.7 case should display related alerts

  Background:
    Given I open environment

  @DNBPLATMIG-4107
  Scenario Outline: [AC S12] Newly created 7.7 case should display related alerts
    When I log into application by login: "<user>" and password: "<password>"
    And I go to Customer with name: "<custName>"
    And I click on tab with label: "Alerts"
    Then I assert that there are at least "2" rows in section "All Alerts"
    And I remember the number of rows for section "All Alerts"
    When I click on tab with label: "Summary"
    And I create new Case from Customer by toolbar button with caseNarrative: "Test", type: "<caseType>", organizationUnit: "Norway PB"
    Then I see page with title: "EIM: <caseType> Case:"
    When I click on tab with part of label: "Related Alerts"
    Then I assert that number of rows did not change in section "Related Alerts"
    And I get the counter from tab "Related Alerts" and assert if it is correct
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Related Alerts" if field "STATUS" is not "Closed"
    Then I see page with title: "EIM: <caseType> Alert:"
    And I click Key Action button with label: "Close"
    And I close the Case from Key Action
    And I click on link with text: "<custID>"
    And I select current date from
    #And I enter today's date into the field with name "Created On From" from section with name "Cases"
    And I click on first link in field "CASE_NAME" in section name: "Cases"
    Then I see page with title: "EIM: <caseType> Case:"
    When I click on tab with part of label: "Related Alerts"
    Then I assert that number of rows did not change in section "Related Alerts"
    And I get the counter from tab "Related Alerts" and assert if it is correct
    And I logout from application

    Examples:
      | user  | password | custName          | custID      | caseType                  |
      | admin | password | IGNACE IGNACE     | 25701050000 | AML - Suspicious Activity |