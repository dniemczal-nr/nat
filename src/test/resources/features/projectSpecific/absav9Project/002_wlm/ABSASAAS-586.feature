#mvn clean verify -Dcucumber.filter.tags="@mk_testing" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@mk_testing
@regression_test
#@tz_testing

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




    Examples:
      | user  |
      | admin |
