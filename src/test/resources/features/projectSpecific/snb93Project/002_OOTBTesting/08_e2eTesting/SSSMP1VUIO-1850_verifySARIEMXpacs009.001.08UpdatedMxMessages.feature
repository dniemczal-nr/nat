#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-1850 -Dheadless=false


@snb_apps_93
@snb_apps_93_1.8.0
@SSSMP1VUIO-1850
@snb_apps_93_002
@snb_apps_93_mqe2e

Feature: SSSMP1VUIO-1850 SARIEMX pacs.009.001.08 MxMessages Duplicates Removed

  Background:
    Given I open NetReveal Environment

  Scenario: A test to check if RT messages sent from file are properly processed to generate alerts
    When I prepare a raw WLM TF message from SVN file "SSSMP1VUIO-1850_testMessage.xml"
    And I send the prepared WLM TF message for IMI CIB on queue "SNB.TO.NETREVEAL"
    And I wait for end of the processing
    And I save the WLM TF response on queue "SNB.FROM.NETREVEAL.1"
    And I save the response to file "testFiles/MxMessages/sanity/messages/1850mxMessage.xml.out"
    And I read the checks from the response file and confirm HIT for first <value> tags "testFiles/MxMessages/sanity/messages/1850mxMessage.xml.out"
    And I remember the transaction ID from the response file "testFiles/MxMessages/sanity/messages/1850mxMessage.xml.out"

  Scenario Outline: Test Parsed Fields and Ensure No Duplicates Mapped
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Worklist"
    And I wait for end of the processing
    And I click element by id: "SNB_WLM_TransactionWorklist_SelectedTransactionstab"
    And I search for the remembered transaction ID in the Message Id field
    And I wait for end of the processing
    And I open first Active Transaction on Transaction Worklist Page
    And I open Alert number "1" on Transaction Worklist Page
    And I wait for end of the processing
    And I click element by id: "WLM_SwiftMessageInfo_EimInt_GTtab"
    Then I see the following values in field-value pairs in table with id "WLM_SwiftMessageInfo_EimInt_GT"
      | Expected Key                  | Expected Value                                                                                       |
      | header_msg_id                 | MSGID20230101ABC123                                                                                  |
      | transaction_reference         | INSTRID123                                                                                           |
      | endtoendid                    | E2EID123                                                                                             |
      | interbank_settlement_amount   | 100                                                                                                  |
      | interbank_settlement_currency | EUR                                                                                                  |
      | interbank_settlement_date     | 2025-03-19                                                                                           |
      | initiating_party_name         | Initiator Contact Name                                                                               |
      | debtor_agent_bic11            | DEUTSYFFXXX                                                                                          |
      | debtor_agent_bic6             | DEUTSY                                                                                               |
      | debtor_agent_bic8             | DEUTSYFF                                                                                             |
      | debtor_agent_iso2             | SY                                                                                                   |
      | debtor_name                   | Debtor Contact Name                                                                                  |
      | creditor_agent_bic11          | SOGEFRPPXXX                                                                                          |
      | creditor_agent_bic6           | SOGEFR                                                                                               |
      | creditor_agent_bic8           | SOGEFRPP                                                                                             |
      | creditor_agent_iso2           | FR                                                                                                   |
      | creditor_name                 | Creditor Contact Name                                                                                |
      | other_field_values            | 2025-03-19T14:21:00                                                                                  |
      | other_field_values            | 1                                                                                                    |
      | other_field_values            | CLRG                                                                                                 |
      | other_field_values            | Saddam Hussain                                                                                       |
      | other_field_values            | 123                                                                                                  |
      | other_field_values            | SSUBCustUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUU |



    Examples:
      | users |
      | admin |