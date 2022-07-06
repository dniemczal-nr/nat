#mvn clean verify -Dcucumber.filter.tags="@SOG_010_WFCustomerRisque" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsWorkflow
@SOG_010_WFCustomerRisque
@screenshot

Feature: Sogecap Specific - 010 - Customer Screen CDD Risque Fields

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Customer Screen CDD Risque Fields
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Recherche->Clients"
    And I wait for end of the processing
    And I click element by id: "EIM_OtherCustAttributesPartition"
    Then I see field: "Profil de risque" in section: "Rechercher clients"
    And I see value: "Allégé" in field: "EIM_SearchCustomer__RISK_SCORE_NAME"
    And I see value: "Standard" in field: "EIM_SearchCustomer__RISK_SCORE_NAME"
    And I see value: "Renforcé" in field: "EIM_SearchCustomer__RISK_SCORE_NAME"
    And I see value: "Accru" in field: "EIM_SearchCustomer__RISK_SCORE_NAME"
    And I see value: "Blocage" in field: "EIM_SearchCustomer__RISK_SCORE_NAME"

    Examples:
      | user                 |
      | test_analyste_lab_fr |