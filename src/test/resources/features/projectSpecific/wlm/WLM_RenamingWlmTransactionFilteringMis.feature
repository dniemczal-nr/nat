@all
@wlm
@P2
@WLM_RenamingWlmTransactionFilteringMis

Feature: [WLM][P2][DNBPLATMIG-5651] WLM - WLM - Transaction Filtering MIS Alerts dashboard header should be renamed as WLM - Transaction Filtering MIS Alerts Admin dashboard

  Background:
    Given I open environment

  @DNBPLATMIG-5651
  Scenario Outline: Validation if <pageTitle> is visible
    When I log into application by login: "<user>" and password: "Password1"
    And I select menu option: "Dashboards->Alerts dashboards-><pageTitle>" to call screen
    Then I see page with title: "<pageTitle>"
    And I logout from application

    Examples:
      | user            | pageTitle                                    |
      | dnb_aml_analyst | WLM - Transaction Filtering MIS Alerts Admin |