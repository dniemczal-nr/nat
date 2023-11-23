@all
#@common
@P1
@ignore
@ElasticSearch
Feature: [BACKEND][P1] - Elastic Search

  Background:
    Given I open environment

  @DNBPLATMIG-34
  Scenario Outline: A test of elastic search (FTS)
    When I log into application by login: "admin" and password: "password"
    And I search FTS for text: "<TEXT>"
    And I search value: "<ENTITY>" in field "cell_fts_searchResultEntityType" in section id "fts_searchResults" and store row number in ROW_NUMBER
    And I click on link in row: "[ROW_NUMBER]" in field "cell_fts_name" in section name: "Free Text Search Results"
    Then I see page with title: "<SCREEN_TITLE>"
    Examples:
      | TEXT        | ENTITY   | SCREEN_TITLE  |
      | 10001050000 | Customer | EIM: Customer |
