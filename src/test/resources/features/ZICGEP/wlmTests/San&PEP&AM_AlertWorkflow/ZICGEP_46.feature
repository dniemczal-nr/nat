#mvn clean verify -Dcucumber.filter.tags="ZICGEP-46" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@WlmAlerts
@WlmSanAndPepAndAM
@WlmSanAndPepAndAmAlerts
@ZICGEP-46

Feature: WLM - SP - 046 - Alert - Mass Actions

  Background:
    Given I open NetReveal Environment

  @ZICGEP-46a
  Scenario Outline: Verify if workflow mass actions are displayed correctly for 1st Line Investigator users
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field     | value      |
      | Date From | 17/12/2022 |
    And I apply the following filters in WLM result view on All Alerts:
      | field              | value                           |
      | TypeSubType Filter | Sanctions & PEP & Adverse Media |
      | Status Filter      | False                           |
    And I select and remember multiple available checkbox on All Alerts Page
    And I select "SanAndPepAndAm" from mass Key Actions dropdown on on All Alerts Page
    Then I assert that I can see action "Request Information" to choose on Mass Action popup on All Alerts Page
    #change to cannot for test_master_1l_investigator once it see all alerts
    And I assert that I can see action "Check quality" to choose on Mass Action popup on All Alerts Page

    Examples:
      | user  |
      | admin |

  @ZICGEP-46b
  Scenario Outline: Verify if workflow Check quality mass action works properly for 2nd Line Compliance users
    When I am logging out
    And I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field     | value      |
      #| Active/Inactive | Active     | searching on DEV1 does not work with this criteria
      | Date From | 17/12/2022 |
    And I apply the following filters in WLM result view on All Alerts:
      | field              | value                           |
      | TypeSubType Filter | Sanctions & PEP & Adverse Media |
      | Status Filter      | False                           |
    And I select and remember multiple available checkbox on All Alerts Page
    And I select "SanAndPepAndAm" from mass Key Actions dropdown on on All Alerts Page
    Then I assert that I can see action "Request Information" to choose on Mass Action popup on All Alerts Page
    And I assert that I can see action "Check quality" to choose on Mass Action popup on All Alerts Page
    When I continue mass action choosing action "Quality check" and reason "Quality Assurance" on All Alerts Page

    Examples:
      | user  |
      | admin |
#      | test_master_1l_investigator | test_master_1l_investigator|