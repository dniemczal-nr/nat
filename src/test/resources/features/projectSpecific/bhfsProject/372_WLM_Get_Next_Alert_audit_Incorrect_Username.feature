#mvn clean verify -Dcucumber.filter.tags="@372_WLM_Get_Next_Alert_audit_Incorrect_Username"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@372_WLM_Get_Next_Alert_audit_Incorrect_Username
@BHFS-4968
@screenshot

Feature: Project Specific - 372 - Check outcome for Standard Risk SIPs Alternate Name DOB and CTRY

  Background:
    Given I open NetReveal Environment

  @BHFS-4786
  Scenario Outline: Check outcome for Standard Risk SIPs Alternate Name DOB and CTRY
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    And I click element by id: "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_AuditLog60_spanicon"
    And I see text: "Assigned to user test wlmsupervisor" in: " COMMENT_TEXT"

    Examples:
      | user                 |
      | test-wlmsupervisor   |
