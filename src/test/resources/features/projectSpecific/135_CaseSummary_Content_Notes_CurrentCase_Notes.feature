#mvn clean verify -Dcucumber.filter.tags="@PRO_135_CaseSummary_Content_Notes_CurrentCase_Notes" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCdd
@PRO_135_CaseSummary_Content_Notes_CurrentCase_Notes
@BHFSGEP-4480
@screenshot

Feature: Project Specific - 135 - Case Summary > Content > Notes & Current Case > Notes buttons are not navigating to the right tab

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Case Summary > Content > Notes & Current Case > Notes buttons are not navigating to the right tab
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I select the first not locked Case on All Cases Page
    And I navigate to "Content" tab on Case Details Page
    And I navigate to "Attached Files" Tab in Content Tab on Case Details Page
    And I click icon button with hint: "Case Details"
    And I navigate to "Content" tab on Case Details Page
    And I navigate to "Notes" Tab in Content Tab on Case Details Page
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"

    Examples:
      | user  |
      | admin |

