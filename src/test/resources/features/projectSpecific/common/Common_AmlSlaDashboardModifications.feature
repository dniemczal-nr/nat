@all
@common
@P2
@Common_AmlSlaDashboardModifications

Feature: [DNBPLATMIG-5381] AML SLA Dashboard modifications

  Background:
    Given I open environment

  @DNBPLATMIG-5381
  Scenario Outline:  Sending message
    When I send "1" number of messages with name: "<fileName>"
    And I logout from application

    Examples:
      | fileName            |
      | DNBPLATMIG-5381.xml |