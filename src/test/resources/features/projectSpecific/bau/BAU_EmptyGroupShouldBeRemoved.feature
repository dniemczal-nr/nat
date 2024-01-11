@all
@bau
@P2
@BAU_EmptyGroupsShouldBeRemovedFromGui
  @alamakota1

Feature: [BAU][P2][DNBPLATMIG-5264] Group Prg-NR_Agrmt_Banks_Approver_Payment-DNB should not be visible

  Background:
    Given I open environment

    #This scenario used to be a part of validation following tickets: DNBPLATMIG-3251, DNBPLATMIG-3300
    # Now it's transferred to the validation of DNBPLATMIG-5264 ticket to not make confusions in maintenance

    @DNBPLATMIG-5264
  Scenario Outline: [AC S2][AC S3][DNBPLATMIG-5264] Validating if old group names are not present - <oldName>
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Administration->Authentication->Groups" to call screen
    And I enter value: "<oldGroupName>" to filter field: "Group Name"
    Then I see value: "No records found" in field: "dataTables_empty" in the table
    And I logout from application

    Examples:
      | oldGroupName                                 |
      | Prg-NR_Agrmt_Banks_Approver_Payment-DNB      |
      | Prg-NR_Agrmt_Banks_Payment-DNB               |
      | Prg-NR_Agrmt_Banks_Single_Lookup_Payment-DNB |