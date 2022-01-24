#mvn clean verify -Dcucumber.filter.tags="@GEN_012_SendNotification" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
@GEN_012_SendNotification

Feature: Permissions - 012 - Alert - Send Notification

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can send notification from Alert screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I navigate to "Content" tab on Alert Details Page
    And I navigate to "Commentary" Tab in Content Tab on Alert Details Page
    And I send Notification to "<user>" on Alert Details Page
    Then I assert that Notification is present on Alert Details Page
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts on All Alerts Page
    And I select first alert checkbox on All Alerts Page
    And I am getting Alert ID from first Alert on All Alerts Page
    And I send Notification to "<massActionUser>" on All Alerts Page (Mass Action)
    And I search remembered Alert on All Alerts Page
    And I select the first available alert on All Alerts Page
    And I navigate to "Content" tab on Alert Details Page
    And I navigate to "Commentary" Tab in Content Tab on Alert Details Page
    Then I assert that Notification is present on Alert Details Page
    And I am on Main Menu
    And I open menu item: "My Work->My Notifications->Inbox"
    Then I assert that Notification is sent on Inbox Notification Page
    And I am on Main Menu
    And I open menu item: "My Work->My Notifications->Sent Items"
    Then I assert that Notification is sent on Sent Items Notification Page

    Examples:
      | user                       | massActionUser |
      | admin                      | System User    |
      | test_analyste_lab          | System User    |
      | test_auditeur              | System User    |
      | test_administrateur_metier | System User    |
      | test_administrateur_it     | System User    |