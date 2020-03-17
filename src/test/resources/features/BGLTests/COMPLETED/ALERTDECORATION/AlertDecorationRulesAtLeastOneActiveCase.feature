#mvn clean verify -Dtags="@CheckPostProcessingAlertDecorationRulesOneActiveCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@CheckPostProcessingAlertDecorationRulesOneActiveCase
@BGL
@AlertDecoration

Feature: Alert decoration rules - at least one active case
  Description: Test post processing of system generated alerts for customer that has  at least one active case

  Background:
    Given I open NetReveal Environment

  Scenario: Check post processing of system generated alerts
    When I find in database alert:
      | If user has made any actions on alert | No             |
      | Org Unit                              | Retail Banking |
      | Source                                | SM             |
      | Fs flag                               | No             |
      | Customer has any ongoing case         | Yes            |
      | Branch is not null                    | Yes            |
    Then I assert on database that alert category equals "Norkom"
    And I log into NetReveal as "demo.l2investigatorretailbanking"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for an alert with ID on all alerts page
    And I am on All Alerts Page and I select the first non locked alert from the list
    Then I assert that the alert properties are correct:
      | status        | Escalated            |
      | assigned To   | Tech L2 Investigator |
      | Type/Sub-Type | CA - Non Sensitive   |
      | FS flag       | No                   |
    And I assert that "Branch" of the alert equals to property of the alerted customer
    And I assert that "Business Line" of the alert equals to property of the alerted customer
    And I assert that "Market" of the alert equals to property of the alerted customer
    And I am on Main Menu
    And I am logging out
















