@all
@common
@P2
@UserCopyingPermissions
Feature: [USER][P2][DNBPLATMIG-1628] Processing - Copying Groups from User

  Background:
    Given I open environment

  @DNBPLATMIG-1628
  Scenario: [AC S3] Create a solution so that we're able to easily copy the permissions of one user to another
    When I log into application by login: "admin" and password: "password"
#  Copying groups from another user with empty list of groups
    And I create random user
    And I click element with label: "Groups"
    Then I click button with label: "Copy Groups From a Different User"
    And I enter value: "dnb_aml_analyst" to text field: "LOGIN"
    And I click button with label: "Submit"
    Then I see at least: "1" rows in section name: "Matching Users"
    And I click button with label: "Clear"
    And I enter value: "Norway" to text field: "LOCATION"
    And I click button with label: "Submit"
    Then I see at least: "1" rows in section name: "Matching Users"
    And I see value: "Norway" in field: "cell_DNB_CopyEffectivePermissions_Location" in row: "1" in section name: "Matching Users"
    And I click button with label: "Clear"
    And I enter value: "aml analyst" to text field: "USER_NAME"
    And I select value: "Prg-NR_Login-DNB" from dropdown list with name: "GROUP_ID"
    And I click button with label: "Submit"
    Then I see at least: "1" rows in section name: "Matching Users"
    And I click button with label: "Clear"
    And I enter value: "aml analyst" to text field: "USER_NAME"
    And I click button with label: "Submit"
    Then I see at least: "1" rows in section name: "Matching Users"
    And I see following values in table in section with following name
      | VALUE           | FIELD NAME                                                             | ROW NUMBER | SECTION NAME   |
      | aml             | cell_DNB_CopyEffectivePermissions_SearchUser_MatchingResults_FirstName | 1          | Matching Users |
      | analyst         | cell_DNB_CopyEffectivePermissions_SearchUser_MatchingResults_LastName  | 1          | Matching Users |
      | dnb_aml_analyst | cell_DNB_CopyEffectivePermissions_Login                                | 1          | Matching Users |
    When I click on link in row: "1" in field "cell_DNB_CopyEffectivePermissions_SearchUser_MatchingResults_View" in section name: "Matching Users"
    Then I see following values in table in section with following name
      | VALUE                                 | FIELD NAME                                             | ROW NUMBER | SECTION NAME                |
      | Prg-NR_AML_Scenario_Administrator-DNB | cell_DNB_CopyEffectivePermissions_SearchUser_NewGroups | 1          | Groups For User aml analyst |
      | Prg-NR_Lock_Manager-DNB               | cell_DNB_CopyEffectivePermissions_SearchUser_NewGroups | 2          | Groups For User aml analyst |
      | Prg-NR_Login-DNB                      | cell_DNB_CopyEffectivePermissions_SearchUser_NewGroups | 3          | Groups For User aml analyst |
      | Prg-NR_admin-DNB                      | cell_DNB_CopyEffectivePermissions_SearchUser_NewGroups | 4          | Groups For User aml analyst |
    And I see no rows in section name: "Current User Groups"
    When I click on link in row: "1" in field "cell_DNB_CopyEffectivePermissions_SearchUser_MatchingResults_UserName" in section name: "Matching Users"
