#mvn clean verify -Dcucumber.filter.tags="@NetRevealLogin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBv8_1607_AdditionalDeliverables
@SNBv8_1637_OperationsSupervisorPermissions
@SNBv8_1637_SNB_WLM__uCloseWithoutExclusion

Feature: WLM - Operations WLM - 1653 - Alert - Close Case with linked alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Close Case with linked alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value          |
      | Type/Sub-Type     | Operations WLM |
      | Date From         | 01/01/2000     |
      | Active/Inactive   | Active         |
      | Status            | New            |
      | Assignment Status | Unassigned     |
#    And I select the first not locked alert on All Alerts Page
#    And I select key action "Assign" on Alert Details Page
#
#    And I select key action "Request to Close" on Alert Details Page
#    Then I assert that Alert status is exactly "Suspected" on Alert Details Page
#    When I select key action "Link to New Case" on Alert Details Page
#    And I continue linking to new S&P Case with action on save "Stay on this alert" on Alert Details Page
#    Then I assert that first current linked alert has status "Linked" on Case Details Page
#    When I click key action type: "Close" on Case Details Page
#    And I enter the comment on Action Comment Section on Case Details Page
#    Then I assert that first current linked alert has status "Linked Confirmed" on Case Details Page

    Examples:
      | user  |
      | admin |