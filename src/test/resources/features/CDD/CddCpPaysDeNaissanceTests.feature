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

  @TC441412
  Scenario Outline: CP_Pays de naissance - Positive
    When I open menu item: "Back Office->Clients->Parties Connectées"
    Then I assert that the screen ID of the page contains: "EIM_AccociatedParty_Search"
    When I search for connected party using ID "<ID>" on connected party page
    And I open connected party with ID "<ID>" on connected party page
    Then I assert that the screen ID of the page contains: "EIM__PersonalConnectedPartySummary"
    When I save "<Variable>" value in data container on connected party details page
    And I save "<VariableRSF>" value in data container on Quotation RSF tab on connected party details page
    And I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Gestion des Listes Partagées"
    And I open production Configuration on CDD Page
    And I open "<List>" list details on CDD Configuration details page
    Then I assert that RISK_WEIGHT is correct using saved Data on CDD Configuration details page
    Examples:
      | ID               | Variable               | VariableRSF       | List                |
            #CP_Pays de naissance_001-PP-POS
      | QATCCPCDD001_001 | Pays/Lieu de naissance | Pays de naissance | CountryOfOriginRisk |
            #CP_Pays de naissance_001-PP-POS
      | QATCCPCDD001_001 | Nationalité            | Nationalite       | CountryOfOriginRisk |

  @TC441413
  Scenario Outline: CP_Pays de naissance - Negative
    When I open menu item: "Back Office->Clients->Parties Connectées"
    Then I assert that the screen ID of the page contains: "EIM_AccociatedParty_Search"
    When I search for connected party using ID "<ID>" on connected party page
    And I open connected party with ID "<ID>" on connected party page
    Then I assert that the screen ID of the page contains: "EIM__PersonalConnectedPartySummary"
    When I save "<Variable>" value in data container on connected party details page
    Then I assert that "<VariableRSF>" is not present on Quotation Rsf tab on connected party details page
    Examples:
      | ID               | Variable       | VariableRSF       |
            #CP_Pays de naissance_002-PM-NEG
      | QATCCPCDD001_002 | Pays d'origine | Pays de naissance |