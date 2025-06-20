#mvn clean verify -Dcucumber.filter.tags="@GEN_151_LinkToAnotherCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

  #Functionality Not working as intednded

#@NetRevealGenericPermissions
#@NetRevealGenericPermissionsCase
@All
@Smoke
@GEN_151_LinkToAnotherCase
@ignore
@NetRevealOOTB

Feature: Permissions - 151 - Case - Link to Another Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link to another case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I select the first not locked Case on All Cases Page
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Related Cases" Tab in Entities Tab on Case Details Page
    And I link another Case to current Case in Related Cases tab on Case Details Page
    And I enter remembered value: "caseName" to text field with ID: "EIM_CaseEntitiesSimilarCases_interactiveListTable_EIM_CaseEntitiesSimilarCases_CaseID_filterCell_0"
    Then I assert that remembered Case is present on Case Details Page

    Examples:
      | user                 |
      | admin                |
      | test-wlminvestigator |
      | test-wlmsupervisor   |
      | test-cddinvestigator |
      | test-cddsupervisor   |
