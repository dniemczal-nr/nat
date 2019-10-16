#mvn clean verify -Dtags="@TC441364" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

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

  @TC441363
  @TC441364
  @TC441366
  Scenario Outline: CP_Age de la PM - Positive
    When I open menu item: "Back Office->Clients->Clients"
    Then I assert that the screen ID of the page contains: "EIM_Customer_Search"
    When I search for Customer using ID "<ID>" on customer page
    And I open customer with ID "<ID>" on customer page
    Then I assert that the screen ID of the page contains: "EIM__CorporateCustomerSummary"
    And I verify Date of creation and save age of the customer
    When I save age score "<VariableRSF>" in data container on Risque client tab on Corporate Customer Summary page
    And I am on Main Menu
    And I open menu item: "Scenario Manager - CDD->Gestion des Listes Partagées"
    And I open production Configuration on CDD Page
    And I open "<List>" list details on CDD Configuration details page
    Then I assert that age RISK_WEIGHT is correct using saved Data on CDD Configuration details page
    Examples:
      | ID                 | VariableRSF  | List                     |
            #CP_Age de la PM_001-PM-POS
      | QATCCUSTCDD022_001 | Age de la PM | CorporateCustomerAgeRisk |
            #CP_Age de la PM_002-PM-POS
      | QATCCUSTCDD022_002 | Age de la PM | CorporateCustomerAgeRisk |
            #CP_Age de la PM_005-PM-CON
      | QATCCUSTCDD022_002 | Age de la PM | CorporateCustomerAgeRisk |

  @TC441365
  Scenario Outline: CP_Age de la PM - Negative
    When I open menu item: "Back Office->Clients->Clients"
    Then I assert that the screen ID of the page contains: "EIM_Customer_Search"
    When I search for Customer using ID "<ID>" on customer page
    And I open customer with ID "<ID>" on customer page
    Then I assert that the screen ID of the page contains: "EIM__CorporateCustomerSummary"
    And I verify Date of birth of the customer is present
    And I assert that "<VariableRSF>" field is not present on Risque client tab on Corporate Customer Summary page
    Examples:
      | ID                 | VariableRSF  |
            #CP_Age de la PM_003-PP-NEG
      | QATCCUSTCDD022_003 | Age de la PM |