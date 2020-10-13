#mvn clean verify -Dtags="@88" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=IEDC1NKMDEVV0732 -Dheadless=true
#mvn clean verify -Dtags="@88" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.247 -Dheadless=false

@EBE000320-2589
@ignore
@NetReveal
@P2
@88
@EBE000320-2857

Feature: L3 Fraud Investigator and L3 Sanction Investigator can perform Confirm Review action on opposite type of Matches of L3 Review Requested status alert

  Background:
    Given I open NetReveal Environment

  @88-1
  @Positive
  Scenario: As a L3 Fraud Investigator I should be not able to perform Confirm Review action on Sanctions matches for L3 Review Requested alerts
    When I log into NetReveal as "qa_tasks_l3_fraud_investigator_3_no"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    # byc moze dodac step szukajacy danego alertu na bazie danych i wyciagnac z tego transaction ID
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2000             |
      | Data Source            | SWIFT_MX               |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Active/Inactive        | Active                 |
      | Status                 | L3 Review Requested    |
      | Organization Unit      | Nordea Bank Norway     |
    