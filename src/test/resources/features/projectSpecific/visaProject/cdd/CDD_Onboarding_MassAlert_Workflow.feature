@Positive_Scenario @Visa_Regression @CDD_ONBOARDING_MASS_WORKFLOW @WFA_SINGLE @Visa_Workflows
Feature: Verify CDD onboarding mass alert workflow

  Background:
    Given I open NetReveal Environment

  @Outline_Cdd_Mass
  Scenario Outline: <jiraId> Verify CDD onboarding mass alert action (Assign)  workflow
    When I log into NetReveal as "test_b2bc_cdd_m_02"
    And I am on Main Menu
    And I open menu item: "Group Work->B2BC Initiate Onboarding"
    And I create "2" CDD onboarding alerts
    And I logout
    And I log into NetReveal as "test_b2bc_cdd_m_02"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts created today
    And I clear filters from Matching Alerts table on All Alerts Page
    And I filter a alert by alertType "CDD - Customer Acceptance B2BC" on All Alert Page
    And I Select "2" non locked alerts with status "<fromStatus>" on All Alerts Page
    And I click on 'Assign' Mass Action
    And I search and select for "B2BC CDD Manager 01 Test" user in "B2BC CDD Manager" group on the Search EIM User Page if user assigned is required "true"
    And I fill the comment, reason and hit save on "<reason>" and Comment screen
    Then I verify that alert is assign to the "B2BC CDD Manager 01 Test" on alert list page

    Examples:
      | jiraId     |  reason                         | fromStatus    |
      | VSAML-4465 |  Alert Requires Reallocation    |  Ready        |