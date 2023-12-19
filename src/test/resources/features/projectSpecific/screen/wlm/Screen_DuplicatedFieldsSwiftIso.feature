@all
@screen
@P2
@WLM_DuplicatedFieldsSwiftISO
Feature: [WLM][P2][DNBPLATMIG-3983] Screen WLM - Two new fields related to Swift ISO

  Background:
    Given I open environment

  @DNBPLATMIG-3983
  Scenario Outline: [AC S12] Sending messages
    When I log into application by login: "admin" and password: "password"
    And I send "1" number of messages with name: "<fileName>"
    And I logout from application

    Examples:
      | fileName                      |
      | DNBPLATMIG-3983_Denmark.xml   |
      | DNBPLATMIG-3983_Finland.xml   |
      | DNBPLATMIG-3983_Germany.xml   |
      | DNBPLATMIG-3983_Norway.xml    |
      | DNBPLATMIG-3983_Shanghai.xml  |
      | DNBPLATMIG-3983_Singapore.xml |
      | DNBPLATMIG-3983_Sweden.xml    |
      | DNBPLATMIG-3983_UK.xml        |

  @DNBPLATMIG-3983
  Scenario Outline: [AC S12] Two new fields related to Swift ISO
    When I log into application by login: "<user>" and password: "<password>"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Watch List Manager"
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<datasource>" from dropdown list with name: "AT_DATASOURCE_ID"
    And I click button with label: "Search"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching WLM Alerts"
    Then I see page with title: "EIM: Alert: WSR"
    When I click on tab with part of label: "Parsed Fields"
    Then I assert that values in the section: "Parsed Fields" are not duplicated
    And I logout from application


    Examples:
      | user  | password | datasource         |
      | admin | password | SWIFT_ISO_20022_CN |
      | admin | password | SWIFT_ISO_20022_DE |
      | admin | password | SWIFT_ISO_20022_DK |
      | admin | password | SWIFT_ISO_20022_FI |
      | admin | password | SWIFT_ISO_20022_GB |
      | admin | password | SWIFT_ISO_20022_NO |
      | admin | password | SWIFT_ISO_20022_SE |
      | admin | password | SWIFT_ISO_20022_SG |


