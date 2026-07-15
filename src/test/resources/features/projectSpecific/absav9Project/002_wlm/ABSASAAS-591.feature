#mvn clean verify -Dcucumber.filter.tags="@mk_testing" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

#@mk_testing

Feature: NetReveal login permission procedure tests per user

  Background:
    Given I open NetReveal Environment

  Scenario Outline: NetReveal login and logout test for user: "<user>"
    When I log into NetReveal as "<user>"
    Then I assert that Home header is available
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Lists->Standard Lists"
    And I click link with title: "ABSA Private List"

    # Checking List Details
    And I assert that I see value "ABSA Private List" next to label "List Name"
    And I assert that I see value "ABSA Private Lists used for S&P screening" next to label "List Description"
    And I assert that I see value "Generic List" next to label "List Type"
    And I assert that I see value "UNIQUE_KEY" next to label "Finger Print Method"
    And I assert that I see value "" next to label "DB Source Name"
    And I assert that I see value "Memory" next to label "Index Storage Type"
    And I assert that I see value "WLM" next to label "Domain"
    And I assert that I see value "" next to label "Table Name"
    And I assert that I see value "Shared" next to label "Organization"

    # Checking List Filters
    And I get table with name "sys_wlm_section_ListFilters_listTable" and store in TABLE_CONTENT
    Then I extract and verify the presence of values in the table
      | field       | value                      |
      | Filter Name | ABSA List                  |
      | Filter Name | ABSA List ASUK delta       |
      | Filter Name | ABSA List BW delta         |
      | Filter Name | ABSA List DXB delta        |
      | Filter Name | ABSA List GH delta         |
      | Filter Name | ABSA List KE delta         |
      | Filter Name | ABSA List MU delta         |
      | Filter Name | ABSA List MZ delta         |
      | Filter Name | ABSA List SC delta         |
      | Filter Name | ABSA List TZ_ABT delta     |
      | Filter Name | ABSA List TZ_NBC delta     |
      | Filter Name | ABSA List UG delta         |
      | Filter Name | ABSA List ZA_G delta       |
      | Filter Name | ABSA List ZA_W delta       |
      | Filter Name | ABSA List ZM delta         |
      | Filter Name | ABSA MU List MU delta      |
      | Filter Name | ABSA PEP List              |
      | Filter Name | ABSA PEP List ASUK Delta   |
      | Filter Name | ABSA PEP List BW Delta     |
      | Filter Name | ABSA PEP List DXB Delta    |
      | Filter Name | ABSA PEP List GH Delta     |
      | Filter Name | ABSA PEP List KE Delta     |
      | Filter Name | ABSA PEP List MU Delta     |
      | Filter Name | ABSA PEP List MZ Delta     |
      | Filter Name | ABSA PEP List SC Delta     |
      | Filter Name | ABSA PEP List TZ_ABT Delta |
      | Filter Name | ABSA PEP List TZ_NBC Delta |
      | Filter Name | ABSA PEP List UG Delta     |
      | Filter Name | ABSA PEP List ZA_G Delta   |
      | Filter Name | ABSA PEP List ZA_W Delta   |
      | Filter Name | ABSA PEP List ZM Delta     |
      | Filter Name | ABSA ZA List               |
      | Filter Name | ABSA ZA List ASUK Delta    |
      | Filter Name | ABSA ZA List DXB Delta     |
      | Filter Name | ABSA ZA List MU Delta      |
      | Filter Name | ABSA ZA List ZA_G Delta    |
      | Filter Name | ABSA ZA List ZA_W Delta    |
      | Filter Name | ABSA MU List               |

    Examples:
      | user  |
      | admin |