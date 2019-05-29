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