#mvn clean verify -Dcucumber.filter.tags="@SOG_009_WFCustomerFieldsRenamed" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsWorkflow
@SOG_009_WFCustomerFieldsRenamed
@screenshot

Feature: Sogecap Specific - 009 - Customer Screen Renamed Fields

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Customer Screen Renamed Fields
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Recherche->Clients"
    And I wait for end of the processing
    Then I see field: "Nom ou raison sociale" in section: "Rechercher clients"
    When I click element by id: "EIM_OtherCustAttributesPartition"
    Then I see field: "Profil de risque" in section: "Rechercher clients"

    Examples:
      | user                 |
      | test_analyste_lab_fr |