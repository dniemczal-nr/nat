#mvn clean verify -Dtags="@TC_INVES_N1_12" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealCasa
@SanityTest
@P1
@AML
@TC_INVES_N1_12

Feature: Workflow - AML Alert TC_INVES_N1_12

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "Investigateur N1"

  Scenario: Workflow - WLM Alert - create new alert
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I click create new alert button on All Alerts page
    And I am providing and submitting a search criteria on Create Alert:
      | field       | value                              |
      | Description | AML_alertworklfow - Nouveau alerte |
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
      | Alert Reason | Money Laundering |
#      |Alert Reason | "Alerte Filiale" |- Fr
      | Score        | 123              |
    And I save Alert ID from alert details page
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for alert with ID "saved" on all alerts page
    Then I assert that the alert with ID "saved" is in the list with status "Novueau"
