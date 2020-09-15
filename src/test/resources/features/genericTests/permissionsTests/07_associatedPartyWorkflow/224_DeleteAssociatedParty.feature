#mvn clean verify -Dtags="@GEN_224_DeleteAssociatedParty" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsAssociatedParty
@GEN_224_DeleteAssociatedParty
@ignore

Feature: Permissions - 224 - Associated Party - Delete Associated Party

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can delete associated party
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I search Associated Party from "Manual" source and category "" on Associated Parties Page
    And I select the first available Associated Party on Associated Parties Page
    And I get Associated Party Name on Associated Party Details Page
    And I navigate to "Summary" tab on Associated Party Details Page
    And I make sure there are no linked Cases on Associated Party Details Page
    And I navigate to "Alerts" tab on Associated Party Details Page
    And I make sure there are no linked Alerts on Associated Party Details Page
    And I navigate to "Subjects" tab on Associated Party Details Page
    And I navigate to "Customers" tab in Subject tab on Customer Details Page
    And I make sure there are no linked Customers in Subjects tab on Associated Party Details Page
    And I make sure there are no linked Customers in Subjects tab on Associated Party Details Page
    And I navigate to "Subjects" tab on Associated Party Details Page
    And I navigate to "Other Associated Parties" tab in Subject tab on Customer Details Page
    And I make sure there are no linked Associated Party in Subjects tab on Associated Party Details Page
    And I navigate to "Summary" tab on Associated Party Details Page
    And I delete Associated Party on Associated Party Details Page
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Associated Parties"
    And I search remembered Associated Party on Associated Parties Page
    Then I assert that remembered Associated Party is not present on Associated Parties Page
    And I log out using browser

    Examples:
      | user                          |
	  | isp l1 analyst                |
	  | l1 analyst - external cc      |
	  | isp l1 supervisor             |
	  | l1 supervisor - external cc   |
	  | isp l2 supervisor             |
	  | isp l2 analyst                |
	  | isp competence center manager |