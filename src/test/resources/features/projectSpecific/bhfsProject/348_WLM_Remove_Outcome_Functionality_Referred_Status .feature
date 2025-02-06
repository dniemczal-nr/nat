#mvn clean verify -Dcucumber.filter.tags="@348_WLM_Remove_Outcome_Functionality_Referred_Status" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@348_WLM_Remove_Outcome_Functionality_Referred_Status
@BHFS-4317
@screenshot

Feature: Project Specific - 348 - Check if Outcome button not is visible

  Background:
    Given I open NetReveal Environment

  @BHFS-4554
  Scenario Outline: Check if Outcome button not is visible
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that supplementary view is set to "ab-collapse collapsed" on All Alerts Page
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Referred" from dropdown list with name: "STATUS_ID"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    Then I do not see link with id: "WLMBHFS_BatchMatchResult_ListMatches_Limited_EimInt_v47WLMBHFS_OutcomeAndReason25"

    Examples:
     | user                  |
     | test-wlminvestigator  |
     | test-wlmsupervisor    |
#     | test-wlml3            |
