@all
@common
@P1
@DashboardPermissionCDD_ODD

Feature: [BASE][P1][DNBPLATMIG-1992][DNBPLATMIG-1348][DNBPLATMIG-1343][DNBPLATMIG-1345][DNBPLATMIG-1346][DNBPLATMIG-1996] Test for only "AML" and "CDD - ODD" Alerts available in Alerts dashboards

  Background:
    Given I open environment

  @DNBPLATMIG-1992
    @DNBPLATMIG-1348
    @DNBPLATMIG-1343
    @DNBPLATMIG-1345
    @DNBPLATMIG-1346
    @DNBPLATMIG-1996
  Scenario Outline: Visibility of <value> in tokenized list
    When I log into application by login: "<user>" and password: "<password>"
    And I select menu option: "Dashboards->Alerts dashboards->Alerts Dashboard" to call screen
    And I click section with label: "Alert Attributes"
    And I select value: "<value>" from tokenized list with name: "EIM__AlertsDashboardTypeSubType_tokenised_dropdown_EIM_AlertsDashboardSearch_select_tokenised_chosen"
    And I logout from application

    Examples:
      | user           | password  | value        |
      | aml_dashboard  | Password1 | AML - Manual |
      | odd_dashboards | Password1 | CDD - ODD    |