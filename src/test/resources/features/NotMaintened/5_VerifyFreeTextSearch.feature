#mvn clean verify -Dtags="@5" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@5
@BasePlat
@Search

Feature: 5 Verify free text search

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    Then I assert that the customer: "AMERY MEDLOCK" exists
    And I am on Main Menu
    And I open menu item: "Back Office->Accounts"
    And I assert that the account: "PEMBROKE DIEHL-6-19920522" exists

  @5-1
  @ignore
  @NetReveal
  @P1
  Scenario Outline: 5-1 Verify searching for <name> via free text search
    When I search for "<name>" using free text search
    Then I assert that "<name>" as "<type>" is present on Free Text Search screen
    And I assert that I am able to open and close the show more section of the free text search
    And I am on Main Menu
    And I log out

    Examples:
      | name                      | type     |
      | AMERY MEDLOCK             | Customer |
      | PEMBROKE DIEHL-6-19920522 | Account  |
