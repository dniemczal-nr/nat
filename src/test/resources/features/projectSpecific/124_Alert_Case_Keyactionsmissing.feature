#mvn clean verify -Dcucumber.filter.tags="@PRO_124_Alert_Case_Keyactionsmissing" rowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetRevealGenericPermissions
@All
@NetRevealGenericPermissionsCdd
@PRO_124_Alert_Case_Keyactionsmissing
@BHFSGEP-3929
@screenshot

Feature: Project Specific - 124 - Alert/Case Key actions missing

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Alert/Case Key actions missing
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I make sure that select view is set to "Generic" on All Alerts Page
    And I enter value: "<id>" to text field with ValueName: "ALERT_IDENTIFIER"
    And I click on supplementary attributes : "ab-section-divider"
    And I select value: "<domain id>" from dropdown list with name: "DOMAIN_ID"
    And I select value: "Active" from dropdown list with name: "ACTIVE_FLAG"
    And I select value: "<status id>" from dropdown list with name: "STATUS_ID"
    And I clear field with title: "Age in days From"
    And I clear field with title: "Age in days To"
    And I am searching for all alerts on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    Then I see link with text: "<key actions>"
    And I see value: "Assign To Me" in field: "textbutton left" in section name: "<key actions>"
    And I see value: "<button>" in field: "textbutton left" in section name: "<key actions>"

    Examples:
      | user  | id | status id           | key actions                      | domain id                 | button |
      | admin | c% | New                 | New: Key Actions                 | CDD - IDV                 |        |
      | admin | c% | Under Investigation | Under Investigation: Key Actions | CDD - Customer Acceptance |        |
      | admin |    | New                 | New: Key Actions                 | CDD - ODD                 |        |
      | admin |    | Triage              | Triage: Key Actions              | AML                       |        |
      | admin | w% | New                 | New: Key Actions                 | Sanctions & PEP           |        |
      | admin |    | Confirmed           | Confirmed: Key Actions           | ACH                       |        |


