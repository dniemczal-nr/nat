#mvn clean verify -Dcucumber.filter.tags="@01_CreateAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3295
@wlm_regression
@full_regression
@wlm_regression_set_02

Feature: [VMNRUPGRX-3295] -Menu > Dashboards > WLM Alert Volumes Dashboard

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified values are correctly displayed
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Dashboards->WLM Alert Volumes Dashboard"
    Then I get table with name "VMWLM_AlertVolumeDashboard_listTable" and store in TABLE_CONTENT
    And I am on Main Menu
    And I open menu item: "Administration->Queuing and Routing->Manage Queue"
    Then I click element by id: "wqr_search_queues_section__CM_ENTITY_ID"
    And I select value: "WLM PEP Alert" from dropdown list with name: "CM_ENTITY_ID"
    Then I click button with label: "Search"
    Then I click element by id: "popup_wqr_match_queues_expanded_list_sectionrow0__wqr_list_queue_size_button_field__wqr_queue_size_section"
    Then I extract and compare value for row "WLM PEP Alert queue" with element "/html/body/div[12]/div[2]/div/div[2]/table/tbody/tr/td/span/span"
    Then I click close button

    Then I click element by id: "wqr_search_queues_section__CM_ENTITY_ID"
    And I select value: "WLM OWL Alert" from dropdown list with name: "CM_ENTITY_ID"
    Then I click button with label: "Search"
    Then I click element by id: "popup_wqr_match_queues_expanded_list_sectionrow0__wqr_list_queue_size_button_field__wqr_queue_size_section"
    Then I extract and compare value for row "WLM OWL Alert queue" with element "/html/body/div[12]/div[2]/div/div[2]/table/tbody/tr/td/span/span"
    Then I click close button

    Then I click element by id: "wqr_search_queues_section__CM_ENTITY_ID"
    And I select value: "WLM Sanctions Alert" from dropdown list with name: "CM_ENTITY_ID"
    Then I click button with label: "Search"
    Then I click element by id: "popup_wqr_match_queues_expanded_list_sectionrow0__wqr_list_queue_size_button_field__wqr_queue_size_section"
    Then I extract and compare value for row "WLM Sanctions Alert queue" with element "/html/body/div[12]/div[2]/div/div[2]/table/tbody/tr/td/span/span"
    Then I click close button

    Then I click element by id: "wqr_search_queues_section__CM_ENTITY_ID"
    And I select value: "WLM Ringfenced Alert" from dropdown list with name: "CM_ENTITY_ID"
    Then I click button with label: "Search"
    Then I click element by id: "popup_wqr_match_queues_expanded_list_sectionrow0__wqr_list_queue_size_button_field__wqr_queue_size_section"
    Then I extract and compare value for row "WLM Alert Ringfenced Queue" with element "/html/body/div[12]/div[2]/div/div[2]/table/tbody/tr/td/span/span"
    Then I click close button

    Then I click element by id: "wqr_search_queues_section__CM_ENTITY_ID"
    And I select value: "WLM Referred Alert" from dropdown list with name: "CM_ENTITY_ID"
    Then I click button with label: "Search"
    Then I click element by id: "popup_wqr_match_queues_expanded_list_sectionrow0__wqr_list_queue_size_button_field__wqr_queue_size_section"
    Then I extract and compare value for row "WLM Alert Referred Queue" with element "/html/body/div[12]/div[2]/div/div[2]/table/tbody/tr/td/span/span"
    Then I click close button


    Examples:
      | user  |
      | test_lpe_risksysmgr |