#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-513 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.dev.ui.1.fs.caws.local -Dapplication.port=9080

@NetReveal
@NetRevealSanity
@NetRevealLogin
@SSSMP1VUIO-513

Feature: pacs.008.001.08 message parsing on WLM Test Message screen for ThrdRmbrsmentAgt entity

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Use the WLM Test Message screen to test message parsing for pacs.008.001.08 ThrdRmbrsmentAgt entity
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Test Message"
    And I enter test file: "testFiles/MxMessages/SSSMP1VUIO-513_pacs.008.001.08_ThrdRmbrsmentAgt.xml" to text field with Id: "SYSWLMAP_TestMessage__SYSWLMAP_TestMessage_MessageInput"
    And I click button with label: "Submit"
    #Then I assert that I can see any element with text "3rd_reimbursement_agent_acc_currency"
    Then I assert that I can see any element with text "3rd_reimbursement_agent_acc_currency"
    #Then I compare value: "3rd_reimbursement_agent_acc_currency" with: "THB"
    And I search


    @OOTB_Sanity
    Examples:
      | user  |
      | admin |