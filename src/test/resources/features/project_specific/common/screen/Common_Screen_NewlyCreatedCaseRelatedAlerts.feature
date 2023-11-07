@all
@screen
@P2
@Common_NewlyCreatedCaseRelatedAlerts
Feature: [Common][P2][DNBPLATMIG-4107] Screen - Newly created 7.7 case should display related alerts

  Background:
    Given I open environment

  @DNBPLATMIG-4107
    @alamakota1
  Scenario Outline: [AC S12] Newly created 7.7 case should display related alerts
    When I log into application by login: "<user>" and password: "<password>"
    And I go to Customer with name: "<custName>"
    And I click on tab with label: "Alerts"
    Then I assert that there are at least "2" rows in section "All Alerts"
    And I remember the number of rows for section "All Alerts"
    When I click on tab with label: "Summary"
    And I create new Case from Customer by toolbar button with caseNarrative: "Test", type: "<caseType>", organizationUnit: "Norway PB"
    Then I see page with title: "EIM: <caseType> Case:"
    # Validation before closing the alert
    When I click on tab with part of label: "Related Alerts"
    Then I assert that number of rows did not change in section "Related Alerts"
    And I get the counter from tab "Related Alerts" and assert if it is correct
    When I click arrow icon button with hint: "Alerts, Accounts, Cards and Transactions" and choose text link: "Related Alerts"
    Then I assert that number of rows did not change in section "Related Alerts"
    When I click on first link in field "ALERT_IDENTIFIER" in section name: "Related Alerts" if field "STATUS" is not "Closed"
    Then I see page with title: "EIM: <caseType> Alert:"
#    # Closing the alert
    When I click Key Action button with label: "Close"
    And I close the Case from Key Action
    Then I assert that number of rows did not change in section "All Alerts"
    When I go to Case with name: "<caseName>"
    # Validation after closing the alert
    And I click on tab with part of label: "Related Alerts"
    Then I assert that number of rows did not change in section "Related Alerts"
    And I get the counter from tab "Related Alerts" and assert if it is correct
    # Workaround - choosing text link Related Alerts opens Related Alerts from Alert perspective and in test case it
    # should be from Case perspective. Choosing text link Cards, and then choosing Related Alerts tab returns the correct
    # table
    When I click element by id: "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnEntities3_spanicon"
    #When I click arrow icon button with hint: "Alerts, Accounts, Cards and Transactions" and choose text link: "Cards"
    And I click on tab with part of label: "Related Alerts"
    Then I assert that number of rows did not change in section "Related Alerts"
    And I logout from application

    Examples:
      | user  | password | custName      | caseType                  | caseName       |
      | admin | password | IGNACE IGNACE | AML - Suspicious Activity | IGNACE, IGNACE |