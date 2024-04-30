@all
@common
@P2
@Common_DeleteBtnShouldBeDisabled

Feature: [Case][P2] [DNBPLATMIG-1645] Delete button should be disabled for read-only users inside attached files

  Background:
    Given I open environment

  @DNBPLATMIG-1645
  Scenario Outline: Checking if permission is denied for Attached Files
    When I log into application by login: "admin" and password: "password"
    When I go to Case with alternate identifier: "<altID>"
    And I select tab: "Attached files" in Assemble and View Case Information menu
    And I attach document with internal selection on Case Details Page

    Examples:
      | altID           |
      | DNBPLATMIG-1645 |

  @DNBPLATMIG-1645
  Scenario Outline: Checking if permission is denied for Attached Files
    When I log into application by login: "<user>" and password: "Password1"
    And I change user: "<user>" settings if there is force change password screen
    And I go to Case with alternate identifier: "<altID>"
    And I select tab: "Attached files" in Assemble and View Case Information menu
    Then I see value: "Permission denied" in field: " UNLINK_IMG_SRC" in the table
    And I logout from application

    Examples:
      | user                         | altID           |
      | test_nor_oddcasereadonly     | DNBPLATMIG-1645 |
      | test_non_nor_cddcasereadonly | DNBPLATMIG-1645 |
      | wlm_case_read_only           | DNBPLATMIG-1645 |