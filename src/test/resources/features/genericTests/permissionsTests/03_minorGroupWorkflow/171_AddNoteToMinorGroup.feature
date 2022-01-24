#mvn clean verify -Dcucumber.filter.tags="@GEN_171_AddNote" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsMinorGroup
@GEN_171_AddNote

Feature: Permissions - 171 - Minor Groups - Add Note to Minor Group

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can add note to minor group
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Minor Groups"
    And I search all Minor Groups in status "New" on All Minor Groups Page
    And I select first available Minor Group
    And I select Notes button from Assemble and View Information section on Minor Groups Details Page
    And I am adding a note to Minor Group on Minor Groups Details Page
    Then I assert that Minor Group has added note with the specific text

    Examples:
      | user                       |
      | admin                      |
      | test_analyste_lab          |
      | test_auditeur              |
      | test_administrateur_metier |
      | test_administrateur_it     |