@Positive_Scenario @Visa_Regression @CDD_ONBOARDING_SCREENS @Visa_Workflows
Feature: Verify CDD onboarding screens

  Background:
    Given I open NetReveal Environment

  @Outline_Cdd_Screens
  Scenario Outline: <jiraID> A test for asserting that the menu item: "<page>" "<isItemAvailable>" available, as expected for user: "<user>"
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    Then I assert that menu item: "<page>" "<isItemAvailable>" available
    When I open menu item: "<page>" - step "<isStepActive>" active
    Then I assert that the title of the page contains: "<title>" - step "<isStepActive>" active
    Examples:
      | jiraID    | user               | page                                 | title                    | isItemAvailable | isStepActive |
      | VSAML-4488| test_b2bc_cdd_m_02 | Group Work->B2BC Initiate Onboarding | B2BC Initiate Onboarding | is              | is           |
      | VSAML-4488| test_b2bc_cdd_a_01 | Group Work->B2BC Initiate Onboarding | B2BC Initiate Onboarding | is              | is           |

  Scenario: VSAML-4489 Verify B2BC CDD Analyst is able to creates B2BC Onboarding alert
    When I log into NetReveal as "test_b2bc_cdd_a_02"
    And I am on Main Menu
    And I open menu item: "Group Work->B2BC Initiate Onboarding"
    And I create cdd onboarding alert
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I search alert by stored Alert ID on allAlerts page
    Then I verify alert appears with correct Org Unit, Domain, Status
      | OrganizationUnit | B2BC                           |
      | TypeSubType      | CDD - Customer Acceptance B2BC |
      | Status           | Ready                          |