#    Then I see text: "Are you sure you want to copy all the groups from aml analyst" in section: "Confirm"
    And I see following values in table in section with following name
      | VALUE                                 | FIELD NAME                                             | ROW NUMBER | SECTION NAME                |
      | Prg-NR_AML_Scenario_Administrator-DNB | cell_DNB_CopyEffectivePermissions_SearchUser_NewGroups | 1          | Groups For User aml analyst |
      | Prg-NR_Lock_Manager-DNB               | cell_DNB_CopyEffectivePermissions_SearchUser_NewGroups | 2          | Groups For User aml analyst |
      | Prg-NR_Login-DNB                      | cell_DNB_CopyEffectivePermissions_SearchUser_NewGroups | 3          | Groups For User aml analyst |
      | Prg-NR_admin-DNB                      | cell_DNB_CopyEffectivePermissions_SearchUser_NewGroups | 4          | Groups For User aml analyst |
    When I click button with label: "Save"
    Then I see success containing message: "Workflow action completed."
    And I see following values in dropdown field
      | VALUE                                 | DROPDOWN FIELD NAME |
      | Prg-NR_AML_Scenario_Administrator-DNB | LIST_TO             |
      | Prg-NR_Lock_Manager-DNB               | LIST_TO             |
      | Prg-NR_Login-DNB                      | LIST_TO             |
      | Prg-NR_admin-DNB                      | LIST_TO             |
    When I click element with label: "Audit Log"
    And I enter value: "Prg-NR_AML_Scenario_Administrator-DNB" to filter field: "Group/Role Action"
    Then I see following values in table in section with following name
      | VALUE  | FIELD NAME        | ROW NUMBER | SECTION NAME |
      | Modify | ACTION_NAME       | 1          | Audit Log    |
      | Group  | AUDIT_ENTITY_NAME | 1          | Audit Log    |
      | admin  | LOGIN             | 1          | Audit Log    |
      | Y      | IS_SUCCESSFUL     | 1          | Audit Log    |
    And I see part of value: "Prg-NR_AML_Scenario_Administrator-DNB" in field: " ROLE_GROUP_INFO" in row: "1" in section: "Audit Log"
    And I clear filters on interactive section
    And I enter value: "Prg-NR_Lock_Manager-DNB" to filter field: "Group/Role Action"
    Then I see following values in table in section with following name
      | VALUE  | FIELD NAME        | ROW NUMBER | SECTION NAME |
      | Modify | ACTION_NAME       | 1          | Audit Log    |
      | Group  | AUDIT_ENTITY_NAME | 1          | Audit Log    |
      | admin  | LOGIN             | 1          | Audit Log    |
      | Y      | IS_SUCCESSFUL     | 1          | Audit Log    |
    And I see part of value: "Prg-NR_Lock_Manager-DNB" in field: " ROLE_GROUP_INFO" in row: "1" in section: "Audit Log"
    And I clear filters on interactive section
    And I enter value: "Prg-NR_Login-DNB" to filter field: "Group/Role Action"
    Then I see following values in table in section with following name
      | VALUE  | FIELD NAME        | ROW NUMBER | SECTION NAME |
      | Modify | ACTION_NAME       | 1          | Audit Log    |
      | Group  | AUDIT_ENTITY_NAME | 1          | Audit Log    |
      | admin  | LOGIN             | 1          | Audit Log    |
      | Y      | IS_SUCCESSFUL     | 1          | Audit Log    |
    And I see part of value: "Prg-NR_Login-DNB" in field: " ROLE_GROUP_INFO" in row: "1" in section: "Audit Log"
    And I clear filters on interactive section
    And I enter value: "Prg-NR_admin-DNB" to filter field: "Group/Role Action"
    Then I see following values in table in section with following name
      | VALUE  | FIELD NAME        | ROW NUMBER | SECTION NAME |
      | Modify | ACTION_NAME       | 1          | Audit Log    |
      | Group  | AUDIT_ENTITY_NAME | 1          | Audit Log    |
      | admin  | LOGIN             | 1          | Audit Log    |
      | Y      | IS_SUCCESSFUL     | 1          | Audit Log    |
    And I see part of value: "Prg-NR_admin-DNB" in field: " ROLE_GROUP_INFO" in row: "1" in section: "Audit Log"
    And I clear filters on interactive section
#  Copying groups from another user with already added list of groups
    And I create random user with groups: "Prg-NR_Denmark_LC_CDD-DNB|Prg-NR_Denmark_LC_CDD_Dashboard-DNB"
    Then I click button with label: "Copy Groups From a Different User"
    And I enter value: "aml analyst" to text field: "USER_NAME"
    And I click button with label: "Submit"
    Then I see at least: "1" rows in section name: "Matching Users"
    And I see following values in table in section with following name
      | VALUE   | FIELD NAME                                                             | ROW NUMBER | SECTION NAME   |
      | aml     | cell_DNB_CopyEffectivePermissions_SearchUser_MatchingResults_FirstName | 1          | Matching Users |
      | analyst | cell_DNB_CopyEffectivePermissions_SearchUser_MatchingResults_LastName  | 1          | Matching Users |
    When I click on link in row: "1" in field "cell_DNB_CopyEffectivePermissions_SearchUser_MatchingResults_View" in section name: "Matching Users"
    Then I see following values in table in section with following name
      | VALUE                                 | FIELD NAME                                             | ROW NUMBER | SECTION NAME                |
      | Prg-NR_AML_Scenario_Administrator-DNB | cell_DNB_CopyEffectivePermissions_SearchUser_NewGroups | 1          | Groups For User aml analyst |
      | Prg-NR_Lock_Manager-DNB               | cell_DNB_CopyEffectivePermissions_SearchUser_NewGroups | 2          | Groups For User aml analyst |
      | Prg-NR_Login-DNB                      | cell_DNB_CopyEffectivePermissions_SearchUser_NewGroups | 3          | Groups For User aml analyst |
      | Prg-NR_admin-DNB                      | cell_DNB_CopyEffectivePermissions_SearchUser_NewGroups | 4          | Groups For User aml analyst |
    Then I see following values in table in section with following name
      | VALUE                               | FIELD NAME                                              | ROW NUMBER | SECTION NAME        |
      | Prg-NR_Denmark_LC_CDD-DNB           | cell_DNB_CopyEffectivePermissions_SearchUser_UserGroups | 1          | Current User Groups |
      | Prg-NR_Denmark_LC_CDD_Dashboard-DNB | cell_DNB_CopyEffectivePermissions_SearchUser_UserGroups | 2          | Current User Groups |
    When I click on link in row: "1" in field "cell_DNB_CopyEffectivePermissions_SearchUser_MatchingResults_UserName" in section name: "Matching Users"
