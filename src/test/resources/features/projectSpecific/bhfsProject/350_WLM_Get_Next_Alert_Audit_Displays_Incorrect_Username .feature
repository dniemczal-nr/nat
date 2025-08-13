#mvn clean verify -Dcucumber.filter.tags="@350_WLM_Get_Next_Alert_Audit_Displays_Incorrect_Username " rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@350_WLM_Get_Next_Alert_Audit_Displays_Incorrect_Username
@BHFS-4675
@screenshot

Feature: Project Specific - 350 - Check if audit log show proper username

  Background:
    Given I open NetReveal Environment

  @BHFS-4786
  Scenario Outline: Check if audit log show proper username
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    And I click element by id: "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_AuditLog60_spanicon"
    And I enter value: "test wlmsupervisor" to text field with Id: "EIM_AlertAuditLogs__EIM_AlertAuditPreformedBy"
    And I make sure that value is set to descending on Alert Details Page
    Then I see value: "Get Next Alert" in cell: "3" in row: "1" in section id: "EIM_AuditLog_Results_interactiveListTable_wrapper"
    And I see value: "Assigned to user test wlmsupervisor" in cell: "4" in row: "1" in section id: "EIM_AuditLog_Results_interactiveListTable_wrapper"
    And I see value: "test wlmsupervisor" in cell: "5" in row: "1" in section id: "EIM_AuditLog_Results_interactiveListTable_wrapper"

    Examples:
     | user                  |
     | test-wlmsupervisor    |

