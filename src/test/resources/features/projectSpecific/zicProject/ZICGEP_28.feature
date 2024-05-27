#mvn clean verify -Dcucumber.filter.tags="ZICGEP-28" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@WlmAlerts
@WlmSanAndPepAndAM
@WlmSanAndPepAndAmAlerts
@ZICGEP-28

Feature: WLM - SP - 028 - Alert - WFA WLM SAN PEP AM - Alert : Quality check - Passed - False (Key Action)

  Background:
    Given I open NetReveal Environment

  @ZICGEP-28a
  Scenario Outline: Verify if "Fail" and "Passed" key actions are properly displayed for 1L Investigator user
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field     | value      |
      | Date From | 17/12/2020 |
    And I apply the following filters in WLM result view on All Alerts:
      | field              | value                          |
      | TypeSubType Filter | Sanctions, PEP & Adverse Media |
      | Status Filter      | Quality check                  |
    And I select the first available alert on All Alerts Page
    Then I assert that Key Action "Passed" is not present on Alert Details Page
    And I assert that Key Action "Fail" is not present on Alert Details Page

    Examples:
      | user  |
      | admin |
#      | test_master_1l_investigator | 1L Investigator - MASTER |

  @ZICGEP-28b
  Scenario Outline: Verify if "Passed" key action works properly for 2L Compliance user
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field     | value      |
      | Date From | 17/12/2020 |
    And I apply the following filters in WLM result view on All Alerts:
      | field              | value                          |
      | TypeSubType Filter | Sanctions, PEP & Adverse Media |
      | Status Filter      | Quality check                  |
    And I select the first available alert on All Alerts Page
    Then I assert that Key Action "Passed" is present on Alert Details Page
    And I assert that Key Action "Fail" is present on Alert Details Page
    When I hove over Key Actions button
    And I select key action "Passed" on Alert Details Page
    And I click save on Alert Details Page
    Then I assert that Alert status is "False" on Alert Details Page
    And I assert that Key Action "Reopen" is present on Alert Details Page
    And I assert that Key Action "Check quality" is present on Alert Details Page
    When I navigate to "Audit Logs" tab on Alert Details screen on Alert Details Page
    And I store all entries from Audit Logs tab on WLM Alert Details Page
    Then I assert that there is a row in Audit Logs tab with exact columns values on Alert Details Page:
      | field        | value                |
      | Status       | False                |
      | Comment      | REMEMBERED           |
      | Action       | Passed               |
      | Performed By | <userSystemName>     |
      | Reason       | Quality Check Passed |

    Examples:
      | user  | userSystemName |
      | admin | System User    |
#      | test_master_2l_compliance |2L Compliance - MASTER|