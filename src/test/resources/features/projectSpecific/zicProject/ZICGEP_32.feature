#mvn clean verify -Dcucumber.filter.tags="ZICGEP-32" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@WlmAlerts
@WlmSanAndPepAndAM
@WlmSanAndPepAndAmAlerts
@ZICGEP-32

Feature: WLM - SP - 032 - Alert - WFA WLM SAN PEP AM - Alert : Information Requested - Potential - Potential

  Background:
    Given I open NetReveal Environment

  @ZICGEP-32a
  Scenario Outline: Verify if "Potential" by Outcome action works correctly on alert with single match
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value                          |
      | Type/Sub-Type   | Sanctions, PEP & Adverse Media |
      | Active/Inactive | Active                         |
    And I apply the following filters in WLM result view on All Alerts:
      | field                      | value                 |
      | Status Filter              | Information Requested |
      | NumberOfMatchesFrom Filter | 1                     |
      | NumberOfMatchesTo Filter   | 1                     |
    And I select the first not locked alert on All Alerts Page
    Then I assert that Key Action "Potential" is present on Alert Details Page
    When I select first matching Alert checkbox on Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    And I select "Potential True Match - Escalation" as Outcome in Outcome Window on Alert Details Page
    Then I assert that I can see all following options on Outcome Details list in Outcome Window on Alert Details Page:
      | value                             |
      | Name match                        |
      | Date of Birth match               |
      | Country of Birth match            |
      | Nationality match                 |
      | Domicile match                    |
      | Gender match                      |
      | Other reason (explain in comment) |
    When I select "Other reason (explain in comment)" as Outcome Details in Outcome Window on Alert Details Page
    And I click save in Outcome Window on Alert Details Page
    Then I assert that Error message "no comment was added" is visible on Alert Details Page
    When I select first matching Alert checkbox on Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    And I select "Potential True Match - Escalation" as Outcome in Outcome Window on Alert Details Page
    And I select "Other reason (explain in comment)" as Outcome Details in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page
    And I click save in Outcome Window on Alert Details Page
    Then I assert that Alert status is "Potential" on Alert Details Page
    And I assert that Key Action "False" is present on Alert Details Page
    When I navigate to "Audit Logs" tab on Alert Details screen on Alert Details Page
    And I store all entries from Audit Logs tab on WLM Alert Details Page
    Then I assert that there is a row in Audit Logs tab with exact columns values on Alert Details Page:
      | field        | value            |
      | Status       | Potential        |
      | Comment      | REMEMBERED       |
      | Action       | Outcome          |
      | Performed By | <userSystemName> |
      | Reason       | True Match       |
    And I assert that there is a row in Audit Logs tab with exact columns values on Alert Details Page:
      | field        | value            |
      | Status       | Potential        |
      | Comment      | REMEMBERED       |
      | Action       | Outcome          |
      | Performed By | <userSystemName> |
      | Reason       | Potential Alert  |

    Examples:
      | user  | userSystemName |
#      | test_master_1l_investigator | 1L Investigator - MASTER |
#      | test_master_2l_compliance |2L Compliance - MASTER|
      | admin | System User    |

  @ZICGEP-32b
  Scenario Outline: Verify if "Potential" by Outcome action works correctly on alert with multiple match
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value                          |
      | Type/Sub-Type   | Sanctions, PEP & Adverse Media |
      | Active/Inactive | Active                         |
    And I apply the following filters in WLM result view on All Alerts:
      | field                      | value                 |
      | Status Filter              | Information Requested |
      | NumberOfMatchesFrom Filter | 2                     |
      | NumberOfMatchesTo Filter   | 2                     |
    And I select the first not locked alert on All Alerts Page
    Then I assert that Key Action "Potential" is present on Alert Details Page
    When I select first matching Alert checkbox on Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    When I select "Potential True Match - Escalation" as Outcome in Outcome Window on Alert Details Page
    And I select "Name match" as Outcome Details in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page
    And I click save in Outcome Window on Alert Details Page
    Then I assert that Alert status is "Information Requested" on Alert Details Page
    When I navigate to "Audit Logs" tab on Alert Details screen on Alert Details Page
    And I store all entries from Audit Logs tab on WLM Alert Details Page
    Then I assert that there is a row in Audit Logs tab with exact columns values on Alert Details Page:
      | field        | value                 |
      | Status       | Information Requested |
      | Comment      | REMEMBERED            |
      | Action       | Outcome               |
      | Performed By | <userSystemName>      |
      | Reason       | True Match            |
    When I navigate to "All Matches" tab on Alert Details screen on Alert Details Page
    And I select all checkboxes in All Matches tab on Alert Details Page
    And I perform an Outcome action in All Matches tab on Alert Details Page
    And I select "Potential True Match - Escalation" as Outcome in Outcome Window on Alert Details Page
    And I select "Other reason (explain in comment)" as Outcome Details in Outcome Window on Alert Details Page
    And I fill and remember Comment on Alert Details Page
    And I click save in Outcome Window on Alert Details Page
    Then I assert that Alert status is "Potential" on Alert Details Page
    And I assert that Key Action "False" is present on Alert Details Page
    When I navigate to "Audit Logs" tab on Alert Details screen on Alert Details Page
    And I store all entries from Audit Logs tab on WLM Alert Details Page
    Then I assert that there is a row in Audit Logs tab with exact columns values on Alert Details Page:
      | field        | value            |
      | Status       | Potential        |
      | Comment      | REMEMBERED       |
      | Action       | Outcome          |
      | Performed By | <userSystemName> |
      | Reason       | True Match       |
    And I assert that there is a row in Audit Logs tab with exact columns values on Alert Details Page:
      | field        | value            |
      | Status       | Potential        |
      | Comment      | REMEMBERED       |
      | Action       | Outcome          |
      | Performed By | <userSystemName> |
      | Reason       | Potential Alert  |

    Examples:
      | user  | userSystemName |
#      | test_master_1l_investigator | 1L Investigator - MASTER |
#      | test_master_2l_compliance | 2L Compliance - MASTER |
      | admin | System User    |