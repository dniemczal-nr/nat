#mvn clean verify -Dtags="@GEN_010_SendEmail" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
@GEN_010_SendEmail
@ignore

Feature: Permissions - 010 - Alert - Send Email

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can send an email(s) (mass action)
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts on All Alerts Page
    And I select first alert checkbox on All Alerts Page
    And I send Email to "user@baesystems.com" on All Alerts Page
    Then I assert that "Workflow action completed" label is present on All Alerts Page
    And I select the first available alert on All Alerts Page
    And I navigate to "Content" tab on Alert Details Page
    And I navigate to "Email" Tab in Content Tab on Alert Details Page
    Then I assert that remembered email is present on Alert Details Page
    And I log out using browser

    Examples:
      | user                          |
	  | isp l1 analyst                |
	  | l1 analyst - external cc      |
	  | isp l1 supervisor             |
	  | l1 supervisor - external cc   |
	  | isp competence center manager |