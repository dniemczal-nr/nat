@all
@common
@P1
@GroupRolesPermissions

Feature: [BASE][P3] UserPermissions - AMLGroupUserPermissions

  Background:
    Given I open environment

  @DNBPLATMIG-3034
  Scenario: [AC S5] Fields in section ‘Main KYC/CDD Risk Factors’ on Alert Details screen are editable
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Administration->Authentication->Groups" to call screen
    And I clear filters on interactive section
    And I enter value: "Prg-NR_Agrmt_Banks_WLMRT_Payment-DNB" to filter field: "Group Name"
    And I click on link in row: "1" in field "NAME" in section name: "Groups"
    And I click element with label: "Roles"
    And I do not see following values in list
      | VALUE                           | list NAME |
      | DNB WLM Transaction Worklist    | ROLE_NAME |
      | DNB Link to Foreign Branch Case | ROLE_NAME |
    And I logout from application
    Then I am on login page



