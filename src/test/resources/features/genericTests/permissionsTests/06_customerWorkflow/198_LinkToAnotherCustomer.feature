#mvn clean verify -Dtags="@GEN_198_LinkToAnotherCustomer" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCustomer
@GEN_198_LinkToAnotherCustomer
@ignore

Feature: Permissions - 198 - Customer - Link To Another Customer

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can link to another customer
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers
    And I select the first available Customer on Customers Page
    And I navigate to "Subject" tab on Customer Details Page
    And I navigate to "Customers" tab in Subject tab on Customer Details Page
    And I link another "Personal" Customer on Customer Details Page
    Then I assert that selected Customer is linked to Customer on Customer Details Page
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