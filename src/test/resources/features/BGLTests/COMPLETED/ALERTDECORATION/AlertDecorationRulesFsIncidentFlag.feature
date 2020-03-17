#mvn clean verify -Dtags="@CheckPostProcessingAlertDecorationRulesFsIncidentFlag" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@CheckPostProcessingAlertDecorationRulesFsIncidentFlag
@BGL
@AlertDecoration

Feature: Alert decoration rules - fs incident flag
  Description: Test post processing of system generated alerts for customer that has FS Incident flag set to Y

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check post processing of system generated alerts (FS Incident flag - Y)
    When I find in database alert:
      | If user has made any actions on alert | No         |
      | Org Unit                              | <org unit> |
      | Source                                | SM         |
      | Fs flag                               | Yes        |
      | Branch is not null                    | Yes        |
    Then I assert on database that alert category equals "Norkom"
    And I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for an alert with ID on all alerts page
    And I am on All Alerts Page and I select the first non locked alert from the list
    Then I assert that the alert properties are correct:
      | status        | Escalated            |
      | assigned To   | Tech L2 Investigator |
      | Type/Sub-Type | CA - Sensitive       |
      | FS flag       | Yes                  |
    And I assert that "Branch" of the alert equals to property of the alerted customer
    And I assert that "Business Line" of the alert equals to property of the alerted customer
    And I assert that "Market" of the alert equals to property of the alerted customer
    And I am on Main Menu
    And I am logging out

    Examples:
      | user                                 | org unit        |
      | demo l2 investigator commercial      | Commercial      |
      | demo l2 investigator merchant        | Merchant        |
      | demo l2 investigator retail banking  | Retail Banking  |
      | demo l2 investigator private banking | Private Banking |















