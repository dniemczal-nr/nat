#mvn clean verify -Dtags="@TC441429" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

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

  @TC441433
  Scenario Outline: CP_Tiers Lié PPE - Positive
    When I open menu item: "Back Office->Clients->Parties Connectées"
    Then I assert that the screen ID of the page contains: "EIM_AccociatedParty_Search"
    When I search for connected party using ID "<ID>" on connected party page
    And I open connected party with ID "<ID>" on connected party page
    Then I assert that the screen ID of the page contains: "EIM__PersonalConnectedPartySummary"
    And I save sanction "<VariableRSF>" value in data container on Quotation RSF tab on connected party details page
    When I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Gestion des Listes Partagées"
    And I open production Configuration on CDD Page
    And I open "<List>" list details on CDD Configuration details page
    Then I assert that sanction RISK_WEIGHT is correct using saved Data on CDD Configuration details page
    Examples:
      | ID               | VariableRSF   | List    |
            #CP_Tiers Lié PPE_001-PP-POS
      | QATCCPCDD003_031 | Tiers Lié PPE | PepRisk |

  @TC441434
  Scenario Outline: CP_Tiers Lié PPE - Negative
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
      | ID               | VariableRSF   | List    |
            #CP_Tiers Lié PPE_002-PP-NEG
      | QATCCPCDD003_031 | Tiers Lié PPE | PepRisk |

  @TC450861
  Scenario Outline: CP_Tiers Lié PPE - Negative
    When I open menu item: "Back Office->Clients->Parties Connectées"
    Then I assert that the screen ID of the page contains: "EIM_AccociatedParty_Search"
    When I search for connected party using ID "<ID>" on connected party page
    And I open connected party with ID "<ID>" on connected party page
    Then I assert that the screen ID of the page contains: "EIM__PersonalConnectedPartySummary"
    And I assert that "<VariableRSF>" is not present on Quotation Rsf tab on connected party details page
    Examples:
      | ID               | VariableRSF   |
            #CP_Tiers Lié PPE_003-PM_NEG
      | QATCCPCDD015_002 | Tiers Lié PPE |