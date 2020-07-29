#mvn clean verify -Dtags="@ChangeRelationshipTypeOfCustomerToCustomer" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspPermissions
@P3
@ChangeRelationshipTypeOfCustomerToCustomer

Feature: Permissions - 195 - Customer - Change Relationship Type of Customer to Customer

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can change relationship type of customer to customer
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers
    And I select the first available Customer on Customers Page
    And I navigate to "Subject" tab on Customer Details Page
    And I navigate to "Customers" tab in Subject tab on Customer Details Page
    And I link another "Personal" Customer if there is no customer linked on Customer Details Page
    And I change first relationship type in Subject Customers tab on Customer Details Page
    Then I assert that first relationship type of customer to customer is changed on Customer Details Page

    Examples:
      | user                           |
      | admin                          |
      | aml_analyst                    |
      | aml_officer                    |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |