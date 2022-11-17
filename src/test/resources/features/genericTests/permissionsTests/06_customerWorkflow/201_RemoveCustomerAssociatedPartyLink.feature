#mvn clean verify -Dcucumber.filter.tags="@GEN_201_RemoveCustomerAssociatedPartyLink" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#not in the scope

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCustomer
@All
@GEN_201_RemoveCustomerAssociatedPartyLink

Feature: Permissions - 201 - Customer - Remove Customer Associated Party Link

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can remove customer associated party link
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers on Customers Page
    And I select the first available Customer on Customers Page
    And I navigate to "Subject" tab on Customer Details Page
    And I navigate to "Associated Parties" tab in Subject tab on Customer Details Page
    And I unlink all listed entities from the Associated Party on Customer Details Page
    And I link Associated Party if there is no Associated Party linked on Customer Details Page
    And I get first available Associated Party Name on Customer Details Page
    And I unlink first available record on Customer Details Page
    Then I assert that selected Associated Party is unlinked on Customer Details Page

    Examples:
      | user              |
      | opssupervisor     |
      | opsinvestigator   |
      | sanctsupervisor   |
      | sanctinvestigator |