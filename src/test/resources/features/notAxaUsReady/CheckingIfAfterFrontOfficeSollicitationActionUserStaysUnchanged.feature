#mvn clean verify -Dtags="@EBE000283-323" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetReveal
##@NetRevealCai - moved to release 1.8
#@NetRevealNonSanity
#@P2
#@EBE000283-323

Feature: Keeping the same assigned user of the alert after "Front Office Sollicitation" Action

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "investigator_ch"
    And I am on Main Menu

  Scenario: Keeping the same assigned user of the alert after "Front Office Sollicitation" Action
    When I open menu item: "Travail de groupe->Toutes les alertes"
    And I am searching for all alerts in status "Alerte affectée"
    And I open alert in status "Alerte affectée"
    And I open Alert Management tab on the Alert details screen
    Then I save value of "Assigné à" field on Alert details screen
    When I select action type: "Solliciter Front Office" to save
    Then I assert that "Assigné à" user haven't change
    And I am on Main Menu
    And I am logging out