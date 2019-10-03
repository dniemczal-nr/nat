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

  @TC441426
  @TC441424
  Scenario Outline: CP_Surveillance ponctuelle - Negative
    When I open menu item: "Back Office->Clients->Parties Connectées"
    Then I assert that the screen ID of the page contains: "EIM_AccociatedParty_Search"
    When I search for connected party using ID "<ID>" on connected party page
    And I open connected party with ID "<ID>" on connected party page
    Then I assert that the screen ID of the page contains: "EIM__PersonalConnectedPartySummary"
    When I save "<Variable>" value in data container on connected party details page
    And I save surveillance "<VariableRSF>" value in data container on Quotation RSF tab on connected party details page
    And I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Gestion des Listes Partagées"
    And I open production Configuration on CDD Page
    And I open "<List>" list details on CDD Configuration details page
    Then I assert that surveillance RISK_WEIGHT is correct using saved Data on CDD Configuration details page

    Examples:
      | ID               | Variable                      | VariableRSF             | List                 |
            #CP_Surveillance ponctuelle (spot monitoring)_002-PM-NEG
      | QATCCPCDD008_002 | Liste de surveillance interne | Surveillance ponctuelle | OnOtherWatchListRisk |
            #CP_Surveillance ponctuelle (spot monitoring)_004-PP-NEG
      | QATCCPCDD008_004 | Liste de surveillance interne | Surveillance ponctuelle | OnOtherWatchListRisk |