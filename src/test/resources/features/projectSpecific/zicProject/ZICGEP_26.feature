#mvn clean verify -Dcucumber.filter.tags="ZICGEP-26" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@WlmAlerts
@WlmSanAndPepAndAM
@WlmSanAndPepAndAmAlerts
@ZICGEP-26

Feature: WLM - SP - 026 - Alert - WFA WLM SAN PEP AM - Alert : ReWork - False - False (Key Action)

  Background:
    Given I open NetReveal Environment

  @ZICGEP-26a
  Scenario Outline: Verify if "False" key action works properly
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
      | Status Filter      | ReWork                         |
    And I select the first not locked alert on All Alerts Page
    Then I assert that Key Action "False" is present on Alert Details Page
    And I assert that Key Action "Potential" is present on Alert Details Page
    And I assert that Key Action "Request Information" is present on Alert Details Page
    When I hove over Key Actions button
    And I select key action "False" on Alert Details Page
    And I fill and remember Comment on Alert Details Page
    And I click save on Alert Details Page
    Then I assert that Alert status is "False" on Alert Details Page
    And I assert that Key Action "Reopen" is present on Alert Details Page
    When I navigate to "Audit Logs" tab on Alert Details screen on Alert Details Page
    And I store all entries from Audit Logs tab on WLM Alert Details Page
    Then I assert that there is a row in Audit Logs tab with the following values on Alert Details Page:
      | field        | value            |
      | Status       | False            |
      | Comment      | REMEMBERED       |
      | Action       | False            |
      | Performed By | <userSystemName> |
      | Reason       | Alert Disproved  |

    Examples:
      | user  | userSystemName |
      | admin | System User    |
#      | test_master_1l_investigator | 1L Investigator - MASTER |
#      | test_master_2l_compliance |2L Compliance - MASTER|