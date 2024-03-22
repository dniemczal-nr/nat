@all
@cdd_odd
@P1
@CDD_ODD_ReadOnly
Feature: [BASE][P1] CDD ODD - Alert Read Only

  Background:
    Given I open environment

  @DNBPLATMIG-1995
    @DNBPLATMIG-2038
  Scenario Outline: [DNBPLATMIG-1995][DNBPLATMIG-2038] Test for Home Page
    When I log into application by login: "admin" and password: "password"
    And I select menu option: "Administration->Authentication->Users" to call screen
    And I enter value: "<secondUser>" to filter field: "Login"
    And I click on link in row: "1" in field "LOGIN" in section name: "Users"
    And I click on tab with label: "Details"
    And I select value: "<homePage>" from dropdown list with name: "HOME_PAGE_ID"
    And I click button with label: "Save"
    And I logout from application
    And I log into application by login: "<secondUser>" and password: "<secondUserPass>"
    Then I see warning containing message: "Your privileges do not allow you to view this screen."
    And I logout from application

    Examples:
      | homePage                 | secondUser           | secondUserPass |
      | DNB_WLM_HomePage         | testuser_oddreadonly | Password1      |
      | DNB_GenericHomePage      | cdd_readonly         | Password1      |
      | DNB_InvestigatorHomePage | cdd_readonly         | Password1      |

  @DNBPLATMIG-1995
  Scenario: [DNBPLATMIG-1995] Test for invisibility of key actions in any Alert
    When I log into application by login: "testuser_oddreadonly" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I click button with label: "Clear"
    And I select current date to
    And I click button with label: "Search"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    Then I do not see any key actions
    And I logout from application

  @DNBPLATMIG-1995
  @DNBPLATMIG-2146
  @DNBPLATMIG-2777
  Scenario: [DNBPLATMIG-1995][DNBPLATMIG-2146][DNBPLATMIG-2777] Test for no functionality for Cases and Alerts
    When I log into application by login: "testuser_casereadonly" and password: "Password1"
    When I select menu option: "Group Work->All Cases" to call screen
    And I enter value: "%0%" to text field: "CASE_IDENTIFIER"
    And I click button with label: "Search"
    And I click on link in row: "1" in field "CASE_NAME" in section name: "Matching Cases"
    Then I do not see button with label: "Save"
    And I do not see any element with id: "EIM_Narrative_3EIM_CaseNarrativeCancel_20_spanicon"
    And I logout from application

  @DNBPLATMIG-3119
  Scenario Outline: [AC S3][DNBPLATMIG-3119] Change of presentation in audit log and group work-all alerts for permission read only on alerts: Name of controller/investigator to be hidden
    When I log into application by login: "dnb_norwegian_aml_controller" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I select View with name: "Generic"
    And I click button with label: "Clear"
    And I select current date to
    And I open section with text: "Supplementary Attributes" if it is not opened
    And I select value: "<domain>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "New" from dropdown list with name: "STATUS_RESOURCE_KEY"
    And I click button with label: "Search"
    And I click on first link in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    And I click element with label: "Alert Management"
    And I store value in field: "ALERT_IDENTIFIER"
    And I click Key Action button with label: "Assign To Me"
    And I logout from application
    And I log into application by login: "<user>" and password: "Password1"
    And I select menu option: "Group Work->All Alerts" to call screen
    And I click button with label: "Clear"
    And I enter value: "[ALERT_IDENTIFIER]" to text field: "ALERT_IDENTIFIER"
    And I click button with label: "Search"
    Then I see value: "Permission denied" in field: "ASSIGNED_TO" in row: "1" in section name: "Matching Alerts"
    And I click on link in row: "1" in field "ALERT_IDENTIFIER" in section name: "Matching Alerts"
    When I click element with label: "Audit Log"
    Then I see value: "Permission denied" in field: "cell_EIM_AuditPerformedBy" in row: "1" in section name: "Audit Log"
    When I select tab: "Audit" in Assemble and View Alert Information menu
    And I select performed current date to with hint performed between to
    And I click button with label: "Search"
    Then I see value: "Permission denied" in field: "cell_DNB_AuditAlertPerformedBy" in row: "1" in section name: "Audit Log"
    And I logout from application

    Examples:
      | user                 | domain                    |
      | cdd_readonly         | CDD - Customer Acceptance |
      | testuser_oddreadonly | CDD - ODD                 |