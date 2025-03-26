#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_08_other_01 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa1.ispwlm.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Workflows
@ISPT3_branch_FR_IMI_CIB_08_other
@ISPT3_branch_FR_IMI_CIB_08_other_01
  #  https://netreveal.atlassian.net/browse/ISPWLMSUP-255
Feature: 08 Other IMI CIB tests - 01 - Get next alert functionality on blocking actions

  Background:
    Given I open NetReveal Environment
    
  Scenario: 0 - Login as admin and import queue subscribers
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Queuing and Routing->Import Configuration"
    And I import "testFiles/ispt3/queueingAndRouting/config.xml" file on Queue Import Page
    And I am on Main Menu
    And I open menu item: "Administration->Queuing and Routing->Reload Configuration"
    
  Scenario: Checking as AML officer if user blocking L3 Under Investigation L3 an alert can navigate to next alert
    When I log in as "0100871_nm_l3_aml_officer_2" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                  |
      | Alert ID        | WS%                    |
      | Active/Inactive | Active                 |
      | Status          | Under Investigation L3 |
      | Type/Sub-Type   | Sanctions & PEP        |
    And I select the first not locked alert on All Alerts Page
    And I remember alert Id
    And I select key action type: "Block L3"
    And I fill the comment, reason, flag "PEP" and hit save on "Confirmed as relevant" and Comment screen, hitting get next alert
    Then I assert that Alert status is "New"
    And I assert that the alert changed

  Scenario: Checking as AML officer if user blocking L3 an Under Investigation L3 alert can stay on current alert
    When I log in as "0100871_nm_l3_aml_officer_2" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                  |
      | Alert ID        | WS%                    |
      | Active/Inactive | Active                 |
      | Status          | Under Investigation L3 |
      | Type/Sub-Type   | Sanctions & PEP        |
    And I select the first not locked alert on All Alerts Page
    And I remember alert Id
    And I select key action type: "Block L3"
    And I fill the comment, reason, flag "PEP" and hit save on "Confirmed as relevant" and Comment screen
    Then I assert that Alert status is "Blocked L3"
    And I assert that the alert did not change

  Scenario: Checking as L1 Checker if user releasing L1 a false positive alert can navigate to next alert
    When I log in as "0100871_nm_l1_analyst_checker_2" and navigate to All alerts page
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

  Scenario: Checking as L1 Checker if user releasing L1 a false positive alert can stay on current alert
    When I log in as "0100871_nm_l1_analyst_checker_2" and navigate to All alerts page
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

  Scenario: Checking as L1 Supervisor if user releasing L1 (S) an Under Investigation L1 alert can navigate to next alert
    When I log in as "0100871_nm_l1_supervisor_2" and navigate to All alerts page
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

  Scenario: Checking as L1 Supervisor if user releasing L1 (S) an Under Investigation L1 alert can stay on current alert
    When I log in as "0100871_nm_l1_supervisor_2" and navigate to All alerts page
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

  Scenario: Checking as L2 FIUAC HO if user releasing L2 an Under Investigation L2 alert can navigate to next alert
    When I log in as "0100871_nm_l2_fiuac_ho_2" and navigate to All alerts page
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

  Scenario: Checking as L2 FIUAC HO if user releasing L2 an Under Investigation L2 alert can stay on current alert
    When I log in as "0100871_nm_l2_fiuac_ho_2" and navigate to All alerts page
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

  Scenario: Checking as AML officer if user blocking L3 Block Investigation L3 an alert can navigate to next alert
    When I log in as "0100871_nm_l3_aml_officer_2" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                  |
      | Alert ID        | WS%                    |
      | Active/Inactive | Active                 |
      | Status          | Block Investigation L3 |
      | Type/Sub-Type   | Sanctions & PEP        |
    And I select the first not locked alert on All Alerts Page
    And I remember alert Id
    And I select key action type: "Block L3"
    And I fill the comment, reason, flag "PEP" and hit save on "Confirmed as relevant" and Comment screen, hitting get next alert
    Then I assert that Alert status is "New"
    And I assert that the alert changed

  Scenario: Checking as AML officer if user blocking L3 an Block Investigation L3 alert can stay on current alert
    When I log in as "0100871_nm_l3_aml_officer_2" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                  |
      | Alert ID        | WS%                    |
      | Active/Inactive | Active                 |
      | Status          | Block Investigation L3 |
      | Type/Sub-Type   | Sanctions & PEP        |
    And I select the first not locked alert on All Alerts Page
    And I remember alert Id
    And I select key action type: "Block L3"
    And I fill the comment, reason, flag "PEP" and hit save on "Confirmed as relevant" and Comment screen
    Then I assert that Alert status is "Blocked L3"
    And I assert that the alert did not change

  Scenario: Checking as L2 Aml Officer if user releasing L3 an Under Investigation L3 alert can navigate to next alert
    When I log in as "0100871_nm_l3_aml_officer_2" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                  |
      | Alert ID        | WS%                    |
      | Active/Inactive | Active                 |
      | Status          | Under Investigation L3 |
      | Type/Sub-Type   | Sanctions & PEP        |
    And I select the first not locked alert on All Alerts Page
    And I remember alert Id
    And I select key action type: "Release L3"
    And I fill the comment, reason and go to next alert from Reason and Comment screen
    Then I assert that Alert status is "New"
    And I assert that the alert changed

  Scenario: Checking as L3 Aml Officer if user releasing L3 an Under Investigation L3 alert can stay on current alert
    When I log in as "0100871_nm_l3_aml_officer_2" and navigate to All alerts page
    And I change search view to "Generic" on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field           | value                  |
      | Alert ID        | WS%                    |
      | Active/Inactive | Active                 |
      | Status          | Under Investigation L3 |
      | Type/Sub-Type   | Sanctions & PEP        |
    And I select the first not locked alert on All Alerts Page
    And I remember alert Id
    And I select key action type: "Release L3"
    And I fill the comment, reason and hit save on Reason and Comment screen not providing reason
    Then I assert that Alert status is "Released L3"
    And I assert that the alert did not change

  Scenario: Checking if analyst maker can get to next alert when performing the outcome action
    When I log in as "0100871_nm_l1_analyst_maker_2" and navigate to All alerts page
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
    When I log in as "0100871_nm_l1_analyst_maker_2" and navigate to All alerts page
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
    When I log in as "0100871_nm_l1_analyst_maker_2" and navigate to All alerts page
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
    When I log in as "0100871_nm_l1_analyst_maker_2" and navigate to All alerts page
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
