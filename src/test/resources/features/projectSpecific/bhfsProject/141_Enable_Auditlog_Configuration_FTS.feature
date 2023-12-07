#mvn clean verify -Dcucumber.filter.tags="@PRO_141_Enable_Auditlog_Configuration_FTS"-Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCdd
@PRO_141_Enable_Auditlog_Configuration_FTS
@BHFSGEP-3664
@screenshot

Feature: Project Specific - 141 - Enable Audit log configuration for FTS

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Enable Audit log configuration for FTS
    When I log into NetReveal as "<user>"
    And I click element by id: "search-button"
    And I enter value: "cddsupervisor" to text field with Id: "ftsSearchInput"
    And I click element by id: "search-submit-button"
    And I am on Main Menu
    And I open menu item: "Administration->Auditing->Audit Log Search"
    And I wait here for: "2" seconds
    And I select value: "cddsupervisor" from dropdown list with name: "LOGIN"
    And I click element by id: "Search_spanicon"
    Then I see text: "View" in: "cell_base_AuditLogActionName"
    And I see text: "FTS_SEARCH_TEXT" in: "cell_base_AuditLogEntityInitialState"


    Examples:
      | user  |
      | admin |
