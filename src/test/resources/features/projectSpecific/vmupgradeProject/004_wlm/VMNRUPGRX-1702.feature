#mvn clean verify -Dcucumber.filter.tags="@01_CreateAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-1702
@wlm_regression
@full_regression

Feature: [VMNRUPGRX-1702] - Pop up screen is available for the field 'IET Entity score' in the Alert management section in WLM alert detail screen

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified elements in popup are displayed
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that I am on the "Watch List Manager" screen on All Alerts Page
    When I am providing and submitting a search criteria on All Alerts:
      | field                | value      |
      | Alert ID             | W%         |
      | Created Between/From | 01/01/2015 |
     And I select the first not locked alert on All Alerts Page
     And I wait for end of the processing
     And I click element by id: "VMWLM_BatchAlertDetails_Section_EimInt_v47tab"
     And I wait for end of the processing
     And I click element by id: "popup_null__WLM_IETEntityScore__WLM_AlertContributions"
    Then I assert that I can see any element with text "Scenario name"
    And I assert that I can see any element with text "Info"
    And I assert that I can see any element with text "Dimension"
    And I assert that I can see any element with text "Score"
    And I click on element with XPath: "//div[@role='dialog']//button[@title='Close']"
    And I logout

    Examples:
      | user         |
      | test_lpe_inv |
