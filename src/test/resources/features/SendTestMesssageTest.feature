#mvn clean verify -Dtags="@SendTestMessage666" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SendTestMessage666
@SEPA

Feature: Testing Send Test Message tool

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "admin"
    And I am on Main Menu

  Scenario:
    When I open menu item: "Services Manager->Send Test Message"
    And In 'Message Text' field I paste message text and click 'Send' button
    Given I am on Main Menu
    When I open menu item: "Group Work->Transaction Worklist"
    And In 'Transaction Reference' field I put TxID and I select the alert
    Then I should see 'AL-RAFIDAIN BANK' highlighted
   #And Number of transactions in database should equal number of alerts
