#mvn clean verify -Dcucumber.filter.tags="@GEN_139_UnlinkCard_D1" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
@NetRevealGenericPermissionsCase2
@GEN_139_UnlinkCard
@NetRevealGenericPermissionsCase_D1
@NetRevealGenericPermissionsCase1_D1
@GEN_139_UnlinkCard_D1

Feature: Permissions - 139 - Case - Unlink a Card

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can unlink a card
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I select the first not locked Case on All Cases Page
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Cards" Tab in Entities Tab on Case Details Page
    And I link Card if there is no Card linked on Case Details Page
    And I get first Card Number on Case Details Page
    And I unlink first Entity on Case Details Page
    Then I assert that remembered Card is not present on Case Details Page

    Examples:
      | user            |
	  | ISP AML Analyst |
	  | ISP AML Officer |