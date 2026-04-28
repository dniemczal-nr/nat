#mvn clean verify -Dtags="@Visa_Regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

#@VisaRBAC @VisaRoleToPermissionMapping @VisaRoleToPermissionMapping_Vpl @Visa_VPL @Visa_Regression @Visa_VPL_RBAC

Feature: Role To Permission Mapping for VPL Roles

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "test_vpl_cba_01"

  Scenario Outline: <Jira Id> A test for asserting assigned permissions for a role are as expected for role: "<Role>"
    When I am on Main Menu
    And I open menu item: "Administration->Authorisation->Roles"
    And I search for role "<Role>" on Roles Page
    And I select a role with name: "<Role>" on Roles Page
    Then Validate Assigned permissions exactly match with expected permissions for role: "<Role>"

    Examples:
      | Jira Id    | Role                                            |
      | VSAML-1625 | VISA VPL Sanctions Analyst Role                 |
      | VSAML-1550 | VISA VPL Sanctions Manager Role                 |
      | VSAML-1549 | VISA VPL Compliance Business Administrator Role |
      | VSAML-1551 | VISA VPL Sanctions QA Role                      |
      | VSAML-1568 | VISA VPL Sanctions Read Only Role               |
      | VSAML-1552 | VISA VPL Business Administrator Role            |
