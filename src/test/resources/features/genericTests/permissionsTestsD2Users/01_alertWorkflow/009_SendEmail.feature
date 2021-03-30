#mvn clean verify -Dcucumber.filter.tags="@GEN_009_SendEmail_D2" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
@NetRevealGenericPermissionsAlert1
@NetRevealGenericPermissionsAlert01
@GEN_009_SendEmail
@NetRevealGenericPermissionsAlert_D2
@NetRevealGenericPermissionsAlert1_D2
@GEN_009_SendEmail_D2

Feature: Permissions - 009 - Alert - Send Email

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can send an email
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I am getting Alert ID from main content on Alert Details Page
    And I navigate to "Content" tab on Alert Details Page
    And I navigate to "Email" Tab in Content Tab on Alert Details Page
    And I send Email to "user@baesystems.com" on Alert Details Page
    Then I assert that remembered email is present on Alert Details Page

    Examples:
      | user                          |
	  | ISP L1 Analyst                |
	  | L1 Analyst - external CC      |
	  | ISP L1 Supervisor             |
	  | L1 Supervisor - external CC   |
	  | ISP Competence Center Manager |
	  | ISP QA Team                   |