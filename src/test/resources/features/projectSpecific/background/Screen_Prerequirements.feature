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
  Scenario Outline: Sending messages
    When I send "<number>" number of messages with name: "<fileName>"
    And I logout from application

    Examples:
      | number | fileName                      |
      # CustId: DNNO5015016
      | 1      | DNBPLATMIG-5056_Customer.xml  |
      # CustId: 3383tst01
      | 1      | DNBPLATMIG-4715_testData1.xml |
      # CustId: 02096044844_TEST_92 with alert
      | 1      | DNBPLATMIG-3397_Customer.xml  |
      | 1      | DNBPLATMIG-3397_Alert.xml     |
      # SWIFT_ISO data sources
      | 1      | DNBPLATMIG-3983_Denmark.xml   |
      | 1      | DNBPLATMIG-3983_Norway.xml    |
      | 1      | DNBPLATMIG-3983_Shanghai.xml  |
      | 1      | DNBPLATMIG-3983_Singapore.xml |
      | 1      | DNBPLATMIG-3983_UK.xml        |
      # SWIFT transactions
      | 7      | SWIFT_transaction_check.txt   |
      # DS_US alert
      | 1      | DNBPLATMIG-4706_DSUS.xml      |
      # CustId: 333333
      | 1      | DNBPLATMIG-4684.xml           |

  @screen_CreateCase
  Scenario Outline: Create case
    When I log into application by login: "<user>" and password: "<password>"
    And I create new Case with alternate identifier: "<altID>", type: "<type>", organizationUnit: "<orgUnit>"
    And I logout from application

    Examples:
      | user                           | password  | altID             | type                      | orgUnit        |
      | admin                          | password  | DNBES-16          | AML - Suspicious Activity | Denmark LC     |
      | dnb_norwegian_aml_investigator | Password1 | DNBES-19-1        | AML - Suspicious Activity | Norway Eiendom |
      | dnb_norwegian_aml_investigator | Password1 | DNBES-19-2        | AML - Suspicious Activity | Norway Eiendom |
      | admin                          | password  | DNBES-15          | AML - Suspicious Activity | Norway Eiendom |
      | admin                          | password  | DNBES-99          | AML - Suspicious Activity | Norway Eiendom |
      | admin                          | password  | DNBES-95          | AML - Suspicious Activity | Norway Eiendom |
      | admin                          | password  | DNBES-252         | AML - External Employee   | Norway Eiendom |
      | admin                          | password  | DNBES-286         | AML - Suspicious Activity | Norway Eiendom |
      | admin                          | password  | DNBES-273         | AML - Manual              | Norway Eiendom |
      | admin                          | password  | DNBES-261         | AML - Manual              | Norway Eiendom |
      | admin                          | password  | DNBES-13          | AML - Employee            | Norway Eiendom |
      | admin                          | password  | DNBPLATMIG-3434-1 | AML - Manual              | Norway PB      |
      | admin                          | password  | DNBPLATMIG-3434-2 | AML - Manual              | Norway PB      |

  @screen_CreateMinorGroup
  Scenario Outline: Create Minor Group
    When I log into application by login: "<user>" and password: "<password>"
    And I select menu option: "My Work->My Minor Groups->Create Minor Group" to call screen
    And I enter value: "<value>" to text field: "NAME"
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "<orgUnit>" from dropdown list with name: "ORGUNIT"
    And I enter value: "<description>" to text field: "DESCRIPTION"
    And I click button with label: "Save"
    And I logout from application

    Examples:
      | user  | password | value     | domain                  | orgUnit        | description |
      | admin | password | DNBES-252 | AML - External Employee | Norway Eiendom | DNBES-252   |
      | admin | password | DNBES-13  | AML - Employee          | Norway Eiendom | DNBES-13    |

  @screen_CreateAlert
  Scenario Outline: Create alert
    When I log into application by login: "<user>" and password: "<password>"
    And I create new Alert with alertDescription: "<description>", type: "<type>", organizationUnit: "<orgUnit>", score: "99"
    And I logout from application

    Examples:
      | user                         | password  | description         | type         | orgUnit        |
      | dnb_norwegian_aml_controller | Password1 | DNBPLATMIG-3341 AML | AML - Manual | Norway Markets |
      | admin                        | password  | DNBPLATMIG-3341 ODD | CDD - ODD    | Norway Markets |