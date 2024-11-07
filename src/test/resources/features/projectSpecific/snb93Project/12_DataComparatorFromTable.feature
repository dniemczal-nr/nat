#clean verify -Dcucumber.filter.tags=@SNBFeature12 -Dbrowser=chrome -Dapplication.environment=snb_qa293 -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
@Background
@TestOnDemand102
@SNBFeature12
@screenshot

Feature: 12_DataComparatorFromTable

  Background:
    Given I open NetReveal Environment

  Scenario Outline: I compare data from Tables

    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Standard Lists"
    And I click link with title: "List Name: SSU Block List"
    And I wait here for: "2" seconds
    And I compare data from table and it contains
      | ssu_block_city           |
      | ssu_block_account_number |
      | ssu_block_country_name   |
      | ssu_block_customer_name  |
      | ssu_block_iban_number    |
      | ssu_block_id_number      |
      | ssu_block_nationality    |
      | ssu_block_passport       |
    And I click element by id: "sys_wlm_section_ListData_StdListsys_wlm_button_EditColumns3_spanicon"
    And I wait here for: "2" seconds
    And I compare data from table and it contains
      | SAMA REFERENCE NUMBER |
      | CUSTOMER NAME         |
      | ACCOUNT NUMBER        |
      | IBAN NUMBER           |
      | NATIONALITY           |
      | COUNTRY               |
      | ID/CR NUMBER          |
      | CIF NUMBER            |
      | PASSPORT NUMBER       |
      | TYPE OF BLOCK         |
      | AUDIT COMMENT         |
      | CORPORATE NAME        |
      | CITY                  |

    Examples:

      | user  |
      | admin |