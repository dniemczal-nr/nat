#mvn clean verify -Dtags="@84" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=IEDC1NKMDEVV0732 -Dheadless=true
#mvn clean verify -Dtags="@84" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.247 -Dheadless=false

@EBE000320-2496
@ignore
@NetReveal
@P2
@84
@EBE000320-2832

Feature: Verify that Set Outcome column is not present under All Matches section on Alert Details screen

  Background:
    Given I open NetReveal Environment

  @84-1
  @Positive
  Scenario: Verify that Set Outcome column is not present under All Matches section on Alert Details screen
    When I log into NetReveal as "qa_queue_size_l1_supervisor_1_all"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2000             |
      | Data Source            | SWIFT_MX               |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Active/Inactive        | Active                 |
      | Status                 | L1 New                 |
      | Organization Unit      | Nordea Bank Norway     |
    And I save first alert ID on All Alerts screen
    And I open first alert from search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "RTAlertDetails"
    When I maximize All Matches section on WLM SEPA Alert Details screen
    Then I assert that "Set Outcome" column is not visible in All Matches sections on WLM SEPA Alert Details screen
    And I am on Main Menu
    And I log out