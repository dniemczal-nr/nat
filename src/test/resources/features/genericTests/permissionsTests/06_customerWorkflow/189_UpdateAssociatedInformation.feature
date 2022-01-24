#mvn clean verify -Dcucumber.filter.tags="@GEN_198_UpdateAssociatedInformation" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCustomer
@GEN_198_UpdateAssociatedInformation

Feature: Permissions - 189 - Customer - Update Associated Information

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can update Associated Information to Customer
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers
    And I select the first available Customer on Customers Page
    And I access Associated Information tab on Customer Details Page
    And I navigate to Arrest Details editing section on Customer Details Page
    And I update Associated Information about Arrest Details on Customer Details Page
    Then I assert that correct Associated Information about Arrest Details is present on Customer Details Page

    Examples:
      | user                       |
      | admin                      |
      | test_analyste_lab          |
      | test_auditeur              |
      | test_administrateur_metier |
      | test_administrateur_it     |