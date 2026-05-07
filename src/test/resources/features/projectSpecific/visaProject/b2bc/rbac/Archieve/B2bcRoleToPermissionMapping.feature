#mvn clean verify -Dtags="@Visa_Regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

#@VisaRBAC @VisaRoleToPermissionMapping @VisaRoleToPermissionMapping_B2bc @Visa_Regression @Visa_B2BC @Visa_B2BC_RBAC

Feature: Role To Permission Mapping for B2BC Roles

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "test_b2bc_cba_01"

  Scenario Outline: <Jira Id> A test for asserting assigned permissions for a role are as expected for role: "<Role>"
    When I am on Main Menu
    And I open menu item: "Administration->Authorisation->Roles"
    And I search for role "<Role>" on Roles Page
    And I select a role with name: "<Role>" on Roles Page
    Then Validate Assigned permissions exactly match with expected permissions for role: "<Role>"

#    @Visa_KnownIssue @VSAML-3839
    Examples:
      | Jira Id    | Role                                             |
      | VSAML-1532 | VISA B2BC Sanctions Analyst Role                 |
      | VSAML-1530 | VISA B2BC Sanctions Manager Role                 |
      | VSAML-1529 | VISA B2BC Compliance Business Administrator Role |
      | VSAML-1531 | VISA B2BC Sanctions QA Role                      |
      | VSAML-1533 | VISA B2BC Sanctions Read Only Role               |
