#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@Permission-OOTB -Dheadless=false

# Refactored: merges 3 notification features into a single scenario per user.
# Previously Read and MarkAsUnread each re-created (re-sent) a notification purely as setup,
# so the "send notification" workflow ran 3x. Now the notification is sent once and then
# read and marked as unread within the same login.
#
# This feature REPLACES the following feature files (kept in place, but with ALL their tags
# commented out so they are no longer executed by any job):
#   - Send.feature          -> "Permissions - 180 - Notifications - Send"
#   - Read.feature          -> "Permissions - 181 - Notifications - Read"
#   - MarkAsUnread.feature   -> "Permissions - 184 - Notifications - Mark As Unread"

@snb_apps_93
@Permission-OOTB
@snb_apps_93_2.06.0
@snb_apps_93_003

Feature:  OOTB - Notifications - Send, Read and Mark As Unread

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking full notification lifecycle for user with permissions
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    # ---- Send notification (once) ----
    And I open menu item: "My Work->My Notifications->Sent Items"
    And I click button with label: "Send Notification"
    And I enter value: "<search>" to text field with Id: "EIM_searchEIMUser_4__EIM_searchEIMUser_userName_7"
    And I click button with label: "Search"
    And I click on link with text: "<actionUser>"
    And I enter value: "Test Notification" to text field with Id: "EIM_NewNotificationDetails__EIM_Notification_1"
    And I click button with label: "Send"
    And I wait here for: "3" seconds
    And I assert that Notification with "Test Notification" is sent on Sent Items Notification Page
    # ---- Verify received in Inbox ----
    And I am on Main Menu
    And I open menu item: "My Work->My Notifications->Inbox"
    And I wait here for: "3" seconds
    Then I assert that Notification with "Test Notification" is sent on Inbox Notification Page
    # ---- Read the notification ----
    And I get first available Notification text on Inbox Notification Page
    And I access first available Notification on Inbox Notification Page
    Then I assert that Notification can be read on Inbox Notification Page
    # ---- Mark the notification as unread ----
    And I access first available Notification on Inbox Notification Page
    And I mark Notification as unread on Inbox Notification Page
    Then I assert that first Notification is in "Unread" status on Inbox Notification Page
    Then I am logging out

    Examples:
      | user                       | actionUser                                  | search          |
      | aml_investigator           | SNB AML Investigator Test                   | %AML%           |
      | aml_supervisor             | SNB AML Supervisor Test                     | %AML%           |
      | payment_ops_investigator   | SNB Payment Operations Investigator         | %Payment%       |
      | payment_ops_supervisor     | SNB Payment Operations Supervisor Test User | %Payment%       |
      | compliance_investigator    | SNB Compliance Investigator Test User       | %Compliance%    |
      | compliance_supervisor      | SNB Compliance Supervisor Test User         | %Compliance%    |
      | ssu_investigator           | SSU Investigator Testing                    | %SSU%           |
      | ssu_supervisor             | SSU Supervisor Test User                    | %SSU%           |
      | legal_supervisor           | SNB Legal Supervisor Test                   | %Legal%         |
      | legal_investigator         | SNB Legal Investigator Test                 | %Legal%         |
      | outgoing_coll_investigator | Outgoing Coll Investigator Test User        | %Outgoing%      |
      | outgoing_coll_supervisor   | Outgoing Coll Supervisor Test User          | %Outgoing%      |
      | inward_lg_investigator     | Inward LG Investigator                      | %Inward LG%     |
      | inward_lg_supervisor       | Inward LG Supervisor                        | %Inward LG%     |
      | incoming_coll_investigator | Incoming Coll Investigator                  | %Incoming Coll% |
      | incoming_coll_supervisor   | Incoming Coll Supervisor                    | %Incoming Coll% |
      | import_lc_investigator     | Import LC Investigator                      | %Import LC%     |
      | outward_lg_investigator    | Outward LG Investigator                     | %Outward LG%    |
      | outward_lg_supervisor      | Outward LG Supervisor                       | %Outward LG%    |
      | import_lc_supervisor       | Import LC Supervisor                        | %Import LC%     |
      | export_lc_investigator     | Export LC Investigator                      | %Export LC%     |
      | export_lc_supervisor       | Export LC Supervisor                        | %Export LC%     |
      | prescreening_investigator  | PreScreening Investigator                   | %PreScreening%  |
      | prescreening_supervisor    | PreScreening Supervisor                     | %PreScreening%  |
      | fraud_investigator         | Fraud Investigator                          | %Fraud%         |
      | fraud_supervisor           | Fraud Supervisor                            | %Fraud%         |



