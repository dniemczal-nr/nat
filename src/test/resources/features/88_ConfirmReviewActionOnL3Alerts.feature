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

  @88-1-NO
  @Negative
  Scenario: As a L3 Fraud Investigator I should be not able to perform Confirm Review action on Sanctions matches for L3 Review Requested alerts
    When I log into NetReveal as "qa_l3_fraud_investigator_no"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2000             |
      | Data Source            | SWIFT_MX               |
      | Message ID             | %1Sanction1Fraud%      |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Active/Inactive        | Active                 |
      | Status                 | L3 Review Requested    |
      | Organization Unit      | Nordea Bank Norway     |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I maximize All Matches section on WLM SEPA Alert Details screen
    And I click on Confirm Review for sanction match on WLM SEPA Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM021 - You cannot operate on outcome for an alert on different level of investigation. |
    And I am on Main Menu
    And I log out

  @88-1-FI
  @Negative
  Scenario: As a L3 Fraud Investigator I should be not able to perform Confirm Review action on Sanctions matches for L3 Review Requested alerts
    When I log into NetReveal as "qa_l3_fraud_investigator_fi"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2000             |
      | Data Source            | SWIFT_MX               |
      | Message ID             | %1Sanction1Fraud%      |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Active/Inactive        | Active                 |
      | Status                 | L3 Review Requested    |
      | Organization Unit      | Nordea Bank Finland    |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I maximize All Matches section on WLM SEPA Alert Details screen
    And I click on Confirm Review for sanction match on WLM SEPA Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM021 - You cannot operate on outcome for an alert on different level of investigation. |
    And I am on Main Menu
    And I log out

  @88-1-DK
  @Negative
  Scenario: As a L3 Fraud Investigator I should be not able to perform Confirm Review action on Sanctions matches for L3 Review Requested alerts
    When I log into NetReveal as "qa_l3_fraud_investigator_dk"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2000             |
      | Data Source            | SWIFT_MX               |
      | Message ID             | %1Sanction1Fraud%      |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Active/Inactive        | Active                 |
      | Status                 | L3 Review Requested    |
      | Organization Unit      | Nordea Bank Denmark    |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I maximize All Matches section on WLM SEPA Alert Details screen
    And I click on Confirm Review for sanction match on WLM SEPA Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM021 - You cannot operate on outcome for an alert on different level of investigation. |
    And I am on Main Menu
    And I log out

  @88-1-SE
  @Negative
  Scenario: As a L3 Fraud Investigator I should be not able to perform Confirm Review action on Sanctions matches for L3 Review Requested alerts
    When I log into NetReveal as "qa_l3_fraud_investigator_se"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2000             |
      | Data Source            | SWIFT_MX               |
      | Message ID             | %1Sanction1Fraud%      |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Active/Inactive        | Active                 |
      | Status                 | L3 Review Requested    |
      | Organization Unit      | Nordea Bank Sweden     |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I maximize All Matches section on WLM SEPA Alert Details screen
    And I click on Confirm Review for sanction match on WLM SEPA Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM021 - You cannot operate on outcome for an alert on different level of investigation. |
    And I am on Main Menu
    And I log out

  @88-2-NO
  @Negative
  Scenario: As a L3 Sanction Investigator I should be not able to perform Confirm Review action on Sanctions matches for L3 Review Requested alerts
    When I log into NetReveal as "qa_l3_sanction_investigator_no"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2000             |
      | Data Source            | SWIFT_MX               |
      | Message ID             | %1Sanction1Fraud%      |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Active/Inactive        | Active                 |
      | Status                 | L3 Review Requested    |
      | Organization Unit      | Nordea Bank Norway     |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I maximize All Matches section on WLM SEPA Alert Details screen
    And I click on Confirm Review for fraud match on WLM SEPA Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM021 - You cannot operate on outcome for an alert on different level of investigation. |
    And I am on Main Menu
    And I log out

  @88-2-FI
  @Negative
  Scenario: As a L3 Sanction Investigator I should be not able to perform Confirm Review action on Sanctions matches for L3 Review Requested alerts
    When I log into NetReveal as "qa_l3_sanction_investigator_fi"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2000             |
      | Data Source            | SWIFT_MX               |
      | Message ID             | %1Sanction1Fraud%      |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Active/Inactive        | Active                 |
      | Status                 | L3 Review Requested    |
      | Organization Unit      | Nordea Bank Finland    |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I maximize All Matches section on WLM SEPA Alert Details screen
    And I click on Confirm Review for fraud match on WLM SEPA Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM021 - You cannot operate on outcome for an alert on different level of investigation. |
    And I am on Main Menu
    And I log out

  @88-2-DK
  @Negative
  Scenario: As a L3 Sanction Investigator I should be not able to perform Confirm Review action on Sanctions matches for L3 Review Requested alerts
    When I log into NetReveal as "qa_l3_sanction_investigator_dk"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2000             |
      | Data Source            | SWIFT_MX               |
      | Message ID             | %1Sanction1Fraud%      |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Active/Inactive        | Active                 |
      | Status                 | L3 Review Requested    |
      | Organization Unit      | Nordea Bank Denmark    |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I maximize All Matches section on WLM SEPA Alert Details screen
    And I click on Confirm Review for fraud match on WLM SEPA Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM021 - You cannot operate on outcome for an alert on different level of investigation. |
    And I am on Main Menu
    And I log out

  @88-2-SE
  @Negative
  Scenario: As a L3 Sanction Investigator I should be not able to perform Confirm Review action on Sanctions matches for L3 Review Requested alerts
    When I log into NetReveal as "qa_l3_sanction_investigator_se"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                  |
      | Created Between (From) | 01/01/2000             |
      | Data Source            | SWIFT_MX               |
      | Message ID             | %1Sanction1Fraud%      |
      | Alert Source           | Real Time              |
      | Type/Sub-Type          | Filtering Transactions |
      | Active/Inactive        | Active                 |
      | Status                 | L3 Review Requested    |
      | Organization Unit      | Nordea Bank Sweden     |
    And I open the first not locked alert from the search results list on All Alerts screen
    And I maximize All Matches section on WLM SEPA Alert Details screen
    And I click on Confirm Review for fraud match on WLM SEPA Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM021 - You cannot operate on outcome for an alert on different level of investigation. |
    And I am on Main Menu
    And I log out