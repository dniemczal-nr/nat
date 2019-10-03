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
  Scenario: CP_Pays de naissance_001-PP-POS - Country/Place of birth
    When I open menu item: "Back Office->Clients->Parties Connectées"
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
    And I open "Quotation RSF" tab on connected party details page
    Then I assert that contributors Native country score equals to: "5"

  @TC441412
  Scenario: CP_Pays de naissance_001-PP-POS - native country
    When I open menu item: "Back Office->Clients->Parties Connectées"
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
    And I open "Quotation RSF" tab on connected party details page
    Then I assert that contributors Native country score equals to: "5"

  @TC441406
  Scenario: CP_Pays d'adresse_001-PM-POS
    When I open menu item: "Back Office->Clients->Parties Connectées"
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
    And I open "Quotation RSF" tab on connected party details page
    Then I assert that contributors Country of Address score equals to: "20"

    #connected party do not exist
  @ignore
  @TC441407
  Scenario: CP_Pays d'adresse_002-PM-POS
    When I open menu item: "Back Office->Clients->Parties Connectées"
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
    And I open "Quotation RSF" tab on connected party details page
    Then I assert that contributors Country of Address score equals to: "20"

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

  @TC441409
  Scenario Outline: CP_Pays d'adresse - Positive with Country List
    When I open menu item: "Back Office->Clients->Clients"
    Then I assert that the screen ID of the page contains: "EIM_Customer_Search"
    When I search for Customer using ID "<ID>" on customer page
    And I open customer with ID "<ID>" on customer page
    Then I assert that the screen ID of the page contains: "EIM__CorporateCustomerSummary"
    And I save country list "<VariableRSF>" value in data container on Risque client tab on Corporate Customer Summary page
    And I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Gestion des Listes Partagées"
    And I open production Configuration on CDD Page
    And I open "<List>" list details on CDD Configuration details page
    Then I assert that country list RISK_WEIGHT is correct using saved Data on CDD Configuration details page
    Examples:
      | ID                 | VariableRSF  | List               |
            #CP_Pays d'adresse_004-PP-POS
      | QATCCUSTCDD010_002 | Pays adresse | CountryAddressRisk |

  @TC441411
  Scenario Outline: CP_Pays d'adresse - Country Does Not Exist On The List
    When I open menu item: "Back Office->Clients->Clients"
    Then I assert that the screen ID of the page contains: "EIM_Customer_Search"
    When I search for Customer using ID "<ID>" on customer page
    And I open customer with ID "<ID>" on customer page
    Then I assert that the screen ID of the page contains: "EIM__CorporateCustomerSummary"
    And I save country list "<VariableRSF>" value in data container on Risque client tab on Corporate Customer Summary page
    And I assert that "Pays adresse" field is not present on Risque client tab on Corporate Customer Summary page
    When I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Gestion des Listes Partagées"
    And I open production Configuration on CDD Page
    And I open "<List>" list details on CDD Configuration details page
    Then I assert that saved data is not on the list on CDD Configuration details page
    And I assert that previously saved countries are not displayed on CDD Configuration details page
    Examples:
      | ID                 | VariableRSF      | List               |
            #CP_Pays d'adresse_006-PP-NEG
      | QATCCUSTCDD002_006 | Residence client | CountryAddressRisk |

  @TC441402
  @TC441403
  @TC441404
  Scenario Outline: CP_Nationalite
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

  @TC441407
  @TC441410
  Scenario Outline: CP_Pays d'adresse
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
      | ID               | Variable    | VariableRSF | List               |
           #not avaliable - to change client path CP_Pays d'adresse_002-PM-POS
      # | QATCCUSTCDD010_002 | Nationalité | Nationalite | 1400             | CountryAddressRisk     | positive |
            #CP_Pays d'adresse_005-PP-POS
      | QATCCPCDD010_005 | Nationalité | Nationalite | CountryAddressRisk |


  @TC441409
  Scenario Outline: CP_Pays d'adresse - Positive with Country List
    When I open menu item: "Back Office->Clients->Clients"
    Then I assert that the screen ID of the page contains: "EIM_Customer_Search"
    When I search for Customer using ID "<ID>" on customer page
    And I open customer with ID "<ID>" on customer page
    Then I assert that the screen ID of the page contains: "EIM__CorporateCustomerSummary"
    And I save country list "<VariableRSF>" value in data container on Risque client tab on Corporate Customer Summary page
    And I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Gestion des Listes Partagées"
    And I open production Configuration on CDD Page
    And I open "<List>" list details on CDD Configuration details page
    Then I assert that country list RISK_WEIGHT is correct using saved Data on CDD Configuration details page
    Examples:
      | ID                 | VariableRSF  | List               |
            #CP_Pays d'adresse_004-PP-POS
      | QATCCUSTCDD010_002 | Pays adresse | CountryAddressRisk |

  @TC441414
  Scenario Outline: CP_Pays d'immatriculation - Country Does Exist On The List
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

  @TC441427
  Scenario Outline: CP_Tiers Lié Cible de Sanction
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