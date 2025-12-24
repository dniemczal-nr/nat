#mvn clean verify -Dtags="@Visa_Sanity" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@Visa_Sanity @Amit_123
Feature: Verify Alert workflow with Mass Actions

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal as "test_admin_wfa_all_01"
    When I perform the complete alert creation for "2" alerts using adhoc lookup with the following fields:
      | field             | value     |
      | delta_record_flag | Y         |
      | subject_name      | Yahya Abu |
      | organization      | B2BC      |
      | subject_type      | P         |
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Generic" on All Alerts Page
    And I am searching default alerts
    And I select multiple Alerts raised by Mass Action on All Alerts
    And I click appropriate Mass Action for "<Organization>" and "<AlertType>" on All Alerts
    And I enter Mass Action details "2nd Level Review Mass" "Additional Investigation Required" and "Test Comment" on All Alerts
    And I select multiple Alerts raised by Mass Action on All Alerts
    And I click appropriate Mass Action for "<Organization>" and "<AlertType>" on All Alerts
    And I enter Mass Action details "RFI Raised Mass" "Information Required" and "Test Comment" on All Alerts

  Scenario Outline: Verify Alert workflow mass action from "<From Status>" to "<To Status>"
    And I navigate and attach document to alerts for mass action if document attach is required "<Is Document Required>"
    And I select multiple Alerts raised by Mass Action on All Alerts
    And I click appropriate Mass Action for "<Organization>" and "<AlertType>" on All Alerts
    And I enter Mass Action details "<Action>" "<Reason>" and "<Comment>" on All Alerts
    Then I assert that Alert statuses are "<To Status>" on All Alerts Page after Mass Action

    Examples:
      | From Status             | To Status               | Organization  | AlertType         | Action                       | Reason                                 | Comment      | Is Document Required |
  #    Below flow is not working due to defect VSAML-1382
      | RFI Raised              | Enhanced Due Dilligence | B2BC          | SANCTIONS AND PEP | Enhanced Due Diligence Mass  | Match, Enhanced Due Dilligence needed  | Test Comment | true                 |
  #    Below flow is not working due to defect VSAML-1384
      | Enhanced Due Dilligence | Under Compliance Review | B2BC          | SANCTIONS AND PEP | Under Compliance Review Mass | Compliance Review needed               | Test Comment | false                |
