#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_HO_08_other_01 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_HO_08_other
@ISPT3_branch_HO_08_other_01
  #  https://netreveal.atlassian.net/browse/ISPWLMSUP-255
Feature: 08 Other Head Office tests - 01 - Get next alert functionality on blocking actions

  Background:
    Given I open NetReveal Environment
    
    Scenario: 0 - Login as admin and import queue subscribers
      When I log into NetReveal as "admin"
      And I am on Main Menu
      And I open menu item: "Administration->Queuing and Routing->Import Configuration"
      And I import "testFiles/ispt3/queueingAndRouting/config.xml" file on Queue Import Page
      And I am on Main Menu
      And I open menu item: "Administration->Queuing and Routing->Reload Configuration"
      
  # Scenario 2.5.3.8 Outcome evaluation
  Scenario: Checking if analyst maker can get to next alert when performing the outcome action
    When I log in as "0101800_nm_l1_analyst_maker_2" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WS%             |
      | Active/Inactive | Active          |
      | Status          | Assigned        |
      | Type/Sub-Type   | Sanctions & PEP |
    And I select the first not locked alert on All Alerts Page
    And I remember alert Id
    And I select all checkboxes in All Matches tab on Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    When I select "(01)" as Outcome in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page and get next alert
    And I click save in Outcome Window on Alert Details Page
    Then I assert that Alert status is "New"
    And I assert that the alert changed

  Scenario: Checking if analyst maker can stay on current alert when performing the outcome action
    When I log in as "0101800_nm_l1_analyst_maker_2" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WS%             |
      | Active/Inactive | Active          |
      | Status          | Assigned        |
      | Type/Sub-Type   | Sanctions & PEP |
    And I select the first not locked alert on All Alerts Page
    And I remember alert Id
    And I select all checkboxes in All Matches tab on Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    When I select "(01)" as Outcome in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page
    And I click save in Outcome Window on Alert Details Page
    Then I assert that Alert status is "Assigned"
    And I assert that the alert did not change

  Scenario: Checking if analyst maker can stay on current alert when performing outcome action through Individual Score Details Section on Alert Details Page
    When I log in as "0101800_nm_l1_analyst_maker_2" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WS%             |
      | Active/Inactive | Active          |
      | Status          | Assigned        |
      | Type/Sub-Type   | Sanctions & PEP |
    And I select the first not locked alert on All Alerts Page
    And I remember alert Id
    When I select all checkboxes in Individual Score Details Section on Alert Details Page
    And I perform an Outcome action in Individual Score Details Section and choose "stay on this alert" in Outcome window on Alert Details Page
    Then I assert that Alert status is "Assigned"
    And I assert that the alert did not change

  Scenario: Checking if analyst maker can get next alert when performing outcome action through Individual Score Details Section on Alert Details Page
    When I log in as "0101800_nm_l1_analyst_maker_2" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WS%             |
      | Active/Inactive | Active          |
      | Status          | Assigned        |
      | Type/Sub-Type   | Sanctions & PEP |
    And I select the first not locked alert on All Alerts Page
    And I remember alert Id
    When I select all checkboxes in Individual Score Details Section on Alert Details Page
    And I perform an Outcome action in Individual Score Details Section and choose "get next alert" in Outcome window on Alert Details Page
    Then I assert that Alert status is "New"
    And I assert that the alert changed
    
  # Scenario 2.5.3.9 Release L1 From False Positive
  Scenario: Checking as Analyst checker if it's possible to navigate to next alert after releasing L1 from false positive
    When I log in as "0101800_nm_l1_analyst_checker_2" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WS%             |
      | Active/Inactive | Active          |
      | Status          | False Positive  |
      | Type/Sub-Type   | Sanctions & PEP |
    And I select the first not locked alert on All Alerts Page
    And I remember alert Id
    And I select key action type: "Release L1"
    And I fill the comment, reason and go to next alert from Reason and Comment screen
    Then I assert that Alert status is "New"
    And I assert that the alert changed

  Scenario: Checking as Analyst checker if it's possible to stay on current alert after releasing L1 from false positive
    When I log in as "0101800_nm_l1_analyst_checker_2" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WS%             |
      | Active/Inactive | Active          |
      | Status          | False Positive  |
      | Type/Sub-Type   | Sanctions & PEP |
    And I select the first not locked alert on All Alerts Page
    And I remember alert Id
    And I select key action type: "Release L1"
    And I fill the comment, reason and hit save on Reason and Comment screen not providing reason
    Then I assert that Alert status is "Released L1"
    And I assert that the alert did not change
    
  # Scenario 2.5.3.18 Release L1 (S) From Under Investigation L1
  Scenario: Checking as Analyst checker if it's possible to navigate to next alert after releasing L1 (S) from Under Investigation L1
    When I log in as "0101800_nm_l1_supervisor_2" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                  |
      | Alert ID        | WS%                    |
      | Active/Inactive | Active                 |
      | Status          | Under Investigation L1 |
      | Type/Sub-Type   | Sanctions & PEP        |
    And I select the first not locked alert on All Alerts Page
    And I remember alert Id
    And I select key action type: "Release L1 (S)"
    And I fill the comment, reason and go to next alert from Reason and Comment screen
    Then I assert that Alert status is "New"
    And I assert that the alert changed

  Scenario: Checking as Analyst checker if it's possible to stay on current alert after releasing L1 (S) from Under Investigation L1
    When I log in as "0101800_nm_l1_supervisor_2" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                  |
      | Alert ID        | WS%                    |
      | Active/Inactive | Active                 |
      | Status          | Under Investigation L1 |
      | Type/Sub-Type   | Sanctions & PEP        |
    And I select the first not locked alert on All Alerts Page
    And I remember alert Id
    And I select key action type: "Release L1 (S)"
    And I fill the comment, reason and hit save on Reason and Comment screen not providing reason
    Then I assert that Alert status is "Released L1 (S)"
    And I assert that the alert did not change
    
  # Scenario 2.5.3.30 Release L2 From Under Investigation L2
  Scenario: Checking as Analyst checker if it's possible to navigate to next alert after releasing L2 from Under Investigation L2
    When I log in as "0101800_nm_l2_fiuac_ho_2" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                  |
      | Alert ID        | WS%                    |
      | Active/Inactive | Active                 |
      | Status          | Under Investigation L2 |
      | Type/Sub-Type   | Sanctions & PEP        |
    And I select the first not locked alert on All Alerts Page
    And I remember alert Id
    And I hove over Key Actions button
    And I select key action type: "Release L2"
    And I fill the comment, reason and go to next alert from Reason and Comment screen
    Then I assert that Alert status is "New"
    And I assert that the alert changed

  Scenario: Checking as Analyst checker if it's possible to stay on current alert after releasing L2 from Under Investigation L2
    When I log in as "0101800_nm_l2_fiuac_ho_2" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                  |
      | Alert ID        | WS%                    |
      | Active/Inactive | Active                 |
      | Status          | Under Investigation L2 |
      | Type/Sub-Type   | Sanctions & PEP        |
    And I select the first not locked alert on All Alerts Page
    And I remember alert Id
    And I hove over Key Actions button
    And I select key action type: "Release L2"
    And I fill the comment, reason and hit save on Reason and Comment screen not providing reason
    Then I assert that Alert status is "Released L2"
    And I assert that the alert did not change
    
  # Scenario 2.5.3.31 Block L2 From Under Investigation L2
  Scenario: Checking as FIUAC HO if it's possible to navigate to next alert after Blocking L2 from Under Investigation L2
    When I log in as "0101800_nm_l2_fiuac_ho_2" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                  |
      | Alert ID        | WS%                    |
      | Active/Inactive | Active                 |
      | Status          | Under Investigation L2 |
      | Type/Sub-Type   | Sanctions & PEP        |
    And I select the first not locked alert on All Alerts Page
    And I remember alert Id
    And I hove over Key Actions button
    And I select key action type: "Block L2"
    And I fill the comment, reason, flag "RCA" and hit save on "Confirmed as relevant" and Comment screen, hitting get next alert
    Then I assert that Alert status is "New"
    And I assert that the alert changed

  Scenario: Checking as FIUAC HO if it's possible to stay on current alert after Blocking L2 from Under Investigation L2
    When I log in as "0101800_nm_l2_fiuac_ho_2" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                  |
      | Alert ID        | WS%                    |
      | Active/Inactive | Active                 |
      | Status          | Under Investigation L2 |
      | Type/Sub-Type   | Sanctions & PEP        |
    And I select the first not locked alert on All Alerts Page
    And I remember alert Id
    And I hove over Key Actions button
    And I select key action type: "Block L2"
    And I fill the comment, reason, flag "RCA" and hit save on "Confirmed as relevant" and Comment screen
    Then I assert that Alert status is "Blocked L2"
    And I assert that the alert did not change
    
  # Scenario 2.5.3.33 Release L1 From Assigned
  Scenario: Checking as Analyst maker if it's possible to navigate to next alert after releasing L1 from Assigned
    When I log in as "0101800_nm_l1_analyst_maker_2" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WS%             |
      | Active/Inactive | Active          |
      | Status          | Assigned        |
      | Type/Sub-Type   | Sanctions & PEP |
    And I select the first not locked alert on All Alerts Page
    And I remember alert Id
    And I hove over Key Actions button
    And I select key action type: "Release L1"
    And I fill the comment, reason and go to next alert from Reason and Comment screen
    Then I assert that Alert status is "New"
    And I assert that the alert changed

  Scenario: Checking as Analyst maker if it's possible to stay on current alert after releasing L1 from Assigned
    When I log in as "0101800_nm_l1_analyst_maker_2" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value           |
      | Alert ID        | WS%             |
      | Active/Inactive | Active          |
      | Status          | Assigned        |
      | Type/Sub-Type   | Sanctions & PEP |
    And I select the first not locked alert on All Alerts Page
    And I remember alert Id
    And I hove over Key Actions button
    And I select key action type: "Release L1"
    And I fill the comment, reason and hit save on Reason and Comment screen not providing reason
    Then I assert that Alert status is "Released L1 (M)"
    And I assert that the alert did not change
    
  # Scenario 2.5.3.34 Block L1 From Assigned
  Scenario: Checking as analyst maker if it's possible to navigate to next alert after Blocking L1 from Assigned
    When I log in as "0101800_nm_l1_analyst_maker_2" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                  |
      | Alert ID        | WS%                    |
      | Active/Inactive | Active                 |
      | Status          | Assigned        |
      | Type/Sub-Type   | Sanctions & PEP        |
    And I select the first not locked alert on All Alerts Page
    And I remember alert Id
    And I select key action type: "Block L1"
    And I fill the comment, reason, flag "RCA" and hit save on "Confirmed as relevant" and Comment screen, hitting get next alert
    Then I assert that Alert status is "New"
    And I assert that the alert changed

  Scenario: Checking as Analyst Maker if it's possible to stay on current alert after Blocking L1 from Assigned
    When I log in as "0101800_nm_l1_analyst_maker_2" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                  |
      | Alert ID        | WS%                    |
      | Active/Inactive | Active                 |
      | Status          | Assigned        |
      | Type/Sub-Type   | Sanctions & PEP        |
    And I select the first not locked alert on All Alerts Page
    And I remember alert Id
    And I select key action type: "Block L1"
    And I fill the comment, reason, flag "RCA" and hit save on "Confirmed as relevant" and Comment screen
    Then I assert that Alert status is "Blocked L1 (M)"
    And I assert that the alert did not change
