#mvn clean verify -Dtags="@Visa_Regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@Visa_Regression @Visa_WFA_S&P&AM @Visa_WFA_MASS @Visa_B2BC @Visa_WLM_ES_Alert_MassAction @Visa_Workflows
Feature: Verify WLM Entity Screening Alert workflow with Mass Actions

  Background:
    Given I open NetReveal Environment

  @Outline_WlmEsMass1   @122
  Scenario Outline: <Jira Id> Verify Alert workflow mass action from "<From Status>" to "<To Status>"
    Given  I create "2" alerts for entity screening using caas api
      | fieldName        | expectedValue    |
      | inputName        | JAVEDAN MEHR TOO |
      | inputCountry     | ZZ               |
      | inputNationality | ZZ               |
      | inputIdNumber    | 1000000000       |
      | inputEntityType  | UltimateDebtor   |
    And I open NetReveal Environment
    And I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I get alert id's for alerts created by caas api for WLM
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria in Generic view on All Alerts:
      | field             | value                 |
      | Type/Sub-Type     | Sanctions & PEP       |
      | Organization Unit | <Organization>        |
    And I am searching for all alerts created today
    And I clear filters from Matching Alerts table on All Alerts Page
    And I navigate and attach document to alerts for mass action on WLM Payment Screening if document attach is required "<Is Document Required>"
    And I clear filters from Matching Alerts table on All Alerts Page
    And I select multiple alerts for mass action on All Alerts Page
    And I click appropriate Mass Action for "<Organization>" and "<Alert Type>" on All Alerts
    And I enter Mass Action details "<Action>" "<Reason>" and "<Comment>" on All Alerts
    Then I assert that Alert statuses are "<To Status>" on All Alerts Page after Mass Action on CaaS alerts

    Examples:
      | Jira Id    | User            | From Status            | To Status               | Organization | Alert Type        | Action                       | Reason                                                                                                                                     | Comment      | Is Document Required |
      | VSAML-1608 | test_b2bc_sm_01 | Ready                  | 2nd Level Review        | B2BC         | SANCTIONS AND PEP | 2nd Level Review Mass        | Match on Name or alias/es and Country, Party name is a suspected potential match to a sanctions list. Escalating alert for further review. | Test Comment | false                |
      | VSAML-1611 | test_b2bc_sm_01 | 2nd Level Review       | RFI Raised              | B2BC         | SANCTIONS AND PEP | RFI Raised Mass              | Information Required                                                                                                                       | Test Comment | true                 |
      | VSAML-1609 | test_b2bc_sm_01 | RFI Raised             | 2nd Level Review        | B2BC         | SANCTIONS AND PEP | 2nd Level Review Mass        | Match on Name or alias/es and Country, Party name is a suspected potential match to a sanctions list. Escalating alert for further review. | Test Comment | true                 |
      | VSAML-1612 | test_b2bc_sm_01 | 2nd Level Review       | Enhanced Due Diligence  | B2BC         | SANCTIONS AND PEP | Enhanced Due Diligence Mass  | Match, Enhanced Due Diligence needed                                                                                                       | Test Comment | true                 |
      | VSAML-1614 | test_b2bc_sm_01 | Enhanced Due Diligence | 2nd Level Review        | B2BC         | SANCTIONS AND PEP | 2nd Level Review Mass        | Match on Name or alias/es and Country, Party name is a suspected potential match to a sanctions list. Escalating alert for further review. | Test Comment | false                |
      | VSAML-1613 | test_b2bc_sm_01 | 2nd Level Review       | Under Compliance Review | B2BC         | SANCTIONS AND PEP | Under Compliance Review Mass | Compliance Review needed                                                                                                                   | Test Comment | true                 |


  @Outline_WlmEsMass2
  Scenario Outline: <Jira Id> Verify Alert workflow mass action from "<From Status>" to "<To Status>"
    Given  I create "2" alerts for entity screening using caas api
      | fieldName        | expectedValue    |
      | inputName        | JAVEDAN MEHR TOO |
      | inputCountry     | ZZ               |
      | inputNationality | ZZ               |
      | inputIdNumber    | 1000000000       |
      | inputEntityType  | UltimateDebtor   |
    And I open NetReveal Environment
    And I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I get alert id's for alerts created by caas api for WLM
    And I change search view to "Generic" on All Alerts Page
    And I am providing and submitting a search criteria in Generic view on All Alerts:
      | field             | value                 |
      | Type/Sub-Type     | Sanctions & PEP       |
      | Organization Unit | <Organization>        |
    And I am searching for all alerts created today
    And I clear filters from Matching Alerts table on All Alerts Page
    And I navigate and attach document to alerts for mass action on WLM Payment Screening if document attach is required "<Is Document Required>"
    And I clear filters from Matching Alerts table on All Alerts Page
    And I select multiple alerts for mass action on All Alerts Page
    And I click appropriate Mass Action for "<Organization>" and "<Alert Type>" on All Alerts
    And I enter Mass Action details "<Action>" "<Reason>" and "<Comment>" on All Alerts
    Then I assert that Alert statuses are "<To Status>" on All Alerts Page after Mass Action on CaaS alerts

    Examples:
      | Jira Id    | User            | From Status            | To Status               | Organization | Alert Type        | Action                       | Reason                               | Comment      | Is Document Required |
      | VSAML-1606 | test_b2bc_sm_01 | Ready                  | RFI Raised              | B2BC         | SANCTIONS AND PEP | RFI Raised Mass              | Information Required                 | Test Comment | false                |
      | VSAML-1610 | test_b2bc_sm_01 | RFI Raised             | Enhanced Due Diligence  | B2BC         | SANCTIONS AND PEP | Enhanced Due Diligence Mass  | Match, Enhanced Due Diligence needed | Test Comment | true                 |
      | VSAML-1615 | test_b2bc_sm_01 | Enhanced Due Diligence | Under Compliance Review | B2BC         | SANCTIONS AND PEP | Under Compliance Review Mass | Compliance Review needed             | Test Comment | false                |
