#mvn clean verify -Dtags="@GEN_180_SendNotification" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsNotification
@NetRevealGenericPermissionsOther
@GEN_180_SendNotification
@ignore

Feature:  Permissions - 180 - Notifications - Send

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can send notification
    When I open NetReveal Environment
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "My Work->My Notifications->Sent Items"
    And I send Notification to "<user>" on Sent Items Notification Page
    Then I assert that Notification is sent on Sent Items Notification Page
    And I am on Main Menu
    And I open menu item: "My Work->My Notifications->Inbox"
    Then I assert that Notification is sent on Inbox Notification Page

    Examples:
      | user                             |
      | ISP L2 Supervisor                |
      | ISP L2 Analyst                   |
      | ISP Competence Center Manager    |
      | ISP AML Officer Head Office      |
      | ISP QA Team                      |
      | ISP First level Controls         |
      | Compliance Audit                 |
      | ISP SARs Head Office Function    |