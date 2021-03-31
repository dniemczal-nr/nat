#mvn clean verify -Dcucumber.filter.tags="@GEN_148_Email_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
@NetRevealGenericPermissionsCase2
@GEN_148_Email
@NetRevealGenericPermissionsCase_D2
@NetRevealGenericPermissionsCase2_D2
@GEN_148_Email_D2

Feature: Permissions - 148 - Case - Email

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can send an email
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I select the first not locked Case on All Cases Page
    And I navigate to "Content" tab on Case Details Page
    And I navigate to "Email" Tab in Content Tab on Case Details Page
    And I send Email to "user@baesystems.com" on on Case Details Page
    Then I assert that remembered email is present on Case Details Page

    Examples:
      | user                          |
	  | ISP L2 Supervisor             |
	  | ISP L2 Analyst                |
	  | ISP Competence Center Manager |
	  | ISP QA Team                   |