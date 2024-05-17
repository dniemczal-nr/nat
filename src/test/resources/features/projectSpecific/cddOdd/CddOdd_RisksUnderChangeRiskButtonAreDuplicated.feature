@all
@P2
@CddOdd_RisksUnderChangeRiskBtnAreDuplicated

Feature: [CDDODD][P2][DNBPLATMIG-5701] CDDODD - Risks under Change Risk button are duplicated

  Background:
    Given I open environment

    # DNBPLATMIG-1308 covered by scenario below

  # Scenario is not valid anymore due to DNBPLATMIG-5994 and DNBPLATMIG-6096

  @DNBPLATMIG-5701
  Scenario Outline: Validation of risk duplication
    When I log into application by login: "admin" and password: "password"
    And I go to Customer with id: "<custID>"
    And I click on tab with label: "CDD Risk"
    And I click button with label: "Change Risk"
    Then I validate that values in dropdown with name: "NEW_ASSIGNED_RISK_LEVEL_ID" are not duplicated in popup section
    When I click button with label: "Cancel" in popup section
    And I logout from application

    Examples:
      | custID      |
     # personal
      | 0101070000A |
      # corporate
      | 760105000   |
    