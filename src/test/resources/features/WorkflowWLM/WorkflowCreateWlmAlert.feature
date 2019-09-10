#mvn clean verify -Dtags="@TC_INVES_N1_01" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealCasa
@SanityTest
@P1
@WLM
@TC_INVES_N1_01

Feature: Workflow - WLM Alert TC_INVES_N1_01

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "Investigateur N1"

  Scenario: Workflow - WLM Alert - create new alert
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click create new alert button on All Alerts page
    And I am providing and submitting a search criteria on Create Alert:
      | field       | value                              |
      | Description | WLM_alertworklfow - Nouveau alerte |
    Then I verify the list of Alert reasons
      | To specify                         |
      | Branch alert                       |
      | Other financial institutions alert |
      | CASA alert                         |
      | Subsidiary alert                   |
      | Financial security alert (unity)   |
      | Predica Life Insurance             |
      | Other CR                           |
      | Other automated sources            |
      | Other various sources              |
      | Other sources networks, HQ groups  |
      | Entry into relationship            |
      | Fircosoft-Group Filtering          |
      | Requisitions                       |
      | HQ Service                         |
    When I am providing and submitting a search criteria on Create Alert second page:
      | field        | value            |
      | Reported By  | Test Round 1     |
      | Alert Reason | Subsidiary alert |
#      |Alert Reason | "Alerte Filiale" |- Fr
      | Score        | 123              |
    And I save Alert ID from alert details page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for alert with ID "saved" on all alerts page
    Then I assert that the alert with ID "saved" is in the list with status "Novueau"

  @TC_INVES_N2_01
  Scenario: TC_INVES_N2_01 - Creating WLM Alert
    When I log into NetReveal as "Investigateur N2"
    And I am on Main Menu
    And I open menu item: "Travail de groupe->Toutes les alertes"
    And I click create new alert button on All Alerts page
    And I am providing and submitting a search criteria on Create Alert:
      | field       | value                              |
      | Description | WLM_alertworklfow - Nouveau alerte |
    Then I verify the list of Alert reasons
      | A préciser                              |
      | Alerte agence                           |
      | Alerte autres établissements financiers |
      | Alerte CASA                             |
      | Alerte filiale                          |
      | Alerte Sécurité financière (unité)      |
      | Assurance Vie Predica                   |
      | Autre CR                                |
      | Autres sources automatisées             |
      | Autres sources diverses                 |
      | Autres sources réseaux, sièges groupes  |
      | Entrée en relation                      |
      | Fircosoft-Filtrage Groupe               |
      | Réquisitions                            |
      | Service du siège                        |
    When I am providing and submitting a search criteria on Create Alert second page:
      | field             | value          |
      | Déclaré par       | Test Round 1   |
      | Motif de l'alerte | Alerte filiale |
      | Score             | 100            |
    And I save Alert ID from alert details page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for alert with ID "saved" on all alerts page
    Then I assert that the alert with ID "saved" is in the list with status "Novueau"
