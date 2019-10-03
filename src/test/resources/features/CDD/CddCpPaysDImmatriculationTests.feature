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

  @TC441414
  Scenario Outline: CP_Pays d'immatriculation - Country Does Exist On The List - Positive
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
      | ID               | Variable              | VariableRSF            | List                       |
            #CP_Pays d'immatriculation_001-PM-POS
      | QATCCPCDD002_021 | Pays d'enregistrement | Pays d’immatriculation | CountryOfIncorporationRisk |

  @TC441415
  Scenario Outline:  CP_Pays d'immatriculation - Country Does Not Exist On The List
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
    Then I assert that saved data is not on the list on CDD Configuration details page
    And I assert that VariableRSF saved value is equal to "0" on CDD Configuration details page
    Examples:
      | ID               | Variable              | VariableRSF            | List                       |
            #CP_Pays d'immatriculation_002-PM-POS
      | QATCCPCDD002_022 | Pays d'enregistrement | Pays d’immatriculation | CountryOfIncorporationRisk |


  @TC441417
  Scenario Outline:  CP_Pays d'immatriculation - Variable Displayed and Present
    When I open menu item: "Back Office->Clients->Parties Connectées"
    Then I assert that the screen ID of the page contains: "EIM_AccociatedParty_Search"
    When I search for connected party using ID "<ID>" on connected party page
    And I open connected party with ID "<ID>" on connected party page
    Then I assert that the screen ID of the page contains: "EIM__PersonalConnectedPartySummary"
    And I assert that "<Variable>" is displayed on connected party details page
    And I assert that "<VariableRSF>" is present on Quotation RSF tab on connected party details page
    Examples:
      | ID               | Variable              | VariableRSF            |
            #CP_Pays d'immatriculation_004-PM-CON
      | QATCCPCDD007_071 | Pays d'enregistrement | Pays d'immatriculation |

  @TC441418
  @TC441416
  Scenario Outline:  CP_Pays d'immatriculation - Negative - Variable Does Not Exist
    When I open menu item: "Back Office->Clients->Parties Connectées"
    Then I assert that the screen ID of the page contains: "EIM_AccociatedParty_Search"
    When I search for connected party using ID "<ID>" on connected party page
    And I open connected party with ID "<ID>" on connected party page
    Then I assert that the screen ID of the page contains: "EIM__PersonalConnectedPartySummary"
    And I assert that "<Variable>" is not displayed on connected party details page
    Examples:
      | ID               | Variable              |
            #CP_Pays d'immatriculation_005-PP-CON-NEG
      | QATCCPCDD007_072 | Pays d'enregistrement |
            #CP_Pays d'immatriculation_003-PP-NEG
      | QATCCPCDD002_023 | Pays d'enregistrement |