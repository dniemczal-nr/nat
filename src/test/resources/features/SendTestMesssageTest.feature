#mvn clean verify -Dtags="@SendTestMessage666" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SendTestMessage666
@SEPA

Background:
Given I open NetReveal Environment
And I log into NetReveal as "admin"
And I am on Main Menu

Feature: Verification of the detection checks connected with index ofac_name

  Scenario Outline:
    Given I have a test message "<message>" available in SVN
    When I send this message through NetReveal
    And The message gets successfully processed
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Worklist"
    And I search for an alert with the Transaction Reference: <transaction reference>
    Then Searched alert is displayed in Selected Transactions section
    Given I click on No. of Alerts hyperlink for the searched alerts
    When I am on the Real-Time Alerts Details screen
    Then I see a match in the All Matches section with "<check name>" in Check Name column
    And I see that "<match text>" highlighted in yellow in the match's entry
    Given I search for a match in the data base
    When I found match's entry in data base
    Then I see that the match was created against index: "<index>"

    Examples:
      | message    | transaction reference  | check name          | match text    | index     |
      | msg001.txt | test_01_SEPA_ofac_name | PACS8_CDTRNAME_OFAC | Robert Mugabe | ofac_name |


  @NaBrudnoSepaTest
  Feature: Testing Send Test Message tool

  Scenario:
    When I open menu item: "Services Manager->Send Test Message"
    And In 'Message Text' field I paste message text and click 'Send' button
    Given I am on Main Menu
    When I open menu item: "Group Work->Transaction Worklist"
    And In 'Transaction Reference' field I put TxID and I select the alert
    Then I should see 'AL-RAFIDAIN BANK' highlighted
   #And Number of transactions in database should equal number of alerts
