@all
@common
@P2
@HomePageAllDomains
Feature: [BASE][P2][DNBPLATMIG-2345] Common - Permissions for Generic Home Page

  Background:
    Given I open environment

  @DNBPLATMIG-2345
    @DNBPLATMIG-1987
  Scenario Outline: [DNBPLATMIG-1987] AML, CDD and WLM Real Time Home Page
    When I log into application by login: "<user>" and password: "<password>"
    Then I see section with name: "<section>"
    And I do not see button with label: "Switch to Generic Homepage"
    And I logout from application

    Examples:
      | user       | password  | section      |
      | aml_dnb    | Password1 | AML Alerts   |
      | cdd_dnb    | Password1 | CDD Alerts   |
      | dnb_wlm_rt | Password1 | WLM Payments |

  @DNBPLATMIG-2345
  Scenario: ODD Home Page
    When I log into application by login: "odd_dnb" and password: "Password1"
    Then I click on tab with label: "ODD Alerts"
    Then I click on tab with label: "ODD SAR flagged"
    And I do not see button with label: "Switch to Generic Homepage"
    And I logout from application

  @DNBPLATMIG-2345
  Scenario:  WLM Batch Home Page
    When I log into application by login: "wlm_batch" and password: "Password1"
    Then I click on tab with label: "WLM Batch Alerts"
    Then I click on tab with label: "WLM Alerts CDD/ODD"
    Then I click on tab with label: "New Relationships To Evaluate"
    Then I click on tab with label: "Expired Relationships to Evaluate"
    And I do not see button with label: "Switch to Generic Homepage"
    And I logout from application

