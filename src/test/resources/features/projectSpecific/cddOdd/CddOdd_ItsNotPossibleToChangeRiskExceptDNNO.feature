@all
@cddodd
@P2
@CddOdd_ChangeRiskExceptDNNO

Feature: [CDDODD][P2][DNBPLATMIG-5715] It's not possible to change risk from Change Risk button for all org units except DNNO

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @DNBPLATMIG-5715
  Scenario Outline: [AC S22] Validation for Personal and Corporate Customers from org unit out of DNNO (WLM Norway)
    When I unlock all entities
    And I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    And I click button with label: "Change Risk"
    # Popup
    And I select value: "<risk>" from dropdown list with name: "NEW_ASSIGNED_RISK_LEVEL_ID" in popup section
    And I enter value: "Changing risk to <risk>" to text field: "COMMENTS" in popup section
    And I click button with label: "Save" in popup section
    # Validation if risk changed correctly
    Then I see value: "<risk>" in field: "pairRight fieldspan_CDD_AssignedRiskLevel"
    # Customer CDD Risk History validation
    And I see following values in table
      | VALUE                   | FIELD NAME                 | ROW NUMBER | SECTION NAME              |
      | <risk>                  | cell_CDD_AssignedRiskLevel | 1          | Customer CDD Risk History |
      | Changing risk to <risk> | cell_CDD_Comment           | 1          | Customer CDD Risk History |
    And I logout from application

    Examples:
      # orgunit not DNNO, personal, current risk: High
      | custID      | risk      |
      | 0101070000A | Increased |
      | 0101070000A | Low       |
      | 0101070000A | Standard  |
      | 0101070000A | High      |
      # orgunit not DNNO, corporate, current risk: Low
      | 760105000   | Increased |
      | 760105000   | High      |
      | 760105000   | Standard  |
      | 760105000   | Low       |