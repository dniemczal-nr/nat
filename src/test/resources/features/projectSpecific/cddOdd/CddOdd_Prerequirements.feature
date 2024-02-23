@all
@cddOdd_Prerequirements

  # Feature file dedicated for sending messages related to package CddOdd. Sometimes there is a test fail,
  # because application doesn't process message before next scenario starts. This feature file's goal is preventing
  # such situations

Feature: Cases Migration - prerequirements

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @cddOdd_dbUpdate
  Scenario Outline: Running db update
    When I run DB update from file: "<fileName>"

    Examples:
      | fileName            |
      | DNBPLATMIG-5668.sql |

  @cddOdd_sendMessage
  Scenario Outline: Sending messages
    When I send "<number>" number of messages with name: "<fileName>"
    And I logout from application

    Examples:
      | number | fileName                        |
      # CustId: 4716KVH
      | 1      | DNBPLATMIG-4716_CustomerKVH.xml |
      # CustId: 111048042781
      | 1      | DNBPLATMIG-5211_Basic.xml       |
      # CustId: 111048042782
      | 1      | DNBPLATMIG-5211_LCGB.xml        |
      # CustId: 111048042783
      | 1      | DNBPLATMIG-5211_PBGB.xml        |
      | 1      | DNBPLATMIG-5211_SMGB.xml        |
      # here only Data Source is relevant
      | 1      | DNBPLATMIG-4463_LCGB.xml        |
      | 1      | DNBPLATMIG-4463_MAXX.xml        |
      | 1      | DNBPLATMIG-4463_PBDE.xml        |
      | 1      | DNBPLATMIG-4463_PBSE.xml        |
      | 1      | DNBPLATMIG-4463_SMDE.xml        |
      | 1      | DNBPLATMIG-4463_SMSE.xml        |
      | 1      | DNBPLATMIG-4463_AMNO.xml        |
      | 1      | DNBPLATMIG-4463_OTHR.xml        |
      | 1      | DNBPLATMIG-4463_PBFI.xml        |
      | 1      | DNBPLATMIG-4463_SMFI.xml        |
      | 1      | DNBPLATMIG-4463_SMGB.xml        |
      # CustId: 123456789XX with connected parties
      | 1      | DNBPLATMIG-5517_Customer.xml    |