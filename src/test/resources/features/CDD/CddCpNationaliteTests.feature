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

  @TC441402
  @TC441403
  @TC441404
  Scenario Outline: CP_Nationalite - Positive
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
      | ID               | Variable          | VariableRSF  | List                   |
            #CP_Nationalite_001-PM-POS
      | QATCCPCDD012_001 | Pays de résidence | Pays adresse | CountryNationalityRisk |
            #CP_Nationalite_003-PP-POS
      | QATCCPCDD012_003 | Nationalité       | Nationalite  | CountryNationalityRisk |
            #CP_Nationalite_004-PP-POS
      | QATCCPCDD012_004 | Nationalité       | Nationalite  | CountryNationalityRisk |
            #CP_Nationalite_005-PP-POS
      | QATCCPCDD012_002 | Pays de résidence | Pays adresse | CountryNationalityRisk |

  @TC441400
  @TC450693
  Scenario Outline:  CP_Nationalite - Negative - Variable Does Not Exist
    When I open menu item: "Back Office->Clients->Parties Connectées"
    Then I assert that the screen ID of the page contains: "EIM_AccociatedParty_Search"
    When I search for connected party using ID "<ID>" on connected party page
    And I open connected party with ID "<ID>" on connected party page
    Then I assert that the screen ID of the page contains: "EIM__PersonalConnectedPartySummary"
    And I assert that "<Variable>" is not displayed on connected party details page
    Examples:
      | ID               | Variable    |
            #CP_Nationalite_001-PM-NEG
      | QATCCPCDD012_001 | Nationalité |
            #CP_Nationalite_002-PM-NEG
      | QATCCPCDD012_002 | Nationalité |

  @TC441402
  Scenario Outline: CP_Nationalite - Multiple Addresses
    When I open menu item: "Back Office->Clients->Parties Connectées"
    Then I assert that the screen ID of the page contains: "EIM_AccociatedParty_Search"
    When I search for connected party using ID "<ID>" on connected party page
    And I open connected party with ID "<ID>" on connected party page
    Then I assert that the screen ID of the page contains: "EIM__PersonalConnectedPartySummary"
    When I save "<Variable>" value in data container on connected party details page
    And I save "<VariableRSF>" values in data container on Quotation RSF tab on connected party details page
    And I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Gestion des Listes Partagées"
    And I open production Configuration on CDD Page
    And I open "<List>" list details on CDD Configuration details page
    Then I assert that country list RISK_WEIGHT is correct using saved Data on CDD Configuration details page
    Examples:
      | ID               | Variable    | VariableRSF | List                   |
            #CP_Nationalite_003-PP-POS
      | QATCCPCDD012_003 | Nationalité | Nationalite | CountryNationalityRisk |
