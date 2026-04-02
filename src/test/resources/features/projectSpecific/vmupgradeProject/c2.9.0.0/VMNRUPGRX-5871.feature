#mvn clean verify -Dcucumber.filter.\tags="@VMNRUPGRX-5871" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-5871
@2.9_regression
@full_regression
@wlm_regression

Feature: [VMNRUPGRX-5871] [EE-11863]'Add Note' button is greyed out in Notes Tab of WLM alert

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify availability of 'Add Note' button at WLM alerts
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Alert ID             | W%         |
      | Created Between/From | 01/01/2015 |
      | Active/Inactive      | Inactive   |
    And I see at least: "1" rows in All Alerts section
    And I select the first not locked alert on All Alerts Page
    And I navigate to "Notes" tab on Alert Details Page
    And I add a note on Alert Details Page without passing text
    Then I should see message: "CFG-10021 - Note is mandatory."
    When I navigate to "Notes" Tab in Content Tab on Alert Details Page
    And I add a note on Alert Details Page
    Then I assert that I can see any element with the text passed previously
    When I navigate to "Commentary" Tab in Content Tab on Alert Details Page
    And I add a note on Alert Details Page
    Then I assert that I can see any element with the text passed previously
    When I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Alert ID             | W%         |
      | Created Between/From | 01/01/2015 |
      | Active/Inactive      | Active     |
    And I see at least: "1" rows in All Alerts section
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I click on tab with label: "Notes"
    And I add a note on Alert Details Page without passing text
    Then I should see message: "CFG-10021 - Note is mandatory."
    When I navigate to "Notes" Tab in Content Tab on Alert Details Page
    And I add a note on Alert Details Page
    Then I assert that I can see any element with the text passed previously
    When I navigate to "Commentary" Tab in Content Tab on Alert Details Page
    And I add a note on Alert Details Page
    Then I assert that I can see any element with the text passed previously
    And I am logging out

    Examples:
      | user                |
      | test_lpe_mgr        |
#      | test_lpe_risksysmgr |
#      | test_lpe_fraudtech  |
#      | test_lpe_inv        |
#      | test_lpe_supr       |
#      | test_lpe_snrinv     |
#      | test_live_supr      |
#      | test_live_inv       |