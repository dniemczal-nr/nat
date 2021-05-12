@ignore
@REVIEW_ME
@wlm
@P2
@ScreenAlertDetailCommentBox
Feature: [WLM][P2] Screen - Comment Box not cleared after match change

  Background:
    Given I open environment

  @DNBPLATMIG-159
  Scenario:  Comment Box not cleared after match change
    When I log into application by login: "admin" and password: "password"
    And I go to alert details related to message "AT#T#2019#COMMENT_BOX#MATCHCHECK_01" and store alert ID in ALERT_IDENTIFIER
    And I enter value: "AT Sample Text" to text field: "workflowAuditComment"
    And I click on link in row: "1" in field "MATCH_ROW_ID" in section name: "All Matches"
    And I see value: "AT Sample Text" in text field: "workflowAuditComment"
    And I click on link in row: "2" in field "MATCH_ROW_ID" in section name: "All Matches"
    And I see value: "AT Sample Text" in text field: "workflowAuditComment"
    And I select menu option: "Logout" to call screen
    And I am on login page