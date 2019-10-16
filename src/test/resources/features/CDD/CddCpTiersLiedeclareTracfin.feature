#mvn clean verify -Dtags="@TC441429" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealCasa
@P1
@NoWLM
@Cdd
@Tracfin

Feature: CDD Connected Parties tests

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "adminfr"
    And I am on Main Menu

  @TC441429
  @TC441431
  Scenario Outline: CP_Tiers Lié déclaré Tracfin - Positive
    When I open menu item: "Back Office->Clients->Parties Connectées"
    Then I assert that the screen ID of the page contains: "EIM_AccociatedParty_Search"
    When I search for connected party using ID "<ID>" on connected party page
    And I open connected party with ID "<ID>" on connected party page
    Then I assert that the screen ID of the page contains: "EIM__PersonalConnectedPartySummary"
    And I save Tracfin "<VariableRSF>" value in data container on Quotation RSF tab on connected party details page
    And I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Gestion des Listes Partagées"
    And I open production Configuration on CDD Page
    And I open "<List>" list details on CDD Configuration details page
    Then I assert that tracfin RISK_WEIGHT is correct using saved Data on CDD Configuration details page
    Examples:
      | ID               | VariableRSF               | List           |
            #CP_Tiers Lié déclaré Tracfin_001-PP-POS
      | QATCCPCDD004_001 | Tiers Lié déclaré Tracfin | DisclosureRisk |
            #CP_Tiers Lié déclaré Tracfin_003-PM-POS
      | QATCCPCDD004_003 | Tiers Lié déclaré Tracfin | DisclosureRisk |

  @TC441430
  @TC441432
  Scenario Outline: CP_Tiers Lié déclaré Tracfin - Negative
    When I open menu item: "Back Office->Clients->Parties Connectées"
    Then I assert that the screen ID of the page contains: "EIM_AccociatedParty_Search"
    When I search for connected party using ID "<ID>" on connected party page
    And I open connected party with ID "<ID>" on connected party page
    Then I assert that the screen ID of the page contains: "EIM__PersonalConnectedPartySummary"
    And I save Tracfin "<VariableRSF>" value in data container on Quotation RSF tab on connected party details page
    And I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Gestion des Listes Partagées"
    And I open production Configuration on CDD Page
    And I open "<List>" list details on CDD Configuration details page
    Then I assert that tracfin RISK_WEIGHT is correct using saved Data on CDD Configuration details page
    Examples:
      | ID               | VariableRSF               | List           |
            #CP_Tiers Lié déclaré Tracfin_002-PP-NEG
      | QATCCPCDD004_002 | Tiers Lié déclaré Tracfin | DisclosureRisk |
            #CP_Tiers Lié déclaré Tracfin_004-PM-NEG
      | QATCCPCDD004_004 | Tiers Lié déclaré Tracfin | DisclosureRisk |
