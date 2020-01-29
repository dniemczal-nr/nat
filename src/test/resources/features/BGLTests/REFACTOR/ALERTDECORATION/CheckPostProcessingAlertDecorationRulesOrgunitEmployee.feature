#mvn clean verify -Dtags="@CheckPostProcessingAlertDecorationRulesOrgunitEmployees" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@CheckPostProcessingAlertDecorationRulesOrgunitEmployees
@BGL
@AlertDecoration

Feature: Check post processing of system generated alerts for costumer on orgunit employees

  Background:
    Given I open NetReveal Environment

  Scenario: Check post processing of system generated alerts (FS Incident flag - Y)
    When I log into NetReveal as "demo l2 investigator employee"
    And I find in database alert:
      | If user has made any actions on alert | No        |
      | Org Unit                              | Employees |
      | Source                                | SM        |
      | Fs flag                               | No        |
    And At Home Page I switch to "New Escalated Automated Alerts L2" tab
    And I search for and select the alert on New Escalated Automated Alerts L2
    Then I assert that the alert properties are correct:
      | status        | Escalated            |
      | assigned To   | Tech L2 Investigator |
      | Type/Sub-Type | CA - Sensitive       |
      | FS flag       | No                   |
    Then I asser
    And I am on Main Menu
    And I am logging out
















