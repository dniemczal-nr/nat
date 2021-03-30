#mvn clean verify -Dcucumber.filter.tags="@GEN_050_LinkAssociatedPartiesToNewAlert_D1" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
@NetRevealGenericPermissionsAlert2
@GEN_050_LinkAssociatedPartiesToNewAlert
@NetRevealGenericPermissionsAlert_D1
@NetRevealGenericPermissionsAlert2_D1
@GEN_050_LinkAssociatedPartiesToNewAlert_D1

Feature: Permissions - 050 - Alert - Link Associated Party(s) To New Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link associated party(s) to new alert (mass action)
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I search any Associated Party on Associated Parties Page
    And I get first Associated Party Name on Associated Parties Page
    And I select first Associated Party checkbox on Associated Parties Page
    And I link Associated Party to new Alert on Associated Parties Page (Mass Action)
    And I am getting Alert ID from main content on Alert Details Page
    And I navigate to "Subjects" tab on Alert Details Page
    And I navigate to "Other Associated Parties" Tab in Subjects Tab on Alert Details Page
    Then I assert that remembered Associated Party is present on Alert Details Page
    When I select remembered Associated Party on Alert Details Page
    And I navigate to "Alerts" tab on Associated Party Details Page
    And I am searching for remembered alert on Associated Party Details Page
    Then I assert that Alert with remembered id is present on Associated Party Details Page

    Examples:
      | user                           |
	  | ISP AML Analyst                |
	  | ISP AML Officer                |
	  | ISP Relationship Manager       |
	  | Assistant Relationship Manager |
	  | ISP General Manager            |