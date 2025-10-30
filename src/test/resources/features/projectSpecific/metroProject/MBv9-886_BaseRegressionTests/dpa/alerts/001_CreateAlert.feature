#mvn clean verify -Dcucumber.filter.tags="@01_CreateAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AmlSa
@OOTB_AML
@AmlSaAlerts
#@Dpa_alerts
@01_CreateAlertDpa

Feature: AML - 001 - Alert - Create an Alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can create an Alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->Create Alert"
    And I am providing and submitting a search criteria on Create Alert:
      | field             | value   |
      | Assignment        | <user>  |
      | Type/Sub-Type     | <type>  |
      | Description       | BEAST   |
      | Organization Unit | METRO   |
      | Score             | 55      |
      | Due Date          | default |
    Then I assert that Alert is created on Alert Details Page
    And I assert that Alert status is "<status>" on Alert Details Page

    Examples:
      | user  | type                      | status              |
      # Linked to customer
      | admin | AML - Suspicious Activity | Triage              |
      # Closed as suspicious
      | admin | AML - Suspicious Activity | Triage              |
      # Closed as non suspicious
      | admin | AML - Suspicious Activity | Triage              |
      | admin | AML - Suspicious Activity | Triage              |
      # Linked to customer
      | admin | CDD - ODD                 | Under Investigation |
      # Close Accept
      | admin | CDD - ODD                 | Under Investigation |
      # Close Reject
      | admin | CDD - ODD                 | Under Investigation |