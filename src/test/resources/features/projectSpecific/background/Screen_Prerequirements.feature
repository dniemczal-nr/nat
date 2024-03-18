@all
@screen_Prerequirements

  # Feature file dedicated for sending messages related to package Screen. Sometimes there is a test fail,
  # because application doesn't process message before next scenario starts. This feature file's goal is preventing
  # such situations

Feature: Screen - prerequirements

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @screen_sendMessage
    @alamakota1
  Scenario Outline: Sending messages
    When I send "<number>" number of messages with name: "<fileName>"
    And I logout from application

    Examples:
      | number | fileName                      |
      # CustId: DNNO5015016
      | 1      | DNBPLATMIG_5056_Customer.xml  |
      # CustId: 3383tst01
      | 1      | DNBPLATMIG-4715_testData1.xml |
      # CustId: 02096044844_TEST_92 with alert
      | 1      | DNBPLATMIG-3397_Customer.xml  |
      | 1      | DNBPLATMIG-3397_Alert.xml     |
      # SWIFT_ISO data sources
      | 1      | DNBPLATMIG-3983_Denmark.xml   |
      | 1      | DNBPLATMIG-3983_Finland.xml   |
      | 1      | DNBPLATMIG-3983_Germany.xml   |
      | 1      | DNBPLATMIG-3983_Norway.xml    |
      | 1      | DNBPLATMIG-3983_Shanghai.xml  |
      | 1      | DNBPLATMIG-3983_Singapore.xml |
      | 1      | DNBPLATMIG-3983_Sweden.xml    |
      | 1      | DNBPLATMIG-3983_UK.xml        |
      # SWIFT transactions
      | 7      | SWIFT_transaction_check.txt   |
      # DS_US alert
      | 1      | DNBPLATMIG-4706_DSUS.xml      |