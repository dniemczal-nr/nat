#mvn clean verify -Dtags="@FTS" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@FTS
@NetReveal
@NetRevealSanity
@P1
Feature: NetReveal Free Text Search Verification

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal application by login: "admin" and password: "password"
    And I am on Main Menu
    # Back Office Account and Back Office subjects customers
    And I verify that the customer: "AMERY MEDLOCK" exists
    And I verify that the account: "PEMBROKE DIEHL-6-19920522" exists
  Scenario Outline:
    When I search for "<name>" using free text search
    Then I should see "<name>" as "<type>" on search results
    And I should be able to open and close the show more section of the free text search
    Examples:
      | name                      | type     |
      | AMERY MEDLOCK             | Customer |
#      | PEMBROKE DIEHL-6-19920522 | Account  |