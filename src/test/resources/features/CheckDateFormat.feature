#mvn clean verify -Dtags="@EBE000283-287" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#mvn clean verify -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@EBE000283-287" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
@P2
@NetReveal
@NetRevealCai
@NetRevealNonSanity
@Format
@EBE000283-287

Feature: Checking correct format date

  Background:
    Given I open NetReveal Environment

  Scenario: Checking if the date format is correct for transactions search
    When I log into NetReveal as "amlinvestigator"
    And I am on Main Menu
    And I open menu item: "Back Office->Transactions"
    And I am providing and submitting a search criteria on Transactions:
      | field                | value                    |
      | Transaction ID       | TXN-CAI001-PBK2-0001bis  |
    And I assert that Accounting Date from Transactions screen is in correct format
    And I assert that Value Date from Transactions screen is in correct format
    And I click on link in row: "1" in field " SOURCE_TXN_NUM" in section: "outerSectionEIM_TransactionsSearchResults"
    And I assert that Accounting Date from Transaction Summary section is in correct format
    And I assert that Value Date from Transaction Summary section is in correct format
    And I am on Main Menu
    And I am logging out

  Scenario: Checking if the date format is correct for Search for Alerts
    When I log into NetReveal as "amlinvestigator"
    And I am on Main Menu
    And I open menu item: "Travail de groupe->Toutes les alertes"
    And I am providing and submitting a search criteria on All Alerts:
      | field                                                    | value              |
      | Alert ID                                                 | A20190328032605    |
      | Date From                                                |                    |
    And I assert that Creation Date from All Alerts screen is in correct format
    And I click on link in row: "1" in field " ALERT_IDENTIFIER" in section: "outerSectionEIM_AlertsSearchResults"
    And I select value: "Transactions" from "Entités" dropdown list
    And I assert that Accounting Date from Alert Entities for transaction: "TXN-CAI001-PBK2-0001bis" is in correct format
    And I assert that Value Date from Alert Entities for transaction: "TXN-CAI001-PBK2-0001bis" is in correct format
    And I am on Main Menu
    And I am logging out