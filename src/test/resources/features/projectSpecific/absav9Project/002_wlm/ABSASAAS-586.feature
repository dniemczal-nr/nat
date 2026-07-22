#mvn clean verify -Dcucumber.filter.tags="@mk_testing" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@mk_testing
@regression_test
@tz_testing

  #Before run the test make sure that the Prohibition Country List contains data.

Feature: Testing Prohibition Country List for org untis: ASUK, BW, DXB, GH, KE, MU, MZ

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Test Prohibition Country List (ASUK, BW, DXB, GH, KE, MU, MZ)
    When I log into NetReveal as "<user>"
    Then I assert that Home header is available
    When I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Standard Lists"
    And I click link with title: "ABSA Prohibition Country List"

        # Checking List Details
    And I assert that I see value "ABSA Prohibition Country List" next to label "List Name"
    And I assert that I see value "ABSA Internal list for prohibition country screening" next to label "List Description"
    And I assert that I see value "Generic List" next to label "List Type"
    And I assert that I see value "SHA-256" next to label "Finger Print Method"
    And I assert that I see value "" next to label "DB Source Name"
    And I assert that I see value "Memory" next to label "Index Storage Type"
    And I assert that I see value "WLM" next to label "Domain"
    And I assert that I see value "" next to label "Table Name"
    And I assert that I see value "Shared" next to label "Organization"

        # Checking List Filters
    And I get table with name "sys_wlm_section_ListFilters_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field              | value                                        |
      | Filter Name        | ABSA_ProhibCountry ASUK delta                |
      | Active             | Yes                                          |
      | Filter Description | Filters delta Prohibition Countries for ASUK |
    And I extract and verify the presence of values in the table
      | field              | value                                      |
      | Filter Name        | ABSA_ProhibCountry BW delta                |
      | Active             | Yes                                        |
      | Filter Description | Filters delta Prohibition Countries for BW |
    And I extract and verify the presence of values in the table
      | field              | value                                       |
      | Filter Name        | ABSA_ProhibCountry DXB delta                |
      | Active             | Yes                                         |
      | Filter Description | Filters delta Prohibition Countries for DXB |
    And I extract and verify the presence of values in the table
      | field              | value                                      |
      | Filter Name        | ABSA_ProhibCountry GH delta                |
      | Active             | Yes                                        |
      | Filter Description | Filters delta Prohibition Countries for GH |
    And I extract and verify the presence of values in the table
      | field              | value                                      |
      | Filter Name        | ABSA_ProhibCountry KE delta                |
      | Active             | Yes                                        |
      | Filter Description | Filters delta Prohibition Countries for KE |
    And I extract and verify the presence of values in the table
      | field              | value                                      |
      | Filter Name        | ABSA_ProhibCountry MU delta                |
      | Active             | Yes                                        |
      | Filter Description | Filters delta Prohibition Countries for MU |
    And I extract and verify the presence of values in the table
      | field              | value                                      |
      | Filter Name        | ABSA_ProhibCountry MZ delta                |
      | Active             | Yes                                        |
      | Filter Description | Filters delta Prohibition Countries for MZ |
    When I get table with name "sys_wlm_section_ListData_StdList_listTable" and store in TABLE_CONTENT
    Then I assert that section "List Data" has columns
      | Details                                    |
      | AUTO_ROW_ID                                |
      | COUNTRYNAME                                |
      | PROHIBITIONTYPE                            |
      | INTERNAL ROW ID                            |
      | UPLOAD_TIMESTAMP (yyyy/MM/dd HH:mm:ss)     |
      | SFP_UPLOAD_TIMESTAMP (yyyy/MM/dd HH:mm:ss) |
      | SFP_UPLOAD_TIMESTAMP_STR                   |
      | Edit                                       |
      | Delete                                     |
    And I assert that column "Index Name" in table "sys_wlm_section_SearchIndexes_listTable" contains
      | Prohibition_Country_Full       |
      | Prohibition_Country_ASUK_Delta |
      | Prohibition_Country_BW_Delta   |
      | Prohibition_Country_DXB_Delta  |
      | Prohibition_Country_GH_Delta   |
      | Prohibition_Country_KE_Delta   |
      | Prohibition_Country_MU_Delta   |
      | Prohibition_Country_MZ_Delta   |
      | ID                             |
      | listentry_upload_timestamp     |
    When I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Data Source Checks"
    And I click on link with text: "SubjectASUK"
    And I enter value: "ABSA Prohibition List" to text field with Id: "SYSWLMAP__DCMgr_Checks_interactiveListTable_SYSWLMAP__DCMgr_Checks_Name_filterCell_0"
    Then I assert that column "Check Name" in table "SYSWLMAP__DCMgr_Checks_interactiveListTable" contains
      | Delta Customers against Full ABSA Prohibition List (ASUK) |
      | Full Customers against Delta ABSA Prohibition List (ASUK) |
    When I click on link with text: "SubjectBW"
    And I enter value: "ABSA Prohibition List" to text field with Id: "SYSWLMAP__DCMgr_Checks_interactiveListTable_SYSWLMAP__DCMgr_Checks_Name_filterCell_0"
    Then I assert that column "Check Name" in table "SYSWLMAP__DCMgr_Checks_interactiveListTable" contains
      | Delta Customers against Full ABSA Prohibition List (BW) |
      | Full Customers against Delta ABSA Prohibition List (BW) |
    When I click on link with text: "SubjectDXB"
    And I enter value: "ABSA Prohibition List" to text field with Id: "SYSWLMAP__DCMgr_Checks_interactiveListTable_SYSWLMAP__DCMgr_Checks_Name_filterCell_0"
    Then I assert that column "Check Name" in table "SYSWLMAP__DCMgr_Checks_interactiveListTable" contains
      | Delta Customers against Full ABSA Prohibition List (DXB) |
      | Full Customers against Delta ABSA Prohibition List (DXB) |
    When I click on link with text: "SubjectGH"
    And I enter value: "ABSA Prohibition List" to text field with Id: "SYSWLMAP__DCMgr_Checks_interactiveListTable_SYSWLMAP__DCMgr_Checks_Name_filterCell_0"
    Then I assert that column "Check Name" in table "SYSWLMAP__DCMgr_Checks_interactiveListTable" contains
      | Delta Customers against Full ABSA Prohibition List (GH) |
      | Full Customers against Delta ABSA Prohibition List (GH) |
    When I click on link with text: "SubjectKE"
    And I enter value: "ABSA Prohibition List" to text field with Id: "SYSWLMAP__DCMgr_Checks_interactiveListTable_SYSWLMAP__DCMgr_Checks_Name_filterCell_0"
    Then I assert that column "Check Name" in table "SYSWLMAP__DCMgr_Checks_interactiveListTable" contains
      | Delta Customers against Full ABSA Prohibition List (KE) |
      | Full Customers against Delta ABSA Prohibition List (KE) |
    When I click on link with text: "SubjectMU"
    And I enter value: "ABSA Prohibition List" to text field with Id: "SYSWLMAP__DCMgr_Checks_interactiveListTable_SYSWLMAP__DCMgr_Checks_Name_filterCell_0"
    Then I assert that column "Check Name" in table "SYSWLMAP__DCMgr_Checks_interactiveListTable" contains
      | Delta Customers against Full ABSA Prohibition List (MU) |
      | Full Customers against Delta ABSA Prohibition List (MU) |
    When I click on link with text: "SubjectMZ"
    And I enter value: "ABSA Prohibition List" to text field with Id: "SYSWLMAP__DCMgr_Checks_interactiveListTable_SYSWLMAP__DCMgr_Checks_Name_filterCell_0"
    Then I assert that column "Check Name" in table "SYSWLMAP__DCMgr_Checks_interactiveListTable" contains
      | Delta Customers against Full ABSA Prohibition List (MZ) |
      | Full Customers against Delta ABSA Prohibition List (MZ) |
    When I am on Main Menu
    And I open menu item: "Watchlist Manager->Ad hoc Lookup"
    ###ASUK
    And I select value: "WLM Processing Group" from dropdown list with name: "PG_ID"
    And I select value: "SubjectASUK" from dropdown list with name: "DS_ID"
    And I click button with label: "Change"
    And I enter value: "Y" to text field with Id: "sys_singlelookup_section_DSFields__delta_record_flag_mvf_0"
    And I enter value: "Poland" to text field with Id: "sys_singlelookup_section_DSFields__subject_countries_mvf_0"
    And I click button with label: "Perform"
    Then I assert that column "Matches" in table "WLM_SingleLookupResults_EimInt_v46_listTable" contains
      | subject_countries = Poland; |
    And I assert that column "Watchlist" in table "WLM_SingleLookupResults_EimInt_v46_listTable" contains
      | ABSA Prohibition Country List |
    ###BW
    When I select value: "SubjectBW" from dropdown list with name: "DS_ID"
    And I click button with label: "Change"
    And I enter value: "Y" to text field with Id: "sys_singlelookup_section_DSFields__delta_record_flag_mvf_0"
    And I enter value: "Poland" to text field with Id: "sys_singlelookup_section_DSFields__subject_countries_mvf_0"
    And I click button with label: "Perform"
    Then I assert that column "Matches" in table "WLM_SingleLookupResults_EimInt_v46_listTable" contains
      | subject_countries = Poland; |
    And I assert that column "Watchlist" in table "WLM_SingleLookupResults_EimInt_v46_listTable" contains
      | ABSA Prohibition Country List |
    ###DXB
    When I select value: "SubjectDXB" from dropdown list with name: "DS_ID"
    And I click button with label: "Change"
    And I enter value: "Y" to text field with Id: "sys_singlelookup_section_DSFields__delta_record_flag_mvf_0"
    And I enter value: "Poland" to text field with Id: "sys_singlelookup_section_DSFields__subject_countries_mvf_0"
    And I click button with label: "Perform"
    Then I assert that column "Matches" in table "WLM_SingleLookupResults_EimInt_v46_listTable" contains
      | subject_countries = Poland; |
    And I assert that column "Watchlist" in table "WLM_SingleLookupResults_EimInt_v46_listTable" contains
      | ABSA Prohibition Country List |
    ###GH
    When I select value: "SubjectGH" from dropdown list with name: "DS_ID"
    And I click button with label: "Change"
    And I enter value: "Y" to text field with Id: "sys_singlelookup_section_DSFields__delta_record_flag_mvf_0"
    And I enter value: "Poland" to text field with Id: "sys_singlelookup_section_DSFields__subject_countries_mvf_0"
    And I click button with label: "Perform"
    Then I assert that column "Matches" in table "WLM_SingleLookupResults_EimInt_v46_listTable" contains
      | subject_countries = Poland; |
    And I assert that column "Watchlist" in table "WLM_SingleLookupResults_EimInt_v46_listTable" contains
      | ABSA Prohibition Country List |
    ###KE
    When I select value: "SubjectKE" from dropdown list with name: "DS_ID"
    And I click button with label: "Change"
    And I enter value: "Y" to text field with Id: "sys_singlelookup_section_DSFields__delta_record_flag_mvf_0"
    And I enter value: "Poland" to text field with Id: "sys_singlelookup_section_DSFields__subject_countries_mvf_0"
    And I click button with label: "Perform"
    Then I assert that column "Matches" in table "WLM_SingleLookupResults_EimInt_v46_listTable" contains
      | subject_countries = Poland; |
    And I assert that column "Watchlist" in table "WLM_SingleLookupResults_EimInt_v46_listTable" contains
      | ABSA Prohibition Country List |
    ###MU
    When I select value: "SubjectMU" from dropdown list with name: "DS_ID"
    And I click button with label: "Change"
    And I enter value: "Y" to text field with Id: "sys_singlelookup_section_DSFields__delta_record_flag_mvf_0"
    And I enter value: "Poland" to text field with Id: "sys_singlelookup_section_DSFields__subject_countries_mvf_0"
    And I click button with label: "Perform"
    Then I assert that column "Matches" in table "WLM_SingleLookupResults_EimInt_v46_listTable" contains
      | subject_countries = Poland; |
    And I assert that column "Watchlist" in table "WLM_SingleLookupResults_EimInt_v46_listTable" contains
      | ABSA Prohibition Country List |
    ###MZ
    When I select value: "SubjectMZ" from dropdown list with name: "DS_ID"
    And I click button with label: "Change"
    And I enter value: "Y" to text field with Id: "sys_singlelookup_section_DSFields__delta_record_flag_mvf_0"
    And I enter value: "Poland" to text field with Id: "sys_singlelookup_section_DSFields__subject_countries_mvf_0"
    And I click button with label: "Perform"
    Then I assert that column "Matches" in table "WLM_SingleLookupResults_EimInt_v46_listTable" contains
      | subject_countries = Poland; |
    And I assert that column "Watchlist" in table "WLM_SingleLookupResults_EimInt_v46_listTable" contains
      | ABSA Prohibition Country List |
    When I send WLM xml RT messages via REST API from file "<file>" and store Response Info
    Then I assert that WLM response has hit





    Examples:
      | user  | file             |
      | admin | 586_wlm_test.txt |
