#mvn clean verify -Dtags="@EBE000283-289" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealCai
@NetRevealNonSanity
@P2
@CorrectName
@AllAlerts
@EBE000283-289

Feature: Checking if the "Shared" option is not available on the Organization Unit drop-down list

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "amlinquiry"
    And I am on Main Menu

  Scenario: Shared option is not available on the Search Alerts screen
    When I open menu item: "Travail de groupe->Toutes les alertes"
    Then I assert that the "Partagé" option is not visible on the Organization Unit drop down list All Alerts Page

  Scenario: Shared option is not available on the My Alerts screen
    When I open menu item: "Mon travail->Mes alertes->Mes alertes"
    Then I assert that the "Partagé" option is not visible on the Organization Unit drop down list My Alerts Page

  Scenario: Shared option is not available on the Manual Alert Details screen
    When I open menu item: "Travail de groupe->Toutes les alertes"
    And I am providing and submitting a search criteria on All Alerts:
    | field         | value    |
    | Type/Sub-Type |          |
    | Alert Source  | MANUELLE |
    And I click on "1" alert link on All Alerts
    Then I assert that the "Partagé" option is not visible on the Organization Unit drop down list Alert Details Manual Page
    
  Scenario: Shared option is not available on the Create Alert screen
    When I open menu item: "Mon travail->Mes alertes->Créer une nouvelle alerte"
    Then I assert that the "Partagé" option is not visible on the Organization Unit drop down list Create Alert Page "1"
    When I am providing and submitting a search criteria on Create Alert:
    | field             | value                         |
    | Description       | AutoTest                      |
    | Type/Sub-Type     | AML                           |
    | Organization Unit | Belgique - Gestion de Fortune |
    Then I assert that the "Partagé" option is not visible on the Organization Unit drop down list Create Alert Page "2"

  Scenario: Shared option is not available on the Search All Cases screen
    When I open menu item: "Travail de groupe->Tous les dossiers"
    Then I assert that the "Partagé" option is not visible on the Organization Unit drop down list All Cases Page
     
  Scenario: Shared option is not available on the My Cases screen
    When I open menu item: "Mon travail->Mes dossiers->Mes dossiers"
    Then I assert that the "Partagé" option is not visible on the Organization Unit drop down list My Cases Page

  Scenario: Shared option is not available on the Cases screen
    When I open menu item: "Back Office->Transactions"
    And I am providing and submitting a search criteria on Transactions:
    | field                | value      |
    | Accounting Date From | 01/05/2009 |
    And I check "1" alert on Transactions and click Link selected Transactions to an existing case
    Then I assert that the "Partagé" option is not visible on the Organization Unit drop down list Search Case Page

  Scenario: Shared option is not available on the Case Details screen
    When I open menu item: "Mon travail->Mes dossiers->Mes dossiers"
    And I am providing and submitting a search criteria on My Cases:
    | field               | value      |
    | Create Between From | 01/05/2009 |
    And I click on "1" alert link on My Cases
    Then I assert that the "Partagé" option is not visible on the Organization Unit drop down list Alert Details Manual Page

  Scenario: Shared option is
