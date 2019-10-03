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

  @TC441406
  @TC441410
  Scenario Outline: CP_Pays d'adresse - Positive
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
      | ID               | Variable       | VariableRSF  | List               |
            #CP_Pays d'adresse_005-PP-POS
      | QATCCPCDD010_005 | Nationalité    | Pays adresse | CountryAddressRisk |
            #CP_Pays d'adresse_001-PM-POS
      | QATCCPCDD010_001 | Pays d'origine | Pays adresse | CountryAddressRisk |

  @TC441408
  Scenario Outline: CP_Pays d'adresse - Country Does Not Exist On The List
    When I open menu item: "Back Office->Clients->Parties Connectées"
    Then I assert that the screen ID of the page contains: "EIM_AccociatedParty_Search"
    When I search for connected party using ID "<ID>" on connected party page
    And I open connected party with ID "<ID>" on connected party page
    Then I assert that the screen ID of the page contains: "EIM__PersonalConnectedPartySummary"
    When I open "Informations associées" tab on connected party details page
    And I save all addresses values in data container on connected party details page
    And I open "Quotation RSF" tab on connected party details page
    Then I assert that "Pays adresse" field is not present on connected party details page
    When I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Gestion des Listes Partagées"
    And I open production Configuration on CDD Page
    And I open "<List>" list details on CDD Configuration details page
    Then I assert that saved data is not on the list on CDD Configuration details page
    And I assert that previously saved addresses are not displayed on CDD Configuration details page
    Examples:
      | ID               | List               |
            #CP_Pays d'adresse_003-PM-NEG
      | QATCCPCDD010_003 | CountryAddressRisk |