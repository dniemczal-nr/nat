#mvn clean verify -Dtags="@TC441409" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealCasa
@P1
@NoWLM
@Cdd

Feature: CDD Connected Parties tests

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "adminfr"
    And I am on Main Menu

  @TC441427
  @TC450860
  Scenario Outline: CP_Tiers Lié Cible de Sanction - Positive
    When I open menu item: "Back Office->Clients->Parties Connectées"
    Then I assert that the screen ID of the page contains: "EIM_AccociatedParty_Search"
    When I search for connected party using ID "<ID>" on connected party page
    And I open connected party with ID "<ID>" on connected party page
    Then I assert that the screen ID of the page contains: "EIM__PersonalConnectedPartySummary"
    And I save sanction "<VariableRSF>" value in data container on Quotation RSF tab on connected party details page
    And I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Gestion des Listes Partagées"
    And I open production Configuration on CDD Page
    And I open "<List>" list details on CDD Configuration details page
    Then I assert that sanction RISK_WEIGHT is correct using saved Data on CDD Configuration details page
    Examples:
      | ID               | VariableRSF                 | List           |
            #CP_Tiers Lié Cible de Sanction_001-PP-POS
      | QATCCPCDD005_051 | Tiers Lié Cible de Sanction | SanctionedRisk |
      #      #CP_Tiers Lié Cible de Sanction_003-PM-POS   @TC441428
      #      - Test Case is impossible to recreate it's the same as 004-PM-NEG
      #      but according to test case 003 it should be positive instead of negative
      #| QATCCPCDD005_052 | Tiers Lié Cible de Sanction | SanctionedRisk |
            #CP_Tiers Lié Cible de Sanction_004-PM-NEG
      | QATCCPCDD005_052 | Tiers Lié Cible de Sanction | SanctionedRisk |
