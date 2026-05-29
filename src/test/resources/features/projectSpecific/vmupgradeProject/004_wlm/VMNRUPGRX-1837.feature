#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-1837" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-1837
@wlm_regression
@full_regression
@wlm_regression_set_01

Feature: [VMNRUPGRX-1837] - Fields should be in uppercase under Subject Details section in Alert details screen for VM AD HOC/ HMT

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified elements in are displayed correctly
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    When I am providing a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2015 |
    And I click element by id: "VMWLM_AlertsSearch_AlertedWatchList_1_tokenised_dropdown_VMWLM_AlertsSearch"
    And I select value: "VM Ad Hoc Lists" from multi-choice dropdown list with name: "REASON_RAISED_ON_LIST_ID"
    And I click button with label: "Search"
    When I select the first not locked Wlm Alert on the All Alerts Page
    Then I see value: "Date of Birth" in element with xpath: "//*[@id='sectionContent-section3724']/table/tbody/tr[4]/td/span[1]/label"
    Then I see value: "Registered Number" in element with xpath: "//*[@id='sectionContent-section3724']/table/tbody/tr[7]/td/span[1]/label"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    When I am providing a search criteria in WLM view on All Alerts:
      | field                | value      |
      | Created Between/From | 01/01/2015 |
    And I click element by id: "VMWLM_AlertsSearch_AlertedWatchList_1_tokenised_dropdown_VMWLM_AlertsSearch"
    And I select value: "HM Treasury Confidential Designations list" from multi-choice dropdown list with name: "REASON_RAISED_ON_LIST_ID"
    And I click button with label: "Search"
    And I enter value: "116" to text field with Id: "VMWLMRT_WLM_AlertsSearchResults_1_interactiveListTable_VMWLM_EIM_InvestigatAlertsMyAlerts_AgeInDays_2_filterCell_1"
    And I select the first not locked Wlm Alert on the All Alerts Page
    And I click on element with XPath: "//*[@id='sort3623_HeaderRow']/th[5]"
    And I click button with label: "Sort"
    And I click on element with XPath: "//*[@id='correlation.WLM_MatchSummary_Link_Limited_v47.WLM_BatchMatchResult_ListMatches_Limited_EimInt_v47row0']"
    Then I see value: "Date of Birth" in element with xpath: "//*[@id='sectionContent-section3724']/table/tbody/tr[4]/td/span[1]/label"
    And I see value: "Registered Number" in element with xpath: "//*[@id='sectionContent-section3724']/table/tbody/tr[7]/td/span[1]/label"
    And I logout

    Examples:
      | user                |
      | test_lpe_risksysmgr |