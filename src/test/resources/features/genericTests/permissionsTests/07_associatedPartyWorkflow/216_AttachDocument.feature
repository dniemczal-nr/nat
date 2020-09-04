#mvn clean verify -Dtags="@GEN_216_AttachDocument" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAssociatedParty
@GEN_216_AttachDocument
@ignore

Feature: Permissions - 216 - Associated Party - Attach Document

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can remove document from associated party
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I search any Associated Party on Associated Parties Page
    And I select the first available Associated Party on Associated Parties Page
    And I navigate to "Content" tab on Associated Party Details Page
    And I navigate to "Attached Files" tab on Associated Party Details Page
    And I attach document on Associated Party Details Page
    Then I assert that remembered document is present on Associated Party Details Page
    And I log out using browser

    Examples:
      | user                      |
	  | L1_Analyst                |
	  | L1_Analyst_external_CC    |
	  | L1_Supervisor             |
	  | L1_Supervisor_external_CC |
	  | L2_Supervisor             |
	  | L2_Analyst                |
	  | Competence_Center_Manager |