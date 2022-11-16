#mvn clean verify -Dcucumber.filter.tags="@GEN_190_DeleteAssociatedInformation" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@NetRevealGenericPermissionsCustomer
@All
@GEN_190_DeleteAssociatedInformation

Feature: Permissions - 190 - Customer - Delete Associated Information

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can delete Associated Information
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers on Customers Page
    And I select the first available Customer on Customers Page
    And I access Associated Information tab on Customer Details Page
    And I add Associated Information about Arrest Details if there is no added on Customer Details Page
    And I navigate to Arrest Details editing section on Customer Details Page
    And I update Associated Information about Arrest Details on Customer Details Page
    Then I assert that correct Associated Information about Arrest Details is present on Customer Details Page
    When I navigate to Arrest Details editing section on Customer Details Page
    And I get data from Charged Offence Field on Customer Details Page
    And I delete Associated Information about Arrest Details on Customer Details Page
    Then I assert that Associated Information about Arrest Details is deleted on Customer Details Page

    Examples:
      | user              |
      | opssupervisor     |
      | opsinvestigator   |
      | sanctsupervisor   |
      | sanctinvestigator |