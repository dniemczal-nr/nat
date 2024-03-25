@all
@screen
@P2
@POC_SystemErrorOnAppSearchBtn
Feature: [POC][P2][DNBPLATMIG-3154] Screen Common - System Error on application search button - button should be disabled across the entire application

  Background:
    Given I open environment

  @DNBPLATMIG-3154
  Scenario Outline: [AC S12] System Error on application search button - button should be disabled across the entire application
    When I log into application by login: "<user>" and password: "<password>"
    And I click icon button with hint: "p2-icon-search"
    And I enter value: "Exemplary text" to text field: "FTS_SEARCH_TEXT"
    And I press ENTER in field: "FTS_SEARCH_TEXT"
    Then I see page with title: "Search functionality disabled"
    And I logout from application

    Examples:
      | user  | password |
      | admin | password |