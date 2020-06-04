#mvn clean verify -Dtags="@UnlinkAssociatedCustomer" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspPermissions
@P3
@UnlinkAssociatedCustomer

Feature: Permissions - 200 - Customer - Unlink Associated Customer

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can unlink associated customer
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers
    And I select the first available Customer on Customers Page
    And I navigate to "Subject" tab on Customer Details Page
    And I navigate to "Customers" tab in Subject tab on Customer Details Page
    And I link another "Personal" Customer if there is no customer linked on Customer Details Page
    And I get first available Customer ID on Customer Details Page
    And I unlink first available record on Customer Details Page
    Then I assert that selected Customer is unlinked on Customer Details Page

    Examples:
      | user                           |
      | admin                          |
      | aml_analyst                    |
      | aml_officer                    |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |