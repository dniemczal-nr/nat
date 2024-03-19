@all
@common_Prerequirements

  # Feature file dedicated for sending messages related to package Common. Sometimes there is a test fail,
  # because application doesn't process message before next scenario starts. This feature file's goal is preventing
  # such situations

Feature: Common - prerequirements

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @common_dbUpdate
  Scenario Outline: Running db update
    When I run DB update from file: "<fileName>"

    Examples:
      | fileName            |
      | DNBPLATMIG-5622.sql |

  @common_sendMessage
  Scenario Outline: Sending messages
    When I send "<number>" number of messages with name: "<fileName>"
    And I logout from application

    Examples:
      | number | fileName                  |
      # CustId: DNBPLATMIG5381
      | 1      | DNBPLATMIG-5381.xml       |
      # Relevant WLM - Filtering Transaction alerts
      | 20     | DNBPLATMIG-5546.xml       |
      # Alerts with SLA
      | 1      | DNBPLATMIG-5381_1.xml     |
      | 1      | DNBPLATMIG-5381_2.xml     |
      | 1      | DNBPLATMIG-5381_3.xml     |
      | 1      | DNBPLATMIG-5381_Test3.xml |