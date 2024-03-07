@all
@casesMigration_Prerequirements

  # Feature file dedicated for sending messages related to package Cases Migration. Sometimes there is a test fail,
  # because application doesn't process message before next scenario starts. This feature file's goal is preventing
  # such situations

Feature: Cases Migration - prerequirements

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @casesMigration_sendMessages
  Scenario Outline: Sending message
    When I send "<number>" number of messages with name: "<fileName>"
    And I logout from application

    Examples:
      | number | fileName                   |
      # CustId: 11104804278
      | 1      | DNBPLATMIG-4330_Cust65.xml |
