#mvn clean verify -Dtags="@TC441409" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealCasa
@P1
@NoWLM
@Cdd

Feature: CDD Customer tests

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "adminfr"
    And I am on Main Menu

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
