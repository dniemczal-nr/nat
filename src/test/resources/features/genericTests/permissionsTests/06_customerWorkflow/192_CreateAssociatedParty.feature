#mvn clean verify -Dcucumber.filter.tags="@GEN_192_CreateAssociatedInformation" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCustomer
@GEN_192_CreateAssociatedInformation

Feature: Permissions - 192 - Customer - Create Associated Party

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can copy Associated Information
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers
    And I select the first available Customer on Customers Page
    And I navigate to "Subject" tab on Customer Details Page
    And I navigate to "Associated Parties" tab in Subject tab on Customer Details Page
    And I create new Personal Associated Party in Subject tab on Customer Details Page
    And I fill required fields and save to create a new Personal Associated Party on Customer Details Page
    Then I assert that Associated Party is created and contains data entered during creation on Customer Details Page

    Examples:
      | user                       |
      | admin                      |
      | test_analyste_lab          |
      | test_auditeur              |
      | test_administrateur_metier |
      | test_administrateur_it     |