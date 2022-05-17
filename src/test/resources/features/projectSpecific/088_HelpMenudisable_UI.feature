#mvn clean verify -Dcucumber.filter.tags="@PRO_088_HelpMenudisable_UI"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
#@NetRevealGenericPermissionsCdd
@PRO_088_HelpMenudisable_UI
@BHFSGEP-921
@screenshot

Feature: Project Specific - 088 - Help Menu disable -In UI - In NR UI, verify the help menu as disable state

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Help Menu disable
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I click element by id: "menu_1.li0"
    And I click on link with text: "About"

    Examples:
      | user                       |
      | admin                      |