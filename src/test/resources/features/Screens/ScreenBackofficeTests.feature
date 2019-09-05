#mvn clean verify -Dtags="@TC_SCREENS_BACKOFFICE_13" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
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
    When I select "Exemptions" tab on Corporate Customer Summary screen
    Then I assert that the screen ID of the page contains: "EIM_Customer_Exemptions"
    And I assert that the "ListeExemptionPays_S18 (AML - Suspicious Activity)" option is visible on the Customer Exemptions Exempt List
    And I assert that the Country field on the Customer Exemptions screen is visible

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

  @TC_SCREENS_BACKOFFICE_02
  Scenario: TC_SCREENS_BACKOFFICE_02
    When I log into NetReveal as "adminfr"
    And I am on Main Menu
    And I open menu item: "Back Office->Clients->Clients"
    Then I assert that the screen ID of the page contains: "EIM_Customer_Search"
    And I assert that following sections are available on Customer Search screen:
     | name of tab                  | screen ID                  |
     | Recherche Parties Connectées | EIM_AccociatedParty_Search |
     | Recherche de contreparties   | EIM_Counterparty_Search    |

  @TC_SCREENS_BACKOFFICE_08
  Scenario: TC_SCREENS_BACKOFFICE_08
    When I log into NetReveal as "adminfr"
    And I am on Main Menu
    And I open menu item: "Back Office->Clients->Clients"
    Then I assert that the title of the page contains: "EIM Investigator: Recherche client"
    When I am providing and submitting a search criteria on Customers:
      | field         | value             |
      | Nom du client | %A%               |
      | Type personne | Personne Morale   |
    And I click on "1" account id link on Customers
    Then I assert that the screen ID of the page contains: "EIM__CorporateCustomerSummary"
    And I assert that the page Corporate Customer Summary contains following tabs:
      | tab                     |
      | Synthèse du client      |
      | Synthèse des Comptes    |
      | Informations associées  |
      | Liste des Comptes       |
      | Bénéficiaires effectifs |