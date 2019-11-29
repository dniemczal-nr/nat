#mvn clean verify -Dtags="@testAml1" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=IEDC1NKMDEVV0599

@testAml1
Feature: NetReveal sanity tests - Aml Suspicious Activity Alert

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "admin"
    And I am on Main Menu

  Scenario Outline: <Action> changes Aml Suspicious Activity Alert status to <Status>
    When I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                     |
      | Created Between (From) | 01/01/2000                |
      | Active/Inactive        | Active                    |
      | Status                 | New                       |
      | Type/Sub-Type          | AML - Suspicious Activity |
    And I open the first not locked alert from the search results list
    When I go to EIM: screen by clicking on "Assign" button
    And I fill all mandatory fields on EIM: screen and click Save button
    And I search for "admin lastname" Name in Find User section
    And I select "admin lastname" from search results list in Matching Users section
    And I click on link with text: "Open AML Alerts"
    And I store alert identifier
    Then I see that "admin lastname" is displayed in Assigned To field
    When I go to EIM: screen by clicking on "<Action>" button
    And I fill all mandatory fields on EIM: screen and click Save button
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I search for an alert by previously stored alert identifier, "<Active/Inactive>"
    Then On All Alerts screen I see TSS alert in status "<Status>"
    When I am on Main Menu
    Then I log out

    Examples:
      | Action              | Active/Inactive | Status            |
      | Close as Suspicious | Inactive        | Closed Suspicious |
      | Reopen                  |Active| Triage                   |
      | Close as Non Suspicious |Inactive| Closed as Non Suspicious |