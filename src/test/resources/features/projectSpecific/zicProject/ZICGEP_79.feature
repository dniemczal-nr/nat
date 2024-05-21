#mvn clean verify -Dcucumber.filter.tags="ZICGEP-79" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@WlmAlerts
@WlmSanAndPepAndAM
@WlmSanAndPepAndAmAlerts
@ZICGEP-79

Feature: WLM - SP - 079 - Alert - WFA WLM SAN PEP AM - Alert : Reopened - ReWork - Rework (Key Action)

  Background:
    Given I open NetReveal Environment

  @ZICGEP-79a
  Scenario Outline: Verify if key actions are properly displayed for 1L Investigator user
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
      | Status Filter      | Reopened                       |
    And I select the first available alert on All Alerts Page
    Then I assert that Key Action "False" is present on Alert Details Page
    And I assert that Key Action "True" is not present on Alert Details Page
    And I assert that Key Action "ReWork" is not present on Alert Details Page

    Examples:
      | user |
#      | test_master_1l_investigator | 1L Investigator - MASTER |

  @ZICGEP-79b
  Scenario Outline: Verify if "ReWork" action works properly
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field     | value      |
      | Date From | 17/12/2022 |
    And I apply the following filters in WLM result view on All Alerts:
      | field              | value                          |
      | TypeSubType Filter | Sanctions, PEP & Adverse Media |
      | Status Filter      | Reopened                       |
    And I select the first available alert on All Alerts Page
    And I assert that Key Action "False" is present on Alert Details Page
    And I assert that Key Action "True" is present on Alert Details Page
    And I assert that Key Action "ReWork" is present on Alert Details Page
    When I hove over Key Actions button
    And I select key action "ReWork" on Alert Details Page
    Then I assert that I cannot see In Group dropdown on All Alerts Page
    And I assert that user "<user>" can see only peer users in Matching Users result on All Alerts page
    When I find and select user "<user>" to assign on All Alerts Page
    And I click save on All Alerts Page
    Then I assert that Validation Error message "Comment is mandatory" is visible on All Alerts Page
    When I fill and remember Comment on All Alerts Page
    And I click save on All Alerts Page
    Then I assert that Alert status is "ReWork" on Alert Details Page
    When I navigate to Alert Management tab on Alert Details Page
    Then I assert that Alert is assigned to user "<user>" on Alert Details Page
    And I assert that Key Action "False" is present on Alert Details Page
    And I assert that Key Action "Potential" is present on Alert Details Page
    And I assert that Key Action "Request Information" is present on Alert Details Page
    When I navigate to "Audit Logs" tab on Alert Details screen on Alert Details Page
    And I store all entries from Audit Logs tab on WLM Alert Details Page
    Then I assert that there is a row in Audit Logs tab with exact columns values on Alert Details Page:
      | field        | value               |
      | Status       | ReWork              |
      | Comment      | REMEMBERED          |
      | Action       | ReWork              |
      | Performed By | <userSystemName>    |
      | Reason       | Confirmation Needed |

    Examples:
      | user  | userSystemName |
      | admin | System User    |
#     | test_master_2l_compliance |2L Compliance - MASTER|