#mvn clean verify -Dtags="@Visa_Regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@VisaRBAC @VisaGroupsToRolesMapping @VisaGroupsToRolesMapping_B2bc @Visa_Regression @Visa_B2BC @Visa_B2BC_RBAC @Visa_Regression_Small

Feature: Groups To Roles Mapping for B2BC Groups

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "test_b2bc_cba_01"

  Scenario Outline: <Jira Id> A test for asserting assigned roles for "<Group>" group are as expected
    When I am on Main Menu
    And I open menu item: "Administration->Authentication->Groups"
    And I search group "<Group>" on Groups Page
    And I select a group with name: "<Group>" on Groups Page
    And I navigate to "Roles" tab in Group Details Page
    Then Validate Assigned Role, Domain and Organization Unit combination exactly matches with expected for group: "<Group>"

    Examples:
      | Jira Id    | Group                                        |
      | VSAML-1540 | B2BC Read Only Group                         |
      | VSAML-1539 | B2BC Compliance Business Administrator Group |
      | VSAML-1543 | B2BC QA/QC Group                             |
      | VSAML-1541 | B2BC Sanctions Analyst Group                 |

    @Visa_KnownIssue @VSAML-4348
    Examples:
      | Jira Id    | Group                                        |
      | VSAML-1542 | B2BC Sanctions Manager Group                 |


