#mvn clean verify -Dtags="@RemoveCustomerAssociatedPartyLink" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspPermissions
@P3
@RemoveCustomerAssociatedPartyLink

Feature: Permissions - 201 - Customer - Remove Customer Associated Party Link

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can remove customer associated party link
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers
    And I select the first available Customer on Customers Page
    And I navigate to "Subject" tab on Customer Details Page
    And I navigate to "Associated Parties" tab in Subject tab on Customer Details Page
    And I link Associated Party if there is no Associated Party linked on Customer Details Page
    And I get first available Associated Party Name on Customer Details Page
    And I unlink first available record on Customer Details Page
    Then I assert that selected Associated Party is unlinked on Customer Details Page

    Examples:
      | user                           |
      | admin                          |
      | aml_analyst                    |
      | aml_officer                    |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |