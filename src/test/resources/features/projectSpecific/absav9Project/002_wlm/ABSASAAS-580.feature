#mvn clean verify -Dcucumber.filter.tags="@mk_testing" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@mk_testing
@regression_test
@tz_testing

  #Before run the test make sure that the CTRP List contains data.

Feature: Testing ABSA CTRP List for org untis: ASUK, BW, DXB, GH, KE, MU, MZ

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Test ABSA CTRP List (ASUK, BW, DXB, GH, KE, MU, MZ)
    When I log into NetReveal as "<user>"
    Then I assert that Home header is available
    When I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Standard Lists"
    And I click link with title: "ABSA CTRP List"
    And I click link with title: "Subject ABSA CTRP Exclusion List"
    And I click link with title: "ABSA CTRP List"
              # Checking List Details
    Then I assert that I see value "ABSA CTRP List" next to label "List Name"
    And I assert that I see value "ABSA CTRP List" next to label "List Description"
    And I assert that I see value "Generic List" next to label "List Type"
    And I assert that I see value "SHA-256" next to label "Finger Print Method"
    And I assert that I see value "" next to label "DB Source Name"
    And I assert that I see value "Memory" next to label "Index Storage Type"
    And I assert that I see value "WLM" next to label "Domain"
    And I assert that I see value "" next to label "Table Name"
    And I assert that I see value "Shared" next to label "Organization"
    When I get table with name "sys_wlm_section_ListData_StdList_listTable" and store in TABLE_CONTENT
    Then I assert that section "List Data" has columns
      | Details                                |
      | NAME                                   |
      | CTRP                                   |
      | ACCENTED_ANGLICIZED                    |
      | COUNTRY                                |
      | LOOKUPCODE                             |
      | ID                                     |
      | UPLOAD_TIMESTAMP (yyyy/MM/dd HH:mm:ss) |
      | SFP_UPLOAD_TIMESTAMP                   |
      | Edit                                   |
      | Delete                                 |
    When I click button with label: "sys_wlm_section_ListData_StdListsys_wlm_button_EditColumns3"
    Then I assert that column "Column type" in table "sys_wlm_section_StdList_EditAllColumns_listTable" contains
      | Text                 |
      | Text                 |
      | Text                 |
      | Text                 |
      | Text                 |
      | Text                 |
      | Date                 |
      | Autonumbering (Text) |
    When I click button with label: "sys_wlm_section_StdList_EditAllColumnssys_wlm_button_BackToMainScreen1"
    And I get table with name "sys_wlm_section_ListFilters_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field              | value                             |
      | Filter Name        | ABSA_CTRP ASUK delta              |
      | Active             | Yes                               |
      | Filter Description | Filters delta CTRP Names for ASUK |
    And I extract and verify the presence of values in the table
      | field              | value                           |
      | Filter Name        | ABSA_CTRP BW delta              |
      | Active             | Yes                             |
      | Filter Description | Filters delta CTRP Names for BW |



    Examples:
      | user  | file             |
      | admin | 586_wlm_test.txt |