#    Then I see text: "Are you sure you want to copy all the groups from aml analyst" in section: "Confirm"
    And I see following values in table in section with following name
      | VALUE                                 | FIELD NAME                                             | ROW NUMBER | SECTION NAME                |
      | Prg-NR_AML_Scenario_Administrator-DNB | cell_DNB_CopyEffectivePermissions_SearchUser_NewGroups | 1          | Groups For User aml analyst |
      | Prg-NR_Lock_Manager-DNB               | cell_DNB_CopyEffectivePermissions_SearchUser_NewGroups | 2          | Groups For User aml analyst |
      | Prg-NR_Login-DNB                      | cell_DNB_CopyEffectivePermissions_SearchUser_NewGroups | 3          | Groups For User aml analyst |
      | Prg-NR_admin-DNB                      | cell_DNB_CopyEffectivePermissions_SearchUser_NewGroups | 4          | Groups For User aml analyst |
    When I click button with label: "Save"
    Then I see success containing message: "Workflow action completed."
    And I see following values in dropdown field
      | VALUE                                 | DROPDOWN FIELD NAME |
      | Prg-NR_AML_Scenario_Administrator-DNB | LIST_TO             |
      | Prg-NR_Lock_Manager-DNB               | LIST_TO             |
      | Prg-NR_Login-DNB                      | LIST_TO             |
      | Prg-NR_admin-DNB                      | LIST_TO             |
      | Prg-NR_Denmark_LC_CDD-DNB             | LIST_TO             |
      | Prg-NR_Denmark_LC_CDD_Dashboard-DNB   | LIST_TO             |
    When I click element with label: "Audit Log"
    And I enter value: "Prg-NR_AML_Scenario_Administrator-DNB" to filter field: "Group/Role Action"
    Then I see following values in table in section with following name
      | VALUE  | FIELD NAME        | ROW NUMBER | SECTION NAME |
      | Modify | ACTION_NAME       | 1          | Audit Log    |
      | Group  | AUDIT_ENTITY_NAME | 1          | Audit Log    |
      | admin  | LOGIN             | 1          | Audit Log    |
      | Y      | IS_SUCCESSFUL     | 1          | Audit Log    |
    And I see part of value: "Prg-NR_AML_Scenario_Administrator-DNB" in field: " ROLE_GROUP_INFO" in row: "1" in section: "Audit Log"
    And I clear filters on interactive section
    And I enter value: "Prg-NR_Lock_Manager-DNB" to filter field: "Group/Role Action"
    Then I see following values in table in section with following name
      | VALUE  | FIELD NAME        | ROW NUMBER | SECTION NAME |
      | Modify | ACTION_NAME       | 1          | Audit Log    |
      | Group  | AUDIT_ENTITY_NAME | 1          | Audit Log    |
      | admin  | LOGIN             | 1          | Audit Log    |
      | Y      | IS_SUCCESSFUL     | 1          | Audit Log    |
    And I see part of value: "Prg-NR_Lock_Manager-DNB" in field: " ROLE_GROUP_INFO" in row: "1" in section: "Audit Log"
    And I clear filters on interactive section
    And I enter value: "Prg-NR_Login-DNB" to filter field: "Group/Role Action"
    Then I see following values in table in section with following name
      | VALUE  | FIELD NAME        | ROW NUMBER | SECTION NAME |
      | Modify | ACTION_NAME       | 1          | Audit Log    |
      | Group  | AUDIT_ENTITY_NAME | 1          | Audit Log    |
      | admin  | LOGIN             | 1          | Audit Log    |
      | Y      | IS_SUCCESSFUL     | 1          | Audit Log    |
    And I see part of value: "Prg-NR_Login-DNB" in field: " ROLE_GROUP_INFO" in row: "1" in section: "Audit Log"
    And I clear filters on interactive section
    And I enter value: "Prg-NR_admin-DNB" to filter field: "Group/Role Action"
    Then I see following values in table in section with following name
      | VALUE  | FIELD NAME        | ROW NUMBER | SECTION NAME |
      | Modify | ACTION_NAME       | 1          | Audit Log    |
      | Group  | AUDIT_ENTITY_NAME | 1          | Audit Log    |
      | admin  | LOGIN             | 1          | Audit Log    |
      | Y      | IS_SUCCESSFUL     | 1          | Audit Log    |
    And I see part of value: "Prg-NR_admin-DNB" in field: " ROLE_GROUP_INFO" in row: "1" in section: "Audit Log"
    And I clear filters on interactive section
    And I logout from application
