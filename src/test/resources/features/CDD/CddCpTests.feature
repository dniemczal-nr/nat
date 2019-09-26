#mvn clean verify -Dtags="@TC441409" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealCasa
@P1
@NoWLM
@Cdd

Feature: CDD Connected Parties tests

  Background:
    Given I open NetReveal Environment

  @TC441412
  Scenario: CP_Pays de naissance_001-PP-POS - Country/Place of birth
    When I log into NetReveal as "adminfr"
    And I am on Main Menu
    And I open menu item: "Back Office->Clients->Parties Connectées"
    Then I assert that the screen ID of the page contains: "EIM_AccociatedParty_Search"
    When I search for connected party using ID "QATCCPCDD001_001" on connected party page
    And I open connected party with ID "QATCCPCDD001_001" on connected party page
    Then I assert that the screen ID of the page contains: "EIM__PersonalConnectedPartySummary"
    And I assert that Country/Place of birth is equal to: "Cuba" on connected party details page
    When I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Gestion des Listes Partagées"
    And I open Configuration with Id: "1400" on CDD Page
    And I open "CountryOfOriginRisk" list details on CDD Configuration details page
    Then I assert that RISK_WEIGHT of row with CODE: "CUB" is equal to "5" on CDD Configuration details page
    When I am on Main Menu
    And I open menu item: "Back Office->Clients->Parties Connectées"
    And I search for connected party using ID "QATCCPCDD001_001" on connected party page
    And I open connected party with ID "QATCCPCDD001_001" on connected party page
    And I open Quotation RSF tab on connected party details page
    Then I assert that contributors Native country score equals to: "5"

  @TC441412
  Scenario: CP_Pays de naissance_001-PP-POS - native country
    When I log into NetReveal as "adminfr"
    And I am on Main Menu
    And I open menu item: "Back Office->Clients->Parties Connectées"
    Then I assert that the screen ID of the page contains: "EIM_AccociatedParty_Search"
    When I search for connected party using ID "QATCCPCDD001_001" on connected party page
    And I open connected party with ID "QATCCPCDD001_001" on connected party page
    Then I assert that the screen ID of the page contains: "EIM__PersonalConnectedPartySummary"
    And I assert that native country is equal to: "Cuba" on connected party details page
    When I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Gestion des Listes Partagées"
    And I open Configuration with Id: "1400" on CDD Page
    And I open "CountryOfOriginRisk" list details on CDD Configuration details page
    Then I assert that RISK_WEIGHT of row with CODE: "CUB" is equal to "5" on CDD Configuration details page
    When I am on Main Menu
    And I open menu item: "Back Office->Clients->Parties Connectées"
    And I search for connected party using ID "QATCCPCDD001_001" on connected party page
    And I open connected party with ID "QATCCPCDD001_001" on connected party page
    And I open Quotation RSF tab on connected party details page
    Then I assert that contributors Native country score equals to: "5"

  @TC441406
  Scenario: CP_Pays d'adresse_001-PM-POS
    When I log into NetReveal as "adminfr"
    And I am on Main Menu
    And I open menu item: "Back Office->Clients->Parties Connectées"
    Then I assert that the screen ID of the page contains: "EIM_AccociatedParty_Search"
    When I search for connected party using ID "QATCCPCDD010_001" on connected party page
    And I open connected party with ID "QATCCPCDD010_001" on connected party page
    Then I assert that the screen ID of the page contains: "EIM__PersonalConnectedPartySummary"
    And I assert that native country is equal to: "Venezuela" on connected party details page
    When I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Gestion des Listes Partagées"
    And I open Configuration with Id: "1400" on CDD Page
    And I open "CountryAddressRisk" list details on CDD Configuration details page
    Then I assert that RISK_WEIGHT of row with CODE: "VEN" is equal to "20" on CDD Configuration details page
    When I am on Main Menu
    And I open menu item: "Back Office->Clients->Parties Connectées"
    And I search for connected party using ID "QATCCPCDD010_001" on connected party page
    And I open connected party with ID "QATCCPCDD010_001" on connected party page
    And I open Quotation RSF tab on connected party details page
    Then I assert that contributors Country of Address score equals to: "20"

    #connected party do not exist
  @ignore
  @TC441407
  Scenario: CP_Pays d'adresse_002-PM-POS
    When I log into NetReveal as "adminfr"
    And I am on Main Menu
    And I open menu item: "Back Office->Clients->Parties Connectées"
    Then I assert that the screen ID of the page contains: "EIM_AccociatedParty_Search"
    When I search for connected party using ID "QATCCUSTCDD010_002" on connected party page
    And I open connected party with ID "QATCCUSTCDD010_002" on connected party page
    Then I assert that the screen ID of the page contains: "EIM__PersonalConnectedPartySummary"
    And I assert that native country is equal to: "Venezuela" on connected party details page
    When I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Gestion des Listes Partagées"
    And I open Configuration with Id: "1400" on CDD Page
    And I open "CountryAddressRisk" list details on CDD Configuration details page
    Then I assert that RISK_WEIGHT of row with CODE: "VEN" is equal to "20" on CDD Configuration details page
    When I am on Main Menu
    And I open menu item: "Back Office->Clients->Parties Connectées"
    And I search for connected party using ID "QATCCUSTCDD010_002" on connected party page
    And I open connected party with ID "QATCCUSTCDD010_002" on connected party page
    And I open Quotation RSF tab on connected party details page
    Then I assert that contributors Country of Address score equals to: "20"

  @TC441408
  Scenario: CP_Pays d'adresse_003-PM-NEG
    When I log into NetReveal as "adminfr"
    And I am on Main Menu
    And I open menu item: "Back Office->Clients->Parties Connectées"
    Then I assert that the screen ID of the page contains: "EIM_AccociatedParty_Search"
    When I search for connected party using ID "QATCCPCDD010_003" on connected party page
    And I open connected party with ID "QATCCPCDD010_003" on connected party page
    Then I assert that the screen ID of the page contains: "EIM__PersonalConnectedPartySummary"
    And I assert that native country is equal to: "France" on connected party details page
    When I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Gestion des Listes Partagées"
    And I open Configuration with Id: "1400" on CDD Page
    And I open "CountryAddressRisk" list details on CDD Configuration details page
    Then I assert that row with CODE: "FR" is not present on CDD Configuration details page
    When I am on Main Menu
    And I open menu item: "Back Office->Clients->Parties Connectées"
    And I search for connected party using ID "QATCCPCDD010_003" on connected party page
    And I open connected party with ID "QATCCPCDD010_003" on connected party page
    And I open Quotation RSF tab on connected party details page
    Then I assert that contributors Country of Address not exists

  @TC441412
  Scenario Outline: CP_Pays de naissance_001-PP-POS - native country
    When I log into NetReveal as "adminfr"
    And I am on Main Menu
    And I open menu item: "Back Office->Clients->Parties Connectées"
    Then I assert that the screen ID of the page contains: "EIM_AccociatedParty_Search"
    When I search for connected party using ID "<ID>" on connected party page
    And I open connected party with ID "<ID>" on connected party page
    Then I assert that the screen ID of the page contains: "EIM__PersonalConnectedPartySummary"
    When I save "<Variable>" value in data container on connected party details page
    And I save "<VariableRSF>" value in data container on quotation Rsf tab on connected party details page
    And I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Gestion des Listes Partagées"
    And I open Configuration with Id: "<Configuration ID>" on CDD Page
    And I open "<List>" list details on CDD Configuration details page
    Then I assert that RISK_WEIGHT is "<Type>" using saved Data on CDD Configuration details page

    Examples:
      | ID               | Variable    | VariableRSF | Configuration ID | List                   | Type     |
      | QATCCPCDD012_003 | Nationalité | Nationalite | 1400             | CountryNationalityRisk | positive |

  @TC441402
  @TC441403
  @TC441404
  Scenario Outline: CP_Nationalite
    When I log into NetReveal as "adminfr"
    And I am on Main Menu
    And I open menu item: "Back Office->Clients->Parties Connectées"
    Then I assert that the screen ID of the page contains: "EIM_AccociatedParty_Search"
    When I search for connected party using ID "<ID>" on connected party page
    And I open connected party with ID "<ID>" on connected party page
    Then I assert that the screen ID of the page contains: "EIM__PersonalConnectedPartySummary"
    When I save "<Variable>" value in data container on connected party details page
    And I save "<VariableRSF>" value in data container on quotation Rsf tab on connected party details page
    And I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Gestion des Listes Partagées"
    And I open Configuration with Id: "<Configuration ID>" on CDD Page
    And I open "<List>" list details on CDD Configuration details page
    Then I assert that RISK_WEIGHT is "<Type>" using saved Data on CDD Configuration details page
    Examples:
      | ID               | Variable          | VariableRSF  | Configuration ID | List                   | Type     |
            #CP_Nationalite_001-PM-POS
      | QATCCPCDD012_001 | Pays de résidence | Pays adresse | 1400             | CountryNationalityRisk | positive |
            #CP_Nationalite_003-PP-POS
      | QATCCPCDD012_003 | Nationalité       | Nationalite  | 1400             | CountryNationalityRisk | positive |
            #CP_Nationalite_004-PP-POS
      | QATCCPCDD012_004 | Nationalité       | Nationalite  | 1400             | CountryNationalityRisk | positive |
            #CP_Nationalite_005-PP-POS
      | QATCCPCDD012_002 | Pays de résidence | Pays adresse | 1400             | CountryNationalityRisk | positive |

  @TC441407
  @TC441410
  @TC441408
  Scenario Outline: CP_Pays d'adresse
    When I log into NetReveal as "adminfr"
    And I am on Main Menu
    And I open menu item: "Back Office->Clients->Parties Connectées"
    Then I assert that the screen ID of the page contains: "EIM_AccociatedParty_Search"
    When I search for connected party using ID "<ID>" on connected party page
    And I open connected party with ID "<ID>" on connected party page
    Then I assert that the screen ID of the page contains: "EIM__PersonalConnectedPartySummary"
    When I save "<Variable>" value in data container on connected party details page
    And I save "<VariableRSF>" value in data container on quotation Rsf tab on connected party details page
    And I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Gestion des Listes Partagées"
    And I open Configuration with Id: "<Configuration ID>" on CDD Page
    And I open "<List>" list details on CDD Configuration details page
    Then I assert that RISK_WEIGHT is "<Type>" using saved Data on CDD Configuration details page
    Examples:
      | ID               | Variable    | VariableRSF | Configuration ID | List               | Type     |
           #not avaliable - to change client path CP_Pays d'adresse_002-PM-POS
      # | QATCCUSTCDD010_002 | Nationalité | Nationalite | 1400             | CountryAddressRisk     | positive |
            #CP_Pays d'adresse_005-PP-POS
      | QATCCPCDD010_005 | Nationalité | Nationalite | 1400             | CountryAddressRisk | positive |
            #not working CP_Pays d'adresse_003-PM-NEG
      #| QATCCPCDD010_003    | Pays de résidence | Pays de résidence | 1400            | CountryAddressRisk     | negative |

  @TC441414
  Scenario Outline: CP_Pays d'immatriculation - Country Does Exist On The List
    When I log into NetReveal as "adminfr"
    And I am on Main Menu
    And I open menu item: "Back Office->Clients->Parties Connectées"
    Then I assert that the screen ID of the page contains: "EIM_AccociatedParty_Search"
    When I search for connected party using ID "<ID>" on connected party page
    And I open connected party with ID "<ID>" on connected party page
    Then I assert that the screen ID of the page contains: "EIM__PersonalConnectedPartySummary"
    When I save "<Variable>" value in data container on connected party details page
    And I save "<VariableRSF>" value in data container on quotation Rsf tab on connected party details page
    And I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Gestion des Listes Partagées"
    And I open Configuration with Id: "<Configuration ID>" on CDD Page
    And I open "<List>" list details on CDD Configuration details page
    Then I assert that RISK_WEIGHT is "<Type>" using saved Data on CDD Configuration details page
    Examples:
      | ID               | Variable              | VariableRSF            | Configuration ID | List                       | Type     |
            #CP_Pays d'immatriculation_001-PM-POS
      | QATCCPCDD002_021 | Pays d'enregistrement | Pays d’immatriculation | 1400             | CountryOfIncorporationRisk | positive |

  @TC441415
  Scenario Outline:  CP_Pays d'immatriculation - Country Does Not Exist On The List
    When I log into NetReveal as "adminfr"
    And I am on Main Menu
    And I open menu item: "Back Office->Clients->Parties Connectées"
    Then I assert that the screen ID of the page contains: "EIM_AccociatedParty_Search"
    When I search for connected party using ID "<ID>" on connected party page
    And I open connected party with ID "<ID>" on connected party page
    Then I assert that the screen ID of the page contains: "EIM__PersonalConnectedPartySummary"
    When I save "<Variable>" value in data container on connected party details page
    And I save "<VariableRSF>" value in data container on quotation Rsf tab on connected party details page
    And I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Gestion des Listes Partagées"
    And I open Configuration with Id: "<Configuration ID>" on CDD Page
    And I open "<List>" list details on CDD Configuration details page
    Then I assert that saved data is not on the list on CDD Configuration details page
    And I assert that VariableRSF saved value is equal to "0" on CDD Configuration details page
    Examples:
      | ID               | Variable              | VariableRSF            | Configuration ID | List                       |
            #CP_Pays d'immatriculation_002-PM-POS
      | QATCCPCDD002_022 | Pays d'enregistrement | Pays d’immatriculation | 1400             | CountryOfIncorporationRisk |

    @TC441418
    Scenario Outline:  CP_Pays d'immatriculation - Negative - Variable Does Not Exist
      When I log into NetReveal as "adminfr"
      And I am on Main Menu
      And I open menu item: "Back Office->Clients->Parties Connectées"
      Then I assert that the screen ID of the page contains: "EIM_AccociatedParty_Search"
      When I search for connected party using ID "<ID>" on connected party page
      And I open connected party with ID "<ID>" on connected party page
      Then I assert that the screen ID of the page contains: "EIM__PersonalConnectedPartySummary"
      And I assert that "<Variable>" is not displayed on connected party details page
      Examples:
        | ID               | Variable              |
            #CP_Pays d'immatriculation_005-PP-CON-NEG
        | QATCCPCDD007_072  | Pays d'enregistrement |