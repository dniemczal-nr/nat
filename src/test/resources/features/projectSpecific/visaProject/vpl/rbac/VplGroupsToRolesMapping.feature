#mvn clean verify -Dtags="@Visa_Regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@VisaRBAC @VisaGroupsToRolesMapping @VisaGroupsToRolesMapping_Vpl @Visa_Regression @Visa_Vpl @Visa_VPL_RBAC @Visa_Regression_Small

Feature: Groups To Roles Mapping for VPL Groups

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "test_vpl_cba_01"

  Scenario Outline: <Jira Id> A test for asserting assigned roles for "<Group>" group are as expected
    When I am on Main Menu
    And I open menu item: "Administration->Authentication->Groups"
    And I search group "<Group>" on Groups Page
    And I select a group with name: "<Group>" on Groups Page
    And I navigate to "Roles" tab in Group Details Page
    Then Validate Assigned Role, Domain and Organization Unit combination exactly matches with expected for group: "<Group>"

    @Visa_KnownIssue @VSAML-4348
    Examples:
      | Jira Id    | Group                                       |
      | VSAML-1562 | VPL Sanctions Manager Group                 |

    Examples:
      | Jira Id    | Group                                       |
      | VSAML-1560 | VPL Read Only Group                         |
      | VSAML-1558 | VPL Business Administrator Group            |
      | VSAML-1557 | VPL Compliance Business Administrator Group |
      | VSAML-1561 | VPL Sanctions Analyst Group                 |
      | VSAML-1559 | VPL QA/QC Group                             |


