@ignore
@REVIEW_ME
@all
@common
@P3
@Notifications
Feature: [BASE][P3] Check for notification sending

  Background:
    Given I open environment

  @DNBPLATMIG-34
  Scenario: Alerts searching in All Alerts screen
    And I log into application by login: "admin" and password: "password"
    And I go to alert details related to message "AT#T#2019#Notification_01" and store alert ID in ALERT_IDENTIFIER
    And I run Reassign for Investigation action and assign alert to: "admin lastname" with comment: "AT notification test"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I click on link with text: "My Notifications"
    And I search value: "[ALERT_IDENTIFIER]" in field "FirstLineOfNotification" in section id "EIM_ListNotificationMyNotifNotificationsInbox" and store row number in ROW_NUMBER
    And I click on link in row: "[ROW_NUMBER]" in field "cell_EIM_FirstLineOfNotification_WA" in section id: "EIM_ListNotificationMyNotifNotificationsInbox"
    And I see value: "admin lastname" in text field: "FROM_USER"
    And I see value: "admin lastname" in text field: "TO_USER"
    And I select menu option: "Logout" to call screen
    And I am on login page
