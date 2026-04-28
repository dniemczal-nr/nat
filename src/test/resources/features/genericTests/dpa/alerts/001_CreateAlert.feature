#mvn clean verify -Dcucumber.filter.tags="@01_CreateAlertDpa" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Dpa_alerts
@Dpa_creation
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
      # Positive - Linked to customer - date > 10 years
      | admin | AML - Suspicious Activity | Triage              |
      # Negative - Linked to customer - date < 10 years
      | admin | AML - Suspicious Activity | Triage              |
      # Positive - Closed as suspicious
      | admin | AML - Suspicious Activity | Triage              |
      # Positive - Closed as non suspicious
      | admin | AML - Suspicious Activity | Triage              |
      # Negative - Closed as suspicious with date < 10 years
      | admin | AML - Suspicious Activity | Triage              |
      # Positive - Linked to customer - date > 10 years
      | admin | CDD - ODD                 | Under Investigation |
      # Negative - Linked to customer - date < 10 years
      | admin | CDD - ODD                 | Under Investigation |
      # Positive - Close Accept
      | admin | CDD - ODD                 | Under Investigation |
      # Positive - Close Reject
      | admin | CDD - ODD                 | Under Investigation |