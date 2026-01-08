#mvn clean verify -Dcucumber.filter.tags="@04_Assign" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AIB_WLM_Screens_Regression
@EAUV9-1171e
@temporaryTag_aib

Feature: WLM - 1171e - Alert - User can perform "Assign" action on Alert Page

  Background:
    Given I open NetReveal Environment

  Scenario Outline: "<user>" can perform "<action>" action on Alert Page
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value        |
      | Date From       | 01/12/2025   |
      | Active/Inactive | Active       |
      | Type/Sub-Type   | WLM          |
      | Status          | <initStatus> |
    And I remember and log in console First Not Locked Alert Id on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I select key action "<action>" on Alert Details Page
    And I select specific user: "<userFullName>" from user result list on the User Search page
    And I enter and remember comment on Action Comment Section on Alert Details Page
    Then I assert that Alert status is "<toStatus>" on Alert Details Page
    When I click on Audit button on Alert Details Page
    And I fill DateFrom Field With Today Date to gather the newest log entry on Alert Audit Log Page
    And I store all entries from Audit Logs tab on WLM Alert Details Page
    Then I assert that there is a row in Audit Logs entry that contains following columns values on Alert Details Page:
      | field        | value          |
      | Action       | <action>       |
      | Performed By | <userFullName> |
      | From Status  | <initStatus>   |
      | To Status    | <toStatus>     |

    Examples:
      | user  | userFullName | action | initStatus | toStatus |
      | admin | System User  | Assign | New        | New      |

  Scenario Outline: "<user>" can perform "<action>" action on Alert Page
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value        |
      | Date From       | 01/12/2025   |
      | Active/Inactive | Active       |
      | Type/Sub-Type   | WLM          |
      | Status          | <initStatus> |
    And I remember and log in console First Not Locked Alert Id on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    Then I assert that Key Action "<action>" is present on Alert Details Page
    And I assert that there are 1 Key Actions on Alert Details Page
    And I select key action "<action>" on Alert Details Page
    And I select specific user: "<userFullName>" from user result list on the User Search page
    And I enter and remember comment on Action Comment Section on Alert Details Page
    Then I assert that Alert status is "<toStatus>" on Alert Details Page
    And I assert that Key Action "Reassign" is present on Alert Details Page
    And I assert that Key Action "Recommend to Accept" is present on Alert Details Page
    And I assert that Key Action "Recommend to Reject" is present on Alert Details Page
    And I assert that there are 3 Key Actions on Alert Details Page
    When I click on Audit button on Alert Details Page
    And I fill DateFrom Field With Today Date to gather the newest log entry on Alert Audit Log Page
    And I store all entries from Audit Logs tab on WLM Alert Details Page
    Then I assert that there is a row in Audit Logs entry that contains following columns values on Alert Details Page:
      | field        | value          |
      | Action       | <action>       |
      | Performed By | <userFullName> |
      | From Status  | <initStatus>   |
      | To Status    | <toStatus>     |

    Examples:
      | user                    | userFullName            | action | initStatus | toStatus |
      | autotests_wlmsupervisor | autotest wlm supervisor | Assign | New        | New      |