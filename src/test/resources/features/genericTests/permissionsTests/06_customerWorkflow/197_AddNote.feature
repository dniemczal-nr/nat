#mvn clean verify -Dtags="@GEN_197_AddNote" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCustomer
@GEN_197_AddNote
@ignore

Feature: Permissions - 197 - Customer - Add Note

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can add note to customer
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers
    And I select the first available Customer on Customers Page
    And I navigate to "Content" tab on Customer Details Page
    And I navigate to "Notes" tab in Content tab on Customer Details Page
    And I add a note on Customer Details Page
    Then I assert that note is added and contains appropriate information

    Examples:
      | user                           |
	  | aml_analyst                    |
	  | aml_officer                    |
	  | relationship_manager           |
	  | assistant_relationship_manager |
	  | general_manager                |