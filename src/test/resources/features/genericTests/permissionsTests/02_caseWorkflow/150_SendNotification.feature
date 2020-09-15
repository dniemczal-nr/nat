#mvn clean verify -Dtags="@GEN_150_SendNotification" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCase
@GEN_150_SendNotification
@ignore

Feature: Permissions - 150 - Case - Send Notification

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions send notification
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I select the first not locked Case on All Cases Page
    And I navigate to "Content" tab on Case Details Page
    And I navigate to "Commentary" Tab in Subjects Tab on Case Details Page
    And I send Notification to "<user>" on Case Details Page
    Then I assert that Notification is present on Case Details Page
    And I log out using browser

    Examples:
      | user                          |
	  | isp l2 supervisor             |
	  | isp l2 analyst                |
	  | isp competence center manager |