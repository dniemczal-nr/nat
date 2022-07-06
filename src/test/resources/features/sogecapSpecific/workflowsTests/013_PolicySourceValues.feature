#mvn clean verify -Dcucumber.filter.tags="@SOG_010_WFCustomerRisque" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsWorkflow
@SOG_013_WFPolicySearchValues
@screenshot

Feature: Sogecap Specific - 013 - Workflow Policy Search - List of Policy Status

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Workflow Policy Search - List of Policy Status
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Policies"
    Then I see value: "EN VIGUEUR" in field: "INS_SearchPolicy__POLICY_STATUS_CODE"
    And I see value: "RENONCE" in field: "INS_SearchPolicy__POLICY_STATUS_CODE"
    And I see value: "SORTIE TECHNIQUE" in field: "INS_SearchPolicy__POLICY_STATUS_CODE"
    And I see value: "TERMINE" in field: "INS_SearchPolicy__POLICY_STATUS_CODE"

    Examples:
      | user              |
      | test_analyste_lab |