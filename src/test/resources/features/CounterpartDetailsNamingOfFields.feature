#mvn clean verify -Dtags="@EBE000283-309" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealCai
@NetRevealNonSanity
@P2
@CorrectName
@EBE000283-309

Feature: Counterpart Details Naming Of Fields

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "amlinvestigator"
    And I am on Main Menu

  Scenario:
    When I open menu item: "Back Office->Intervenants / GSFs->Intervenants / GSFs"
    And I am searching for Counterpart with ID: "CIB-REF-CLT-1_CAI001_1"
    And I open Customer with ID: "CIB-REF-CLT-1_CAI001_1" on counterparts screen
    Then I assert that Activites constatees is displayed
    When I select view full details on counterparts screen
    Then I assert that Activites constatees is displayed
    And I am on Main Menu
    And I am logging out

  Scenario:
    When I open menu item: "Back Office->Intervenants / GSFs->Intervenants / GSFs"
    And I am searching for Counterpart with ID: "PBK-AUM-2_CAI001"
    And I open Customer with ID: "PBK-AUM-2_CAI001" on counterparts screen
    Then I assert that Activites constatees is displayed
    When I select view full details on counterparts screen
    Then I assert that Activites constatees is displayed
    And I am on Main Menu
    And I am logging out

  Scenario:
    When I open menu item: "Mon travail->Mes alertes->Mes alertes"
    And I click button with label: "+/- Columns"
    Then I assert that Activites constatees is displayed on list table
    And I am on Main Menu
    And I am logging out

  Scenario:
    When I open menu item: "Travail de groupe->Toutes les alertes"
    And I click button with label: "+/- Columns"
    Then I assert that Activites constatees is displayed on list table
    And I am on Main Menu
    And I am logging out

