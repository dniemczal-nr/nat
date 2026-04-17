#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-739 -Dheadless=false


@snb_apps_93
@snb_apps_93_1.1.0
@SSSMP1VUIO-739
@snb_apps_93_004
@smoketesting

Feature: SSSMP1VUIO-739-Generate MX message and check the response properties

  Background:
    Given I open NetReveal Environment

  Scenario Outline: A test to check Test msg
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Test Message"
    And I select value: "GenericTransaction" from dropdown list with name: "DATA_SOURCE"
    And I enter test file: "testFiles/MxMessages/SSSMP1VUIO-739_Pain001.xml" to text field with Id: "SYSWLMAP_TestMessage__SYSWLMAP_TestMessage_MessageInput"
    And I click element by id: "Submit"
    And I wait for end of the processing
    And I see the following values in field-value pairs in "[class*='fieldspan_SYSWLMAP_TestMessage_ParsedMessage']"
      | Expected Key                 | Expected Value   |
      | charges_account_acc_currency | USD              |
      | charges_account_acc_name     | Account Name     |
      | charges_account_account      | [Acc123, Acc234] |
      | charges_account_address_ctry | [IE, US]         |
      | mti                          | CstmrCdtTrfInitn |
    Examples:

      | user  |
      | admin |