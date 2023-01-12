#mvn clean verify -Dcucumber.filter.tags="@GEN_200_UnlinkAssociatedCustomer" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCustomer
@All
@GEN_200_UnlinkAssociatedCustomer

Feature: Permissions - 200 - Customer - Unlink Associated Customer

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can unlink associated customer
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers on Customers Page
    And I select the first available Customer on Customers Page
    And I navigate to "Subject" tab on Customer Details Page
    And I navigate to "Customers" tab in Subject tab on Customer Details Page
    And I link another "Personal" Customer if there is no customer linked on Customer Details Page
    And I get first available Customer ID on Customer Details Page
    And I change first relationship Status in Subject Customers tab on Customer Details Page
    And I unlink all listed entities from Customers Tab on Customer Details Page
    Then I assert that selected Customer is unlinked on Customer Details Page

    Examples:
      | user              |
      | opssupervisor     |
      | opsinvestigator   |
      | sanctsupervisor   |
      | sanctinvestigator |