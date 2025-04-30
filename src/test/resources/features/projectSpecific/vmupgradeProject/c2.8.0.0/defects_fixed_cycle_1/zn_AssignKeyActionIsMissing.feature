#mvn clean verify -Dcucumber.filter.tags="@01_CreateAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#VMNRUPGRX-4581
@release_c2.8.0.0
@zn_tst
@jc_testing

Feature: CDD - Customer - Assign alert to user

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified user can assign an Alert
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2020 |
      | Active/Inactive      | Active     |
      | Status               | New        |
      | Type/Sub-Type        | CDD - ODD  |

    And I select the first not locked not assigned alert on All Alert Page
    And I select key action "Assign to me" on CDD Alert Details Page
    Then I assert that the title of the page contains: "Search EIM User"
    When I search and select for "System User*" user in group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Workflow completion success message is visible on Alert Details Page
    And I assert that Alert is assigned by user "System User" on Alert Details Page
    And I assert that Alert is assigned to user "System User" on Alert Details Page

    When I select Audit button on the CDD Alert Details screen
    And I click element with label: "Date"
    And I click element with label: "Date"
    Then I assert that Audit log contains the following data on the Alert Details Page:
      | Action       | Status Before | Status After        | Reason                    | Comment          | Performed By |
      | Assign to me | New           | Under Investigation | Alert Ready For Treatment | Autotest Comment | System User  |



    Examples:
      | user  |
      | test_lpe_fraudtech |
      | test_lpe_inv       |
      | test_lpe_mgr       |
      | test_lpe_risksysmgr |
      | test_lpe_snrinv     |
      |test_lpe_supr        |

