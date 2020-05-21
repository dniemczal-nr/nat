#mvn clean verify -Dtags="@31" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@31
@NetReveal
@AML
@Screens
@Visibility

Feature: 31 Shared List Management Screen

  Background:
    Given I open NetReveal Environment

  @ignore
  @31-1
  Scenario: 31-1 Verify that logged user with Scenario Manager Lists - Denmark role can see lists in Shared Lists
    When I log into NetReveal as "admin"
#    When I log into NetReveal as "Scenario Manager Lists - Denmark"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - AML Suspicious Activity->Shared List Management"
    And I open the first configuration on Shared Lists Management screen
    Then Folder "Info Lists in AML - Suspicious Activity" is visible in Shared Lists section on Shared Lists Management screen
    Then Folder "Monitoring Lists in AML - Suspicious Activity" is visible in Shared Lists section on Shared Lists Management screen
    Then Folder "Customer Exempt Lists" is visible in Shared Lists section on Shared Lists Management screen
    Then I assert that there are "3" not empty folders in Shared Lists section on Shared Lists Management screen
    And I am on Main Menu
    And I log out
#    working on qa