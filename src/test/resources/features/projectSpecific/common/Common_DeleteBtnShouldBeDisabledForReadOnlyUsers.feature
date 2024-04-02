@all
@common
@P2
@Common_DeleteBtnShouldBeDisabled

Feature: [Case][P2] [DNBPLATMIG-1645] Delete button should be disabled for read-only users inside attached files

  Background:
    Given I open environment

  @DNBPLATMIG-1645
  Scenario Outline: Checking if permission is denied for Attached Files
    When I log into application by login: "<user>" and password: "Password1"
    And I change user: "<user>" settings if there is force change password screen
    And I select menu option: "Group Work->All Cases" to call screen
    And I search for stored Case ID on All Cases Page
    And I wait for end of the processing
    And I click on first link in field "CASE_NAME" in section name: "Matching Cases"
    And I select tab: "Attached files" in Assemble and View Case Information menu
    Then I see value: "Permission denied" in field: " UNLINK_IMG_SRC" in the table
    And I logout from application

    Examples:
      | user                         |
      | test_nor_oddcasereadonly     |
      | test_non_nor_cddcasereadonly |
      | wlm_case_read_only           |