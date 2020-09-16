#mvn clean verify -Dtags="@GEN_188_AddAssociatedInformation" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCustomer
@GEN_188_AddAssociatedInformation
@ignore

Feature: Permissions - 188 - Customer - Add Associated Information

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can add Associated Information to customer
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers
    And I select the first available Customer on Customers Page
    And I access Associated Information tab on Customer Details Page
    And I Add Associated Information about Arrest Details on Customer Details Page
    Then I assert that correct Associated Information about Arrest Details is present on Customer Details Page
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