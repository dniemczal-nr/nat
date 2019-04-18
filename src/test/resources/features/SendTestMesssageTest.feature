#mvn clean verify -Dtags="@SendTestMessage" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SendTestMessage
@SEPA

Feature: Testing Send Test Message tool

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "admin"
    And I am on Main Menu

  Scenario Outline:
    When I open menu item: "Services Manager >> Send Test Message"
    And In 'Message Text' field I paste message text and click 'Send' button
    And I am on Main Menu
    And I open menu item: "Group Work >> Transaction Worklist"
    And In "Transaction Worklist Parameters" section in "Transaction Reference" field I put TxID of test message
    And In "Selected Transactions" section in "Transaction Type" value I put TxID of test message
    And In "Selected Transactions" section I click sort by alert date time and choose the first result by clicking the first URL under "No. of Alerts"
    Then I should see <checkName> and <matchData> nn all "matches section"
    And Number of transactions in database should equal number of alerts

  Detection check | Best maches
  jeden z 13      | musi zawierać "Free Text Match >= 85%"

    Examples:
      | checkName                       | matchData              |
      | PACS8_CDTRNAME_OFAC             | Free Text Match >= 85% |
      | PACS8_CDTRDETAILSNAME_OFAC      | Free Text Match >= 85% |
      | PACS8_CDTRADDRESS_OFAC          | Free Text Match >= 85% |
      | PACS8_DBTRNAME_OFAC             | Free Text Match >= 85% |
      | PACS8_DBTRDETAILSNAME_OFAC      | Free Text Match >= 85% |
      | PACS8_DBTRADDRESS_OFAC          | Free Text Match >= 85% |
      | PACS8_ULTMTCDTRNAME_OFAC        | Free Text Match >= 85% |
      | PACS8_ULTMTCDTRDETAILSNAME_OFAC | Free Text Match >= 85% |
      | PACS8_ULTMTCDTRADDRESS_OFAC     | Free Text Match >= 85% |
      | PACS8_ULTMTDBTRNAME_OFAC        | Free Text Match >= 85% |
      | PACS8_ULTMTDBTRDETAILSNAME_OFAC | Free Text Match >= 85% |
      | PACS8_ULTMTDBTRADDRESS_OFAC     | Free Text Match >= 85% |
      | PACS8_RMTINF_USTRD_OFAC         | Free Text Match >= 85% |