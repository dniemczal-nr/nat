#mvn clean verify -Dcucumber.filter.tags="@wlm_regression" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-3261
@wlm_regression
@full_regression

Feature: [VMNRUPGRX-3261] Worldcheck List Import and Worldcheck List Manager List Group Structure And Fields

  Background:
    Given I open NetReveal Environment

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

  Scenario Outline: Verify the Worldcheck List Filters configuration on screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Worldcheck"
    And I click on link with text: "WORLDCHECK"
    And I wait here for: "1" seconds
    Then I assert that the title of the page contains: "Worldcheck List Manager - Common List"
    And I assert that I can see any element with text "WC High Risk PEP Categories Delta VM"
    And I assert that I can see any element with text "WC High Risk PEP Categories Full"
    And I assert that I can see any element with text "WC Standard Risk PEP Categories Delta VM"
    And I assert that I can see any element with text "WC Standard Risk PEP Categories Full"

    Examples:
      | user  |
      | test_live_risksysmgr |

  Scenario Outline: Verify the Worldcheck indexes configuration on screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Worldcheck"
    And I click on link with text: "WORLDCHECK"
    And I wait here for: "1" seconds
    Then I assert that the title of the page contains: "Worldcheck List Manager - Common List"
    And I assert that I can see any element with text "worldcheck_id"
    And I assert that I can see any element with text "listentry_sfp_upload_timestamp"
    And I assert that I can see any element with text "WC_DOBS_Standard_Risk_PEP_Full"
    And I assert that I can see any element with text "WC_DOBS_Standard_Risk_PEP_Delta"
    And I assert that I can see any element with text "WC_DOBS_High_Risk_PEP_Full"
    And I assert that I can see any element with text "WC_DOBS_High_Risk_PEP_Delta"
    And I assert that I can see any element with text "WC_Citizenship_Standard_Risk_PEP_Full"
    And I assert that I can see any element with text "WC_Citizenship_Standard_Risk_PEP_Delta"
    And I assert that I can see any element with text "WC_Citizenship_High_Risk_PEP_Full"
    And I assert that I can see any element with text "WC_Citizenship_High_Risk_PEP_Delta"
    And I assert that I can see any element with text "EXTENDED_WC_Name_Standard_Risk_PEP_Full"
    And I assert that I can see any element with text "EXTENDED_WC_Name_Standard_Risk_PEP_Delta_VM"
    And I assert that I can see any element with text "EXTENDED_WC_Name_High_Risk_PEP_Full"
    And I assert that I can see any element with text "EXTENDED_WC_Name_High_Risk_PEP_Delta_VM"

    Examples:
      | user  |
      | test_live_risksysmgr |

  Scenario Outline: Verify the Worldcheck list data structure on screen
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Worldcheck"
    And I click on link with text: "WORLDCHECK"
    And I wait here for: "1" seconds
    Then I assert that the title of the page contains: "Worldcheck List Manager - Common List"
    #When I click icon button with hint: "Edit Column"
    #And I assert that the title of the page contains: "Worldcheck List Manager Edit Column"
    #And I click element by id: "sys_wlm_section_EditAllColumnsList_sort0"
    Then I assert that I can see any element with text "UID"
    And I see following headers in table in section
      | HEADER NAME                           | SECTION NAME                          |
      | UID                                   | ab-list-wrapper                        |
      | FIRST NAME                            | ab-list-wrapper                       |
      | LAST NAME                             | ab-list-wrapper                        |
    And I see value: "FIRST NAME" in field: "sys_wlm_section_ListDataNew_listTable"
    And I see value: "LAST NAME" in field: "sectionContent"
    And I see value: "ALIASES" in field: "sectionContent"
    And I see value: "ALTERNATIVE SPELLING" in field: "sectionContent"
    And I see value: "CATEGORY" in field: "sectionContent"
    And I see value: "TITLE" in field: "sectionContent"
    And I see value: "SUB-CATEGORY" in field: "sectionContent"
    And I see value: "POSITION" in field: "sectionContent"
    And I see value: "AGE" in field: "sectionContent"
    And I see value: "DOB" in field: "sectionContent"
    And I see value: "PLACE OF BIRTH" in field: "sectionContent"
    And I see value: "DECEASED" in field: "sectionContent"
    And I see value: "PASSPORTS" in field: "sectionContent"
    And I see value: "SSN" in field: "sectionContent"
    And I see value: "LOCATIONS" in field: "sectionContent"
    And I see value: "COUNTRIES" in field: "sectionContent"
    And I see value: "COMPANIES" in field: "sectionContent"
    And I see value: "E/I" in field: "sectionContent"
    And I see value: "LINKED TO" in field: "sectionContent"
    And I see value: "FURTHER INFORMATION" in field: "sectionContent"
    And I see value: "KEYWORDS" in field: "sectionContent"

    Examples:
      | user  |
      | test_live_risksysmgr |

  Scenario Outline: Perform a Worldcheck watchlist import through application frontend
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Worldcheck"
    Then I assert that the title of the page contains: "Worldcheck List Manager - Select List"
    And I click element by id: "sys_wlm_section_leftbarsys_wlm_button_importLists1_spanicon"
    Then I assert that the title of the page contains: "Worldcheck List Manager Import Lists"
    #And I click browse button with id: "<choose_file>" and upload file: "<method>"
    #And I click element by id: "sys_wlm_section_ListImport_WC__LIST_LOAD_METHOD"
    And I click button with label: "Import Now"
    #And I upload Standard List with name "<list_name>" and choose load method "<method>" on Lists Page
    #Then I assert that WORLDCHECK WATCHLIST has already been imported after the last QA build

    Examples:
      | user  | choose_file | method  |
      | test_live_risksysmgr | Worldcheck | Merge |

  #Scenario Outline: Perform a Worldcheck watchlist import through the batch server
  #  Given I set connection with BATCH server
  #  When I get file "<watchlistName1>" from SVN "WATCHLIST" folder and put it locally in "WATCHLIST" test files
  #  And I create test file "<saveLastWatchlistNameFile>" with content "<watchlistName2>" in "WATCHLIST" test files directory

  #  Examples:
  #    | user  | list_name | method  |
  #    | test_live_risksysmgr | Worldcheck | Merge |