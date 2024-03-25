@all
@cdd_odd
@P1
@Command_and_Control_Builder
Feature: [CDD][P1][DNBPLATMIG-2369][DNBPLATMIG-2403][DNBPLATMIG-2672][DNBPLATMIG-2768][DNBPLATMIG-2769][DNBPLATMIG-2770] CDD ODD - Command and Control groups

  Background:
    Given I open environment

  @DNBPLATMIG-2369
    @DNBPLATMIG-2403
    @DNBPLATMIG-2672
    @DNBPLATMIG-2768
    @DNBPLATMIG-2769
    @DNBPLATMIG-2770
  Scenario Outline: CDD and ODD Command and Control groups
    When I log into application by login: "<user>" and password: "Password1"
    Then I see warning containing message: "Your privileges do not allow you to view this screen."
    Then I see menu option: "Command And Control->Report Builder"
    And I select menu option: "Command And Control->Report Builder" to call screen
    Then I select value: "<value>" from dropdown list with name: "CHANNEL_ID"
    And I select value: "Alerts" from dropdown list with name: "DATASOURCE_ID"
    And I select value: "Count of Alerts" from dropdown list with name: "METRIC_ID"
    And I click button with label: "Plot"
    And I click on tab with label: "Detailed View"
    Then I see value: "<value>" in field: "cell_field" in the table
    And I logout from application

    Examples:
      | user              | value                     |
      | test_user_ccb_cdd | CDD - Customer Acceptance |
      | test_user_ccb_odd | CDD - ODD                 |
