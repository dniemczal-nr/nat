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
    When I log into NetReveal as "investigator_ch"
    And I am on Main Menu

  Scenario: Checking if the date format is correct for transactions search
    When I open menu item: "Back Office->Transactions"
    And I am providing and submitting a search criteria on Transactions:
      | field                | value            |
      | Transaction ID       | T% |
      | Accounting Date From |                  |
    Then I assert that Accounting Date from Transactions screen is in correct format
    When I click on "1" transaction link on Transactions
    Then I assert that Accounting Date from Transaction Summary section is in correct format
    And I am on Main Menu
    And I am logging out

  Scenario: Checking if the date format is correct for Search for Alerts
    When I open menu item: "Travail de groupe->Toutes les alertes"
    And I am providing and submitting a search criteria on All Alerts:
      | field       | value           |
      | Alert ID    | A% |
      | Date From   |                 |
    Then I assert that Creation Date from All Alerts screen is in correct format
    When I click on "1" alert link on All Alerts
    And I select value: "Transactions" from "Entités" dropdown list on aml Alert Details Page
    Then I assert that Accounting Date from Alert Entities for first transaction is in correct format
    And I am on Main Menu
    And I am logging out