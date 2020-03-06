#mvn clean verify -Dtags="@CheckPostProcessingAlertDecorationRulesOrgunitEmployees" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@CheckPostProcessingAlertDecorationRulesOrgunitEmployees
@BGL
@AlertDecoration
@EBE000407-214

Feature: Alert decoration rules - employees orgunit
  Description: Test post processing of system generated alerts for costumer that has org unit 'employees'

  Background:
    Given I open NetReveal Environment

  Scenario: Check post processing of system generated alerts (org unit - 'Employees')
    When I find in database alert:
      | If user has made any actions on alert | No        |
      | Org Unit                              | Employees |
      | Source                                | SM        |
      | Fs flag                               | No        |
    Then I assert on database that alert category equals "Norkom"
    When I log into NetReveal as "demo l2 investigator employee"
    And At Home Page I switch to "New Escalated Automated Alerts L2" tab
    And I search for and select the alert on New Escalated Automated Alerts L2
    Then I assert that the alert properties are correct:
      | status        | Escalated            |
      | assigned To   | Tech L2 Investigator |
      | Type/Sub-Type | CA - Sensitive       |
      | FS flag       | No                   |
    And I assert that "Branch" of the alert equals to property of the alerted customer
    And I assert that "Business Line" of the alert equals to property of the alerted customer
    And I assert that "Market" of the alert equals to property of the alerted customer
    And I am on Main Menu
    And I am logging out
















