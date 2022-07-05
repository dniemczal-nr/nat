#mvn clean verify -Dcucumber.filter.tags="@SOG_014_WFAuditorSanityAccessChecks" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsWorkflow
@SOG_014_WFAuditorSanityAccessChecks
@screenshot

Feature: Sogecap Specific - 014 - Auditor Sanity Access Checks

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Auditor Sanity Access Checks
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Policies"
    Then I assert that the title of the page contains: "Policy Search"
    When I am on Main Menu
    And I open menu item: "Back Office->Operations"
    Then I assert that the title of the page contains: "<title>"
    And I click browse button with name: "<string>" and upload file: "<string>"

    Examples:
      | user          |
      | test_auditeur |