#mvn clean verify -Dcucumber.filter.tags="@wlm_regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3261
@wlm_regression
@full_regression

Feature: [VMNRUPGRX-3261] Worldcheck watchlist import through application frontend

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Perform a Worldcheck watchlist import through application frontend
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Worldcheck"
    Then I assert that the title of the page contains: "Worldcheck List Manager - Select List"
    And I click element by id: "sys_wlm_section_leftbarsys_wlm_button_importLists1_spanicon"
    #And I upload Standard List with name "<list_name>" and choose load method "<method>" on Lists Page
    #Then I assert that WORLDCHECK WATCHLIST has already been imported after the last QA build

    Examples:
      | user  | list_name | method  |
      | test_live_risksysmgr | Worldcheck | Merge |

 Scenario Outline: Verify the Worldcheck sublist configurations on screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Worldcheck"
    And I click button with label: "List Group Manager"
    Then I assert that the title of the page contains: "Worldcheck List Manager List Group Manager"
    And I assert that I can see any element with text "WC OWL GROUP"
    And I assert that I can see any element with text "WC SANCTIONS GROUP"
    And I assert that I can see any element with text "^FSA-UIB$|^FSA-UOF$|^FSA-UFI$"
    And I assert that I can see any element with text "^ANS-TERR$|^BISN$|^DAB-EO$|^DFAT$|^DFAT-ASFSR$|^DFAT-TB$|^EU$|^EU-AN$|^EU-TCO$|^EUFSR-BLR$|^EUFSR-RUS$|^EUFSR-SYR$|^EUTB$|^OFAC$|^OFAC-NONSDN$|^SDTEL$|^UKHMT-AN$|^UKHMT-DU$|^UKHMT-IB$|^UKHO$|^UKSANC$|^UN$|^UN-CIAC$|^UNTB$|^US-EO13959$|^US-EO14024-DIR1$|^US-EO14024-DIR2$|^US-EO14024-DIR2-WC$|^US-EO14024-DIR3$|^US-EO14024-DIR3-WC$|^US-EO14024-DIR4$|^USCBW-WC$|^USCRL$|^USTREAS.311$"

    Examples:
      | user  |
      | test_live_risksysmgr |