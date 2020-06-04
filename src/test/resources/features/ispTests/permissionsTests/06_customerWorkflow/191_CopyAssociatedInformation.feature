#mvn clean verify -Dtags="@CopyAssociatedInformation" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealNonSanity
@NetRevealIsp
@NetRevealIspPermissions
@P3
@CopyAssociatedInformation

Feature: Permissions - 191 - Customer - Copy Associated Information

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Checking if user with permissions can copy Associated Information
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for all customers
    And I select the first available Customer on Customers Page
    And I access Associated Information tab on Customer Details Page
    And I add Associated Information about Arrest Details if there is no added on Customer Details Page
    And I count number of Arrest Details Associated Information on Customer Details Page
    And I navigate to "1" Arrest Details editing section on Customer Details Page
    And I get data from Charged Offence Field on Customer Details Page
    And I copy Arrest Details Associated Information on Customer Details Page
    Then I assert that there is one more Arrest Details Associated Information after copy on Customer Details Page

    Examples:
      | user                           |
      | admin                          |
      | aml_analyst                    |
      | aml_officer                    |
      | relationship_manager           |
      | assistant_relationship_manager |
      | general_manager                |