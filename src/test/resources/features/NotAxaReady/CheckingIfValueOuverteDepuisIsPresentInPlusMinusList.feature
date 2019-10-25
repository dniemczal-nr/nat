#mvn clean verify -Dtags="@EBE000283-317" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetReveal
#@NetRevealCai
#@NetRevealNonSanity
#@P2
#@EBE000283-317

Feature: The value "Ouverte depuis (en jrs)" should be present in the list

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "investigator_ch"
    And I am on Main Menu

  Scenario: The value "Ouverte depuis (en jrs)" should be present in the list after clicking a button "+/- Columns"
    When I open menu item: "Travail de groupe->Toutes les alertes"
    And I click button with label: "+/- Columns"
    Then  I assert that the value "Ouverte depuis (en jrs)" is present in the list
    And I am on Main Menu
    And I am logging out