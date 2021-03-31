#mvn clean verify -Dcucumber.filter.tags="@GEN_025_LinkCardsToNewAlert_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
@NetRevealGenericPermissionsAlert1
@GEN_025_LinkCardsToNewAlert
@NetRevealGenericPermissionsAlert_D2
@NetRevealGenericPermissionsAlert1_D2
@GEN_025_LinkCardsToNewAlert_D2

Feature: Permissions - 025 - Alert - Link Card(s) To New Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link card(s) to new alert (mass action)
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Cards"
    And I search all Cards on Cards Page
    And I select first available Card checkbox on Cards Page
    And I get first available Card Number on Cards Page
    And I link Card to new Alert on Cards Page (mass action)
    And I navigate to "Entities" tab on Alert Details Page
    And I navigate to "Cards" Tab in Entities Tab on Alert Details Page
    Then I assert that remembered Card is present on Alert Details Page
    When I select remembered Card on Alert Details Page
    And I navigate to "Alerts" tab on Card Details Page
    Then I assert that remembered alert description is present on Card Details Page

    Examples:
      | user                          |
	  | ISP L1 Supervisor             |
	  | L1 Supervisor - external CC   |
	  | ISP Competence Center Manager |