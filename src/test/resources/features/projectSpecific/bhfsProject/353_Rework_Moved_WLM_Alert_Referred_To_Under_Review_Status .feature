#mvn clean verify -Dcucumber.filter.tags="@353_Rework_Moved_WLM_Alert_Referred_To_Under_Review_Status" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@353_Rework_Moved_WLM_Alert_Referred_To_Under_Review_Status
@BHFS-4660
@screenshot

Feature: Project Specific - 353 - Check if Rework action was moved to Under Review

  Background:
    Given I open NetReveal Environment

  @BHFS-3071
  Scenario Outline: Check if rework action not visible on status Referred
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that supplementary view is set to "ab-collapse collapsed" on All Alerts Page
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Referred" from dropdown list with name: "STATUS_ID"
    And I select value: "WLM" from dropdown list with name: "DOMAIN_ID"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    Then I not see element with id: "WLMBHFS_Rework_ReferredToUnderreview_spanicon"

    Examples:
     | user                  |
     | test-wlminvestigator  |

  @BHFS-3071
  Scenario Outline: Check if Rework action was moved to Under Review
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I update xml RT messages via REST API from file "./testFiles/realTimeMessages/message_4560_WLM.xml" and store Response Info
    And I send xml RT messages via REST API from file "./testFiles/realTimeMessages/message_4560_WLM.xml" and store Response Info
    And I open menu item: "Group Work->All Alerts"
    And I make sure that supplementary view is set to "ab-collapse collapsed" on All Alerts Page
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_ID"
    And I select value: "WLM" from dropdown list with name: "DOMAIN_ID"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    And I get Alert ID from main content on Alert Details Page
    And I run action: "Refer" with reason: "Investigation Needed"
    And I run action: "Rework"

    Examples:
      | user                  |
      | test-wlmsupervisor    |