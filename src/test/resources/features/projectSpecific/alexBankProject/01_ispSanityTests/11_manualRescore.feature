#mvn clean verify -Dcucumber.filter.tags="@IspOb" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@AbSanity
@11manualRescoreAb

Feature: 11 Manual rescore of the customer

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Mark the customer for manual rescore and check if the rescore happens
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching for the customer with id "ODDPB_01"
    And I select the first available Customer on Customers Page
    And I navigate to "CDD Risk" tab on Customer Details Page
    And I submit customer for rescore with "<reason>" reason on Customer Details Page
    And I navigate to "Audit Log" tab on Customer Details Page
    Then I assert that remembered comment is present on Audit Log list on Customer Details Page
    And I assert that the "ODDPB_01"'s risk value is equal to the "<score>"

    Examples:
      | reason           | score |
      | Rescore required | 58000 |
