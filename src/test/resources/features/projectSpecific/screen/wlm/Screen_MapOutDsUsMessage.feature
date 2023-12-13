@all
@screen
@P1
@WLM_MapOutDsUsMessage

Feature: [WLM][P1][DNBPLATMIG-4706] Screen WLM - Map out whether the payment within DS_US is a IBIS domestic ACH IATs or a IBIS Canadian ACH

  Background:
    Given I open environment

  @DNBPLATMIG-4706
    @alamakota1
  Scenario Outline: [AC S14] Map out whether the payment within DS_US is a IBIS domestic ACH IATs or a IBIS Canadian ACH
    When I log into application by login: "admin" and password: "password"
    And I send "1" number of messages with name: "DNBPLATMIG-4706_DSUS.xml"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "DS_US" from dropdown list with name: "AT_DATASOURCE_ID"
    And I click button with label: "Search"
    Then I see following values in table
      | VALUE       | FIELD NAME            | ROW NUMBER | SECTION NAME        |
      | <messageID> | AT_MESSAGE_IDENTIFIER | 1          | Matching WLM Alerts |
    And I logout from application

    Examples:
      | messageID                      |
      | DSTEST#US#0#77881D5GGGFFFEFD#0 |