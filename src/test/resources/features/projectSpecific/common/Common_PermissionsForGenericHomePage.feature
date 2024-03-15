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
    And I change user: "<user>" settings if there is force change password screen
    Then I see section with name: "<section>"
    But I do not see button with label: "Switch to Generic Homepage"
    And I logout from application

    Examples:
      | user       | password  | section      |
      | aml_dnb    | Password1 | AML Alerts   |
      | cdd_dnb    | Password1 | CDD Alerts   |
      | dnb_wlm_rt | Password1 | WLM Payments |

  @DNBPLATMIG-2345
  Scenario Outline: ODD Home Page
    When I log into application by login: "<user>" and password: "Password1"
    And I change user: "<user>" settings if there is force change password screen
    And I click on tab with label: "ODD Alerts"
    And I click on tab with label: "ODD SAR flagged"
    Then I do not see button with label: "Switch to Generic Homepage"
    And I logout from application

    Examples:
      | user    |
      | odd_dnb |

  @DNBPLATMIG-2345
  Scenario Outline:  WLM Batch Home Page
    When I log into application by login: "<user>" and password: "Password1"
    And I click on tab with label: "WLM Batch Alerts"
    And I click on tab with label: "WLM Alerts CDD/ODD"
    And I click on tab with label: "New Relationships To Evaluate"
    And I click on tab with label: "Expired Relationships to Evaluate"
    Then I do not see button with label: "Switch to Generic Homepage"
    And I logout from application

    Examples:
      | user    |
      | odd_dnb |


