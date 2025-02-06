#mvn clean verify -Dcucumber.filter.tags="@354_Refer_Moved_WLM_Alert_Under_Review_To_Referred_Status"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@354_Refer_Moved_WLM_Alert_Under_Review_To_Referred_Status.feature
@BHFS-4660
@screenshot

Feature: Project Specific - 354 - Check if Refer action was moved to Under Review

  Background:
    Given I open NetReveal Environment

  @BHFS-3072
  Scenario Outline: Check if Refer action was moved to Under Review
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that supplementary view is set to "ab-collapse collapsed" on All Alerts Page
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Under Review" from dropdown list with name: "STATUS_ID"
    And I select value: "WLM" from dropdown list with name: "DOMAIN_ID"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    And I click button with label: "Outcome"
    And I click on check box with id: "allboxId_WLMBHFS_SimplyOutcomeAndReasonforPEP"
    And I click button with label: "Mass Outcome For Selected Matches"
    And I click element by id: "WLM_MultipleOutcomeActionSimplyWLM_SaveMassActionOutcomeSimply10"
    And I run action: "Refer"
    And I enter the comment on Action Comment Section on Alert Details Page
    And I click element by id: "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_AuditLog60_spanicon"
    Then I see status: "Referred"
    And I see text: "System User" in: " PERFORMED_BY"
    
    Examples:
      | user                  |
      | test-wlminvestigator  |

  @WIP
  @BHFS-3072
  Scenario Outline: Check if Refer action was moved to Under Review
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that supplementary view is set to "ab-collapse collapsed" on All Alerts Page
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "Under Review" from dropdown list with name: "STATUS_ID"
    And I select value: "WLM" from dropdown list with name: "DOMAIN_ID"
    And I am searching for all alerts on All Alerts Page
    And I select the first available alert on All Alerts Page
    And I see link with text: "Refer"

    Examples:
      | user                  |
      | test-wlmsupervisor    |