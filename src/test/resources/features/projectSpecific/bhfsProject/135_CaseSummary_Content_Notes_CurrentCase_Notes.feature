#mvn clean verify -Dcucumber.filter.tags="@PRO_135_CaseSummary_Content_Notes_CurrentCase_Notes"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_135_CaseSummary_Content_Notes_CurrentCase_Notes
@Smoke_Tests
@BHFSGEP-4480
@screenshot

Feature: Project Specific - 135 - Case Summary > Content > Notes & Current Case > Notes buttons are not navigating to the right tab

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Case Summary > Content > Notes & Current Case > Notes buttons are not navigating to the right tab
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I enter value: "<id>" to text field with Id: "EIM_SearchCase_1__EIM_SearchCaseIdentifier_4"
    And I click element by id: "EIM_SearchOtherAttributes"
    And I select value: "<type>" from dropdown list with name: "DOMAIN_ID"
    And I click element by id: "Search"
    And I select the first not locked Case on All Cases Page
    And I navigate to "Content" tab on Case Details Page
    And I navigate to "Attached Files" Tab in Content Tab on Case Details Page
    And I click icon button with hint: "Case Details"
    And I navigate to "Content" tab on Case Details Page
    And I navigate to "Notes" Tab in Content Tab on Case Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I hove over element with title: "Go back to Case"
    And I hove over element with title: "Content"
    And I hove over element with title: "Attached Files"
    And I click element with label: "Attached Files"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"

    Examples:
      | user  | id | type                      |
      | admin | C% | CDD                       |
      | admin | C% | WLM                       |
      | admin | C% | CDD - ODD                 |
      | admin | C% | AML - Suspicious Activity |
      | admin | C% | Sanctions & PEP           |

