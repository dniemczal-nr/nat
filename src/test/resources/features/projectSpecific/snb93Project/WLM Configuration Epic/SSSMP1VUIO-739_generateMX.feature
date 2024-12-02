#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa293 -Dcucumber.filter.tags=@snb_apps_93_RT


@snb_apps_93
@snb_apps_93_1.1.0
@SSSMP1VUIO-739

Feature: 001 Send test messages from test-message.xml and check if HIT as expected

  Background:
    Given I open NetReveal Environment

  Scenario Outline: A test to check Test msg
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Test Message"
    And I enter test file: "testFiles/MxMessages/SSSMP1VUIO-739_Pain001.xml" to text field with Id: "SYSWLMAP_TestMessage__SYSWLMAP_TestMessage_MessageInput"
    And I click element by id: "Submit"
    And I wait here for: "5" seconds
    And I see following values in specific field-value pair by CSS selector
      | CSS Selector                                                                                                                                                                                                         | Expected Key                 | Expected Value   |
      | #sectionContent-section2400 > form > table > tbody > tr.nowrap > td.sectionDetailRow.row-1.col-1 > span.pairRight.fieldspan_SYSWLMAP_TestMessage_ParsedMessage.captionAbove > span > table > tbody > tr:nth-child(1) | charges_account_acc_currency | USD              |
      | #sectionContent-section2400 > form > table > tbody > tr.nowrap > td.sectionDetailRow.row-1.col-1 > span.pairRight.fieldspan_SYSWLMAP_TestMessage_ParsedMessage.captionAbove > span > table > tbody > tr:nth-child(2) | charges_account_acc_name     | Account Name     |
      | #sectionContent-section2400 > form > table > tbody > tr.nowrap > td.sectionDetailRow.row-1.col-1 > span.pairRight.fieldspan_SYSWLMAP_TestMessage_ParsedMessage.captionAbove > span > table > tbody > tr:nth-child(3) | charges_account_account      | [Acc123, Acc234] |
      | #sectionContent-section2400 > form > table > tbody > tr.nowrap > td.sectionDetailRow.row-1.col-1 > span.pairRight.fieldspan_SYSWLMAP_TestMessage_ParsedMessage.captionAbove > span > table > tbody > tr:nth-child(4) | charges_account_address_ctry | [IE, US]         |
      | #sectionContent-section2400 > form > table > tbody > tr.nowrap > td.sectionDetailRow.row-1.col-1 > span.pairRight.fieldspan_SYSWLMAP_TestMessage_ParsedMessage.captionAbove > span > table > tbody > tr:nth-child(5) | mti                          | CstmrCdtTrfInitn |

    Examples:

      | user  | Message |
      | admin | <Document xmlns="urn:iso:std:iso:20022:tech:xsd:pain.001.001.09"><CstmrCdtTrfInitn><PmtInf><ChrgsAcct><Ccy>USD</Ccy><Nm>Account Name</Nm><Id><Othr><Id>Acc123</Id></Othr></Id><Prxy><Id>Acc234</Id></Prxy></ChrgsAcct><ChrgsAcctAgt><BrnchId><PstlAdr><Ctry>IE</Ctry></PstlAdr></BrnchId><FinInstnId><PstlAdr><Ctry>US</Ctry></PstlAdr></FinInstnId></ChrgsAcctAgt></PmtInf></CstmrCdtTrfInitn></Document>        |