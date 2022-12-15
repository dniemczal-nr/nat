#mvn clean verify -Dcucumber.filter.tags="@GEN_199_CreateCustomerAssociatedPartyLink" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCustomer
@All
@GEN_199_CreateCustomerAssociatedPartyLink

Feature: Permissions - 199 - Customer - Create Customer Associated Party Link

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can create customer associated party link
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers on Customers Page
    And I select the first available Customer on Customers Page
    And I navigate to "Subject" tab on Customer Details Page
    And I navigate to "Associated Parties" tab in Subject tab on Customer Details Page
    And I unlink all listed entities from the Associated Party on Customer Details Page
    And I link Associated Party to Customer on Customer Details Page
    Then I assert that selected Associated Party is linked to Customer on Customer Details Page

    Examples:
      | user              |
      | opssupervisor     |
      | opsinvestigator   |
      | sanctsupervisor   |
      | sanctinvestigator |