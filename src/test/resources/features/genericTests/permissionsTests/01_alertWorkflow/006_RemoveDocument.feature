#mvn clean verify -Dtags="@GEN_006_RemoveDocument" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAlert
@GEN_006_RemoveDocument
@ignore

Feature: Permissions - 006 - Alert - Remove Document

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can remove document
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for all alerts on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I navigate to "Content" tab on Alert Details Page
    And I navigate to "Attached Files" Tab in Content Tab on Alert Details Page
    And I attach document if there is no attachment added on Alert Details Page
    And I get first attached document name on Alert Details Page
    And I delete first attached document using trash icon on Alert Details Page
    Then I assert that remembered document is deleted on Alert Details Page
    And I log out using browser

    Examples:
      | user                      |
	  | L1_Analyst                |
	  | L1_Analyst_external_CC    |
	  | L1_Supervisor             |
	  | L1_Supervisor_external_CC |
	  | Competence_Center_Manager |