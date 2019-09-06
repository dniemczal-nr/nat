#mvn clean verify -Dtags="@Screens" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#
#@NetReveal
#@NetRevealSanity
#@P1
#@NoWLM
#@MainMenu
@Screens

Feature: Screen back office

  Background:
    Given I open NetReveal Environment

  @TC_SCREENS_BACKOFFICE_02
  Scenario: TC_SCREENS_BACKOFFICE_02
    When I log into NetReveal as "adminfr"
    And I am on Main Menu
    And I open menu item: "Back Office->Clients->Clients"
    Then I assert that the screen ID of the page contains: "EIM_Customer_Search"
    And I assert that following tabs are available on Customer Search screen:
      | name of tab                  | screen ID                  |
      | Recherche Parties Connectées | EIM_AccociatedParty_Search |
      | Recherche de contreparties   | EIM_Counterparty_Search    |

  @TC_SCREENS_BACKOFFICE_03
  Scenario: TC_SCREENS_BACKOFFICE_03
    When I log into NetReveal as "adminfr"
    And I am on Main Menu
    And I open menu item: "Back Office->Clients->Clients"
    Then I assert that the title of the page contains: "EIM Investigator: Recherche client"
    When I am providing and submitting a search criteria on Customers:
      | field         | value             |
      | Nom du client | %A%               |
      | Type personne | Personne Physique |
    And I click on "1" account id link on Customers
    Then I assert that the screen ID of the page contains: "EIM__PersonalCustomerSummary"

  @TC_SCREENS_BACKOFFICE_04
  Scenario: TC_SCREENS_BACKOFFICE_04
    When I log into NetReveal as "adminfr"
    And I am on Main Menu
    And I open menu item: "Back Office->Clients->Clients"
    Then I assert that the title of the page contains: "EIM Investigator: Recherche client"
    When I am providing and submitting a search criteria on Customers:
      | field         | value             |
      | Nom du client | %A%               |
      | Type personne | Personne Physique |
    And I click on "1" account id link on Customers
    Then I assert that the screen ID of the page contains: "EIM__PersonalCustomerSummary"
    And I assert that the page Personal Customer Summary contains following tabs:
      | tab                     |
      | Synthèse du client      |
      | Synthèse des Comptes    |
      | Informations associées  |
      | Liste des Comptes       |
      | Bénéficiaires effectifs |

  @TC_SCREENS_BACKOFFICE_06
  Scenario: TC_SCREENS_BACKOFFICE_06
    When I log into NetReveal as "adminfr"
    And I am on Main Menu
    And I open menu item: "Back Office->Clients->Clients"
    Then I assert that the title of the page contains: "EIM Investigator: Recherche client"
    When I am providing and submitting a search criteria on Customers:
      | field         | value             |
      | Nom du client | %A%               |
      | Type personne | Personne Physique |
    And I open first available Customer
    Then I assert that the screen ID of the page contains: "EIM__PersonalCustomerSummary"
    When I select view full details on Customers
    Then I assert that the screen ID of the page contains: "EIM__PersonalCustomerFullDetails"
    And I assert that the following fields are displayed on Full Customer Record section
      | field                          |
      | Nom patronymique               |
      | N' client                      |
      | Prénoms                        |
      | Nom marital                    |
      | Nom usuel                      |
      | Adresse                        |
      | Résident / Non résident        |
      | Pays de résidence              |
      | Nationalité                    |
      | Pays de naissance              |
      | Sexe                           |
      | Profession / CSP               |
      | Unité organisationnelle        |
      | Segment                        |
      #| Date d'éntrée en relation   | Jira: https://support.ai.baesystems.com/browse/CASAV4-305
      | Client sous surveillance       |
      | Actif sur la liste d'exemption |
      | Gestionnaire du client         |
      #| Agence de gestion           | Jira: https://support.ai.baesystems.com/browse/CASAV4-305
      | Code agence                    |
      | Client frontalier (O/N)        |
      | Revenu                         |
      | Cote solvabilite               |
      #| Capacite juridique          | Jira: https://support.ai.baesystems.com/browse/CASAV4-305
      | Statut client                  |
      #| Eligible espèces            | Jira: https://support.ai.baesystems.com/browse/CASAV4-305
      #| Prestation à risque         | Jira: https://support.ai.baesystems.com/browse/CASAV4-305
      #| Date de début de relation   | Jira: https://support.ai.baesystems.com/browse/CASAV4-305
      | Date de fin de relation        |

  @TC_SCREENS_BACKOFFICE_07
  Scenario: TC_SCREENS_BACKOFFICE_07
    When I log into NetReveal as "adminfr"
    And I am on Main Menu
    And I open menu item: "Back Office->Clients->Clients"
    Then I assert that the title of the page contains: "EIM Investigator: Recherche client"
    When I am providing and submitting a search criteria on Customers:
      | field         | value           |
      | Nom du client | %A%             |
      | Type personne | Personne Morale |
    And I click on "1" account id link on Customers
    Then I assert that the screen ID of the page contains: "EIM__CorporateCustomerSummary"

  @TC_SCREENS_BACKOFFICE_08
  Scenario: TC_SCREENS_BACKOFFICE_08
    When I log into NetReveal as "adminfr"
    And I am on Main Menu
    And I open menu item: "Back Office->Clients->Clients"
    Then I assert that the title of the page contains: "EIM Investigator: Recherche client"
    When I am providing and submitting a search criteria on Customers:
      | field         | value           |
      | Nom du client | %A%             |
      | Type personne | Personne Morale |
    And I click on "1" account id link on Customers
    Then I assert that the screen ID of the page contains: "EIM__CorporateCustomerSummary"
    And I assert that the page Corporate Customer Summary contains following tabs:
      | tab                     |
      | Synthèse du client      |
      | Synthèse des Comptes    |
      | Informations associées  |
      | Liste des Comptes       |
      | Bénéficiaires effectifs |

  @TC_SCREENS_BACKOFFICE_09
  Scenario: TC_SCREENS_BACKOFFICE_09
    When I log into NetReveal as "adminfr"
    And I am on Main Menu
    And I open menu item: "Back Office->Clients->Clients"
    Then I assert that the title of the page contains: "EIM Investigator: Recherche client"
    When I am providing and submitting a search criteria on Customers:
      | field         | value           |
      | Nom du client | %A%             |
      | Type personne | Personne Morale |
    And I open first available Customer
    Then I assert that the screen ID of the page contains: "EIM__CorporateCustomerSummary"
    When I select view full details on Corporate Customers Page
    Then I assert that the screen ID of the page contains: "EIM__CorporateCustomerFullDetails"
    And I assert that the following fields are displayed on Full Corporate Customer Record section
      | field                                            |
      | Nom                                              |
      | N' client                                        |
      | Adresse                                          |
      | Date de création                                 |
      | Client frontalier (O/N)                          |
      | Nationalité(s)                                   |
      | Pays de résidence                                |
      | Résident / Non résident                          |
      | Forme juridique                                  |
      | Pays d'immatriculation                           |
      | Structure Complexe                               |
      | N° SIREN                                         |
      | Secteur activité                                 |
      | Segment                                          |
      | Unité organisationelle                           |
      #| Date d'éntrée en relation   | Jira: https://support.ai.baesystems.com/browse/CASAV4-305
      | Client sous surveillance                         |
      | Actif sur la liste d'exemption(date de révision) |
      | Gestionnaire du client                           |
      | Agence de gestion                                |
      | Code agence                                      |
      #| Chiffre d'affaires          | Jira: https://support.ai.baesystems.com/browse/CASAV4-305
      #| Chiffre d'affaires export   | Jira: https://support.ai.baesystems.com/browse/CASAV4-305
      #| Cote colvabilité            | Jira: https://support.ai.baesystems.com/browse/CASAV4-305
      | Liste de surveillance                            |
      #| Eligible espèces            | Jira: https://support.ai.baesystems.com/browse/CASAV4-305
      #| Prestation à risque         | Jira: https://support.ai.baesystems.com/browse/CASAV4-305
      | Activité secondaire                              |
      | Statut Client                                    |
      #| Date de début de relation   | Jira: https://support.ai.baesystems.com/browse/CASAV4-305
      | Date de fin de relation                          |

  @TC_SCREENS_BACKOFFICE_10
  Scenario: TC_SCREENS_BACKOFFICE_10
    When I log into NetReveal as "adminfr"
    And I am on Main Menu
    And I open menu item: "Back Office->Clients->Clients"
    Then I assert that the title of the page contains: "EIM Investigator: Recherche client"
    When I am providing and submitting a search criteria on Customers:
      | field         | value             |
      | Nom du client | %A%               |
      | Type personne | Personne Physique |
    And I click on "1" account id link on Customers
    Then I assert that the screen ID of the page contains: "EIM__PersonalCustomerSummary"
    When I select "Exemptions" tab on Personal Customer Summary screen
    Then I assert that the screen ID of the page contains: "EIM_Customer_Exemptions"

  @TC_SCREENS_BACKOFFICE_11
  Scenario: TC_SCREENS_BACKOFFICE_11
    When I log into NetReveal as "adminfr"
    And I am on Main Menu
    And I open menu item: "Back Office->Clients->Clients"
    Then I assert that the title of the page contains: "EIM Investigator: Recherche client"
    When I am providing and submitting a search criteria on Customers:
      | field         | value             |
      | Nom du client | %A%               |
      | Type personne | Personne Physique |
    And I click on "1" account id link on Customers
    Then I assert that the screen ID of the page contains: "EIM__PersonalCustomerSummary"
    When I select "Exemptions" tab on Personal Customer Summary screen
    Then I assert that the screen ID of the page contains: "EIM_Customer_Exemptions"
    And I assert that the "ListeExemptionPays_S18 (AML - Suspicious Activity)" option is visible on the Customer Exemptions Exempt List
    And I assert that the Country field on the Customer Exemptions screen is visible

  @TC_SCREENS_BACKOFFICE_12
  Scenario: TC_SCREENS_BACKOFFICE_12
    When I log into NetReveal as "adminfr"
    And I am on Main Menu
    And I open menu item: "Back Office->Clients->Clients"
    Then I assert that the title of the page contains: "EIM Investigator: Recherche client"
    When I am providing and submitting a search criteria on Customers:
      | field         | value           |
      | Nom du client | %A%             |
      | Type personne | Personne Morale |
    And I click on "1" account id link on Customers
    Then I assert that the screen ID of the page contains: "EIM__CorporateCustomerSummary"
    When I select "Exemptions" tab on Corporate Customer Summary screen
    Then I assert that the screen ID of the page contains: "EIM_Customer_Exemptions"

  @TC_SCREENS_BACKOFFICE_13
  Scenario: TC_SCREENS_BACKOFFICE_13
    When I log into NetReveal as "adminfr"
    And I am on Main Menu
    And I open menu item: "Back Office->Clients->Clients"
    Then I assert that the title of the page contains: "EIM Investigator: Recherche client"
    When I am providing and submitting a search criteria on Customers:
      | field         | value           |
      | Nom du client | %A%             |
      | Type personne | Personne Morale |
    And I click on "1" account id link on Customers
    Then I assert that the screen ID of the page contains: "EIM__CorporateCustomerSummary"
    When I select "Exemptions" tab on Personal Customer Summary screen
    Then I assert that the screen ID of the page contains: "EIM_Customer_Exemptions"
    And I assert that the "ListeExemptionPays_S18 (AML - Suspicious Activity)" option is visible on the Customer Exemptions Exempt List
    And I assert that the Country field on the Customer Exemptions screen is visible

  @TC_SCREENS_BACKOFFICE_22
  Scenario: TC_SCREENS_BACKOFFICE_22
    When I log into NetReveal as "adminfr"
    And I am on Main Menu
    And I open menu item: "Back Office->Clients->Clients"
    Then I assert that the title of the page contains: "EIM Investigator: Recherche client"
    When I am providing and submitting a search criteria on Customers:
      | field         | value             |
      | ID Client     | %1%               |
      | Type personne | Personne Physique |
    And I click on "1" account id link on Customers
    Then I assert that the screen ID of the page contains: "EIM__PersonalCustomerSummary"
    And I assert that the page Personal Customer Summary contains following tabs:
      | tab                     |
      | Liste des Cartes        |
      | Liste des Comptes       |
      | Evènements récents      |
      | Bénéficiaires effectifs |

  @TC_SCREENS_BACKOFFICE_26
  Scenario: TC_SCREENS_BACKOFFICE_26
    When I log into NetReveal as "adminfr"
    And I am on Main Menu
    And I open menu item: "Back Office->Clients->Parties Connectées"
    Then I assert that the title of the page contains: "EIM Investigator: Recherche Parties Connectées"
    And I assert that the screen ID of the page contains: "EIM_AccociatedParty_Search"
    And I assert that the page Accociated Party Search contains following elements:
      | element                       |
      | Matching Parties Connectées   |
      | Search for Parties Connectées |

  @TC_SCREENS_BACKOFFICE_33
  Scenario: TC_SCREENS_BACKOFFICE_33
    When I log into NetReveal as "adminfr"
    And I am on Main Menu
    And I open menu item: "Back Office->Comptes"
    Then I assert that the title of the page contains: "EIM: Recherche Comptes"
    When I am providing and submitting a search criteria on Accounts:
      | field            | value |
      | Numéro de Compte | ACC%  |
    And I click on "1" account id link on Accounts
    Then I assert that the screen ID of the page contains: "EIM_Case_SubjectAccountDetails"
    And I assert that the page Subject Account Details contains following tabs:
      | tab                |
      | Résumé             |
      | Clients            |
      | Cartes             |
      | Evènements récents |

  @TC_SCREENS_BACKOFFICE_34
  Scenario: TC_SCREENS_BACKOFFICE_34
    When I log into NetReveal as "adminfr"
    And I am on Main Menu
    And I open menu item: "Back Office->Comptes"
    Then I assert that the title of the page contains: "EIM: Recherche Comptes"
    When I am providing and submitting a search criteria on Accounts:
      | field            | value |
      | Numéro de Compte | ACC%  |
    And I click on "1" account id link on Accounts
    Then I assert that the screen ID of the page contains: "EIM_Case_SubjectAccountDetails"

  @TC_SCREENS_BACKOFFICE_36
  Scenario: TC_SCREENS_BACKOFFICE_36
    When I log into NetReveal as "adminfr"
    And I am on Main Menu
    And I open menu item: "Back Office->Comptes"
    Then I assert that the title of the page contains: "EIM: Recherche Comptes"
    When I am providing and submitting a search criteria on Accounts:
      | field            | value |
      | Numéro de Compte | ACC%  |
    And I click on "1" account id link on Accounts
    Then I assert that the screen ID of the page contains: "EIM_Case_SubjectAccountDetails"
    When I select view full details on Account Details
    Then I assert that the screen ID of the page contains: "EIM_Account_DetailsFullFacts"

  @TC_SCREENS_BACKOFFICE_39
  Scenario: TC_SCREENS_BACKOFFICE_39
    When I log into NetReveal as "adminfr"
    And I am on Main Menu
    And I open menu item: "Back Office->Transactions"
    And I select button with Plus Minus label on Transactions page
    Then I assert that following fields are displayed on transaction page Plus Minus dropdown
      | Banque bénéficiaire       |
      | Banque d'origine          |
      | Canal de transaction      |
      | Client bénéficiaire       |
      | Client émetteur           |
      | Date de transaction       |
      | Date d’Affectation        |
      | Date d’Origine            |
      | Devise de Base            |
      | Devise originale          |
      | Débit/Crédit              |
      | ID Appareil               |
      | ID Branche                |
      | ID carte                  |
      | ID Compte                 |
      | ID Transaction            |
      | ID guichet                |
      | Instrument                |
      | Localisation              |
      | Mention                   |
      | Montant de la transaction |
      | Montant d’Origine         |
      | Nom de Contrepartie       |
      | Périmètre                 |
      | Statut de Transaction     |
      | Système d'Origine         |
      | Type de transaction       |
      | Unité organisationelle    |
    And I open menu item: "Back Office->Clients->Clients"
    Then I assert that the screen ID of the page contains: "EIM_Customer_Search"
    And I assert that following tabs are available on Customer Search screen:
     | name of tab                  | screen ID                  |
     | Recherche Parties Connectées | EIM_AccociatedParty_Search |
     | Recherche de contreparties   | EIM_Counterparty_Search    |

  @TC_SCREENS_BACKOFFICE_40
  Scenario: TC_SCREENS_BACKOFFICE_40
    When I log into NetReveal as "adminfr"
    And I am on Main Menu
    And I open menu item: "Back Office->Transactions"
    Then I assert that the screen ID of the page contains: "EIM_iTransactionsSearch"
    When I am providing and submitting a search criteria on Transactions:
      | field          | value |
      | ID Transaction | TXN%  |
      | Débit/Crédit   | Crédit|
    And I click on "1" transaction link on Transactions
    Then I assert that the screen ID of the page contains: "EIM__iTransactionSummaryDetails"
    Then I assert that the page Transaction Summary Details contains following tabs:
      | tab                     |
      | Résumé                  |
      | Alertes                 |
      | Dossiers                |
      | Bénéficiaire            |
      | Contrepartie (Emetteur) |
    Then I assert the page Transaction Summary Details contains following sections:
      | section                                                           |
      | Synthèse transaction                                              |
      | Détails pour Prêt / Assurance / Crédit-Bail / portefeuille Titres |

  @TC_SCREENS_BACKOFFICE_41
  Scenario: TC_SCREENS_BACKOFFICE_41
    When I log into NetReveal as "adminfr"
    And I am on Main Menu
    And I open menu item: "Back Office->Transactions"
    Then I assert that the screen ID of the page contains: "EIM_iTransactionsSearch"
    When I am providing and submitting a search criteria on Transactions:
      | field          | value |
      | ID Transaction | TXN%  |
    And I click on "1" transaction id link on Transactions
    Then I assert that the screen ID of the page contains: "EIM__iTransactionSummaryDetails"
    And  I assert that the following fields are displayed on Transaction summary details section
      | field                        |
      | N°contrat                    |
      | Libellé du contrat           |
      | Code ISIN                    |
      | Intitulé du titre (ou fonds) |
      | Valeur cotée (O/N)           |
      | Type de valeur               |
      | Nature de prêt               |
      | Montant initial (EUR)        |
      | Date d'ouverture             |
      | Quantité de titres           |
      | Place du marché              |
      | Place de contre-partie       |
      | Flag "Pays exotique"         |