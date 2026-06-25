@Positive_Scenario @Visa_Regression @CDD_ONBOARDING_SCREENS @Visa_Workflows
Feature: Verify CDD onboarding screens

  Background:
    Given I open NetReveal Environment

  @Outline_Cdd_Screens
  Scenario Outline: <jiraID>Verify visibility of Initiate Onboarding menu for different roles
    Given I log into NetReveal as "<role>"
    And I am on Main Menu
    And I open menu item: "Group Work->B2BC Initiate Onboarding"
    Then "B2BC Initiate Onboarding" menu visibility should be "<visibility>"
    And I logout
    Examples:
      | jiraID     | role               | visibility |
      | VSAML-4488 | test_b2bc_cdd_m_02 | visible    |
      | VSAML-4488 | test_b2bc_cdd_a_01 | visible    |

  Scenario: VSAML-4489 B2BC CDD Analyst initiates onboarding and creates alert
    When I log into NetReveal as "test_b2bc_cdd_a_02"
    And I am on Main Menu
    And I open menu item: "Group Work->B2BC Initiate Onboarding"
    And I create cdd onboarding alert
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I search alert by stored Alert ID
    Then I verify alert appears with correct Org Unit, Domain, Status
      | OrganizationUnit | B2BC                           |
      | TypeSubType      | CDD - Customer Acceptance B2BC |
      | Status           | Ready                          |
    And I logout


