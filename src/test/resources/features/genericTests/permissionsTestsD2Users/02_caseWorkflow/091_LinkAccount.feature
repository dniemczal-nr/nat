#mvn clean verify -Dcucumber.filter.tags="@GEN_091_LinkAnAccount_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
@NetRevealGenericPermissionsCase1
@GEN_091_LinkAnAccount
@NetRevealGenericPermissionsCase_D2
@NetRevealGenericPermissionsCase1_D2
@GEN_091_LinkAnAccount_D2

Feature: Permissions - 091 - Case - Link An Account

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link an account
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I select the first not locked Case on All Cases Page
    And I navigate to "Case Details" tab on Case Details Page
    And I am getting Case Name on Case Details Page
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Accounts" Tab in Entities Tab on Case Details Page
    And I link Account To current Case in Accounts tab on Case Details Page
    Then I assert that remembered Account is present on Case Details Page
    When I select remembered Account on Case Details Page
    And I navigate to "Summary" tab on Account Details Page
    Then I assert that Case with remembered Name is present on Account Details Page

    Examples:
      | user                          |
	  | ISP L2 Supervisor             |
	  | ISP L2 Analyst                |
	  | ISP Competence Center Manager |
	  | ISP QA Team                   |