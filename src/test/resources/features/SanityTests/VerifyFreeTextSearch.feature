#mvn clean verify -Dtags="@SanityFTS" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@SanityFTS
#@Sanity

# CFG-10011 - The requested screen does not exist. Screen name = fts_search_results, screenId = -1.
# No FTS in BGL

Feature: NetReveal Free Text Search Verification

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
#    And I am on Main Menu
#    And I open menu item: "Back Office->Subjects->Counterparts / FSGs"
#    Then I verify that the customer: "Customer MTE 4 CAI001" exists
#    When I am on Main Menu
#    And I open menu item: "Back Office->Accounts"
#    And I verify that the account: "PEMBROKE DIEHL-6-19920522" exists

  Scenario Outline: Testing Free Text Search for <name>
    When I search for "<name>" using free text search
    Then I should see "<name>" as "<type>" on search results
    And I should be able to open and close the show more section of the free text search
    And I am on Main Menu
    And I am logging out
    Examples:
      | name                        | type     |
      | Customer CIB MTE 4 CAI001 1 | Customer |
      | Account CIB MTE 4 CAI001 1  | Account  |