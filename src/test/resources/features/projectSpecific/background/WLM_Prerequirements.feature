@all
@wlm_Prerequirements

  # Feature file dedicated for sending messages related to package WLM. Sometimes there is a test fail,
  # because application doesn't process message before next scenario starts. This feature file's goal is preventing
  # such situations

Feature: WLM - prerequirements

  Background:
    Given I open environment
    And I log into application by login: "admin" and password: "password"

  @wlm_sendMessage
  Scenario Outline: Sending messages
    When I send "<number>" number of messages with name: "<fileName>"
    And I logout from application

    Examples:
      | number | fileName                                    |
      # Alert with datasource: SWIFT_DE sent in smoke tests
      # CustId: 4297Close
      | 1      | DNBPLATMIG-4297_Close.xml                   |
       # CustId: 4297DisproveOnlyPEP
      | 1      | DNBPLATMIG-4297_Disprove_OnlyPEP.xml        |
       # CustId: 4297DisproveOnlySanctions
      | 1      | DNBPLATMIG-4297_Disprove_OnlySanctions.xml  |
       # CustId: 4297DisproveOnlySP
      | 1      | DNBPLATMIG-4297_Disprove_OnlySELFPEP.xml    |
       # CustId: 4297MatchOnlyPEP
      | 1      | DNBPLATMIG-4297_Match_OnlyPEP.xml           |
       # CustId: 4297MatchOnlySP
      | 1      | DNBPLATMIG-4297_Match_OnlySELFPEP.xml       |
      # msg id: Real test
      | 20     | DNBPLATMIG-5586_Alert1.xml                  |
      | 20     | DNBPLATMIG-5586_Alert2.xml                  |
      # CustName: Henrik Lundqvist
      | 1      | DNBPLATMIG-4621_Cust.xml                    |
      # CustId: 123456789
      | 1      | DNBPLATMIG-5440.xml                         |
      # CustId: 4779OnlyPEPForWlmBatch
      | 1      | DNBPLATMIG-4779_OnlyPEPForWlmBatch.xml      |
      # CustId: 02096044844_TEST_999
      | 1      | DNBPLATMIG-4786_Customer.xml                |
      # CustId: 123456777LF
      | 1      | DNBPLATMIG-5541_SanctionPEPSLFPEP.xml       |
      # CustId: DNBPLATMIG43251
      | 1      | DNBPLATMIG-4325_bothPEPandSELFPEP.xml       |
      # CustId: DNBPLATMIG43252
      | 1      | DNBPLATMIG-4325_bothPEPandSELFPEP_2.xml     |
      # CustId: DNBPLATMIG2161 Customer with PEP Alert
      | 1      | DNBPLATMIG-2161_CustAndPEPAlert.xml         |
      # WLM Payment alert with I/O - I
      | 1      | DNBPLATMIG-5699_Message_Transaction_In.xml  |
      # WLM Payment alert with I/O - O
      | 1      | DNBPLATMIG-5699_Message_Transaction_Out.xml |

  @wlm_CreateCase
  Scenario Outline: Create case
    When I log into application by login: "<user>" and password: "<password>"
    And I create new Case with alternate identifier: "<altID>", type: "<type>", organizationUnit: "<orgUnit>"
    And I logout from application

    Examples:
      | user  | password | altID             | type                  | orgUnit        |
      | admin | password | DNBPLATMIG-3264   | WLM - Sanctions & PEP | Norway Eiendom |
      | admin | password | DNBPLATMIG-2835-1 | WLM - Sanctions & PEP | Norway LC      |
      | admin | password | DNBPLATMIG-2835-2 | WLM - Sanctions & PEP | Norway LC      |