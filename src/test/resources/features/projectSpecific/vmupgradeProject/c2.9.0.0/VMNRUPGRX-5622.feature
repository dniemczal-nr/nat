#mvn clean verify -Dcucumber.filter.\tags="@VMNRUPGRX-5622" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
@wlm_set3
@VMNRUPGRX-5622
@2.9_regression
@wlm_regression
@full_regression

Feature: [VMNRUPGRX-5622] Unable to Create Filter for WLM Worldcheck List

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Risk systems manager views Worldcheck List Manager and verifies lack of list filters/indexes
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Worldcheck"
    Then I see section with name: "Lists"
    And I see section with name: "Select List"
    And I see no data rows in table in section id: "sectionContent-section2057"
    When I hove over element with title: "WLM Lists"
    And I click link with title: "Standard Lists"
    Then I see section with name: "Select List"
    And I see no data rows in table in section id: "sectionContent-section2014"
    When I hove over element with title: "WLM Lists"
    And I click link with title: "DowJones PFA"
    Then I see section with name: "Select List"
    And I see no data rows in table in section id: "sectionContent-section2100"
    When I hove over element with title: "WLM Lists"
    And I click link with title: "Accuity"
    Then I see section with name: "Select List"
    And I see no data rows in table in section id: "sectionContent-section2100"
    When I hove over element with title: "WLM Lists"
    And I click link with title: "Worldcheck"
    Then I see section with name: "Select List"
    And I assert that I can see any element with text "Select a list"
    When I click link with title: "List Name: WORLDCHECK"
    Then I see section with name: "Lists"
    And I see section with name: "List Details"
    And I see section with name: "List Data"
    When I click link with title: "List Name: WC OWL GROUP"
    Then I see section with name: "Lists"
    And I see section with name: "List Details"
    And I see section with name: "List Data"
    When I click link with title: "List Name: WC SANCTIONS GROUP"
    Then I see section with name: "Lists"
    And I see section with name: "List Details"
    And I see section with name: "List Data"

    Examples:
      | user                 |
      | test_lpe_risksysmgr  |
      | test_live_risksysmgr |