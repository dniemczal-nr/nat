@Positive_Scenario @Visa_Regression @CDD_ONBOARDING_MASS_WORKFLOW @WFA_SINGLE @Visa_Workflows
Feature: Verify CDD onboarding mass alert workflow

  Background:
    Given I open NetReveal Environment

  @Outline_Cdd_Mass
  Scenario Outline: <jiraId> Verify CDD onboarding mass alert workflow
    When I log into NetReveal as "test_b2bc_cdd_m_02"
    And I am on Main Menu
    And I open menu item: "Group Work->B2BC Initiate Onboarding"
    And I create "2" CDD onboarding alerts
    Then I logout
    When I log into NetReveal as "test_b2bc_cdd_m_02"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field     | value      |
      | Date From | 23/06/2026 |
    And I clear filters from Matching Alerts table on All Alerts Page
    And I Select "2" non locked alerts with status "<fromStatus>" on All Alerts Page
    And I click on 'Assign' Mass Action
    And I search and select for "" user in "B2BC CDD Manager" group on the Search EIM User Page if user assigned is required "true"
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    Then I verify that alert is assign to the "B2BC CDD Manager 01 Test" on alert list page

    Examples:
      | jiraId     |  reason                         | fromStatus    | alertType |
      | VSAML-4465 |  Alert Requires Reallocation    |  Ready        | CDD - Customer Acceptance B2BC |