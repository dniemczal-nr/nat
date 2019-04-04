#mvn clean verify -Dtags="@FilteringTransactions" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@FilteringTransactions
@NetReveal
@NetRevealSanity
@NoWLM
@P1

Feature: NetReveal sanity tests - Filtering Transactions Case

  Background:
    Given There is a Case
    And I open NetReveal Environment
    And I log into NetReveal application by login: "admin" and password: "password"
    And I am on Main Menu

  Scenario:
    When I open menu item: "Group Work->All Cases"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value                  |
      | Type/Sub-Type | Filtering Transactions |
    And In Matching Cases Section in Status field type "New" and submit
    And In "Key Actions" section click on a "Assign button"
    And I type "admin lastname" in Name section and press Search button
    And I click element by id: "admin lastname hyperlink ID"
    Then I assert that  Case is assigned to "admin lastname"
    When I click element by id: "Request Info button ID"
    And I click element by id: "Received button ID"
    And I click element by id: "Save button ID"
    And I click element by id: "Create FinCEN Disclosure"
    Then I Validate all steps and Submit
    And EIM: Disclousers Home screen appears
