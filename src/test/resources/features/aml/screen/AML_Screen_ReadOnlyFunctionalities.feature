@ignore
@REVIEW_ME
@all
@screen
@ignore
@P2
@ReadOnlyFunctionalities
Feature: [AML][P3] Screen - Check Read Only User

  Background:
    Given I open environment

  @DNBPLATMIG-34
  Scenario: Read Only Functionalities - Check if Narrative and External Comment fields are disabled for readonly user
    When I run test for following jira stories: "DNBPLATMIG-980"
    And I log into application by login: "admin" and password: "password"
    And I create new AML Case with narrativeCase: "Read Only Narrative text field", type: "AML - Suspicious Activity", organizationUnit: "Norway LC"
    And I store value in field: "CASE_NAME"
    And I hove over element with title: "Case Details"
    And I click on link with text: "External Comment"
    And I enter value: "External Comment" to text field: "DNB_EXTERNAL_COMMENT"
    And I click button with label: "Save"
    And I select Content tab in Assemble and View Case Information menu and go to: "Attached Files"
    And I click icon button with hint: "Attach File"
    And I enter value: "Test file" to text field: "DOCUMENT_NAME"
    And I click radio button with label: "External"
    And I click browse button with name: "DOCUMENT_URL" and upload file: "test.txt"
    And I click button with label: "Save"
    And I select menu option: "Logout" to call screen
    And I log into application by login: "test_aml_control" and password: "Password1"
#    And I select menu option: "Group Work->All Cases" to call screen
    And I go to Case with id: "[CASE_NAME]"
#    And I enter value: "[CASE_NAME]" to text field: "CASE_IDENTIFIER"
#    And I click button with label: "Search"
#    And I click on link in row: "1" in field "CASE_NAME" in section name: "Matching Cases"
    Then Field with name: "CASE_NARRATIVE" is disabled
    When I run test for following jira stories: "DNBPLATMIG-1024"
    And I hove over element with title: "Case Details"
    And I click element with label: "Narrative"
    Then Field with name: "CASE_NARRATIVE" is disabled
    And I hove over element with title: "Case Details"
    And I click on link with text: "External Comment"
    Then Field with name: "DNB_EXTERNAL_COMMENT" is disabled
    When I run test for following jira stories: "DNBPLATMIG-1032"
    And I select Content tab in Assemble and View Case Information menu and go to: "Attached Files"
    And I see value: "Permission denied" in field: "cell_DNB_AML_CaseAttachedFile_Delete" in row: "1" in section name: "Attached Files"
    And I select menu option: "Logout" to call screen
    Then I am on login page


  @DNBPLATMIG-1115
  Scenario: [AML][P2] User - Read access user able to link employee in Alert
    When I log into application by login: "admin" and password: "password"
    And I create new Alert with alertDescription: "test", type: "AML - Suspicious Activity", organizationUnit: "Norway LC", score: "99"
    And I select menu option: "Logout" to call screen
    And I log into application by login: "test_aml_control" and password: "Password1"
    And I go to Alert with id: "[ALERT_IDENTIFIER]"
    And I select Subjects tab in Assemble and View Case Information menu and go to: "Employees"
    And I see html attribute: disabledButton in button with label: "<string>"
    And I do not see icon button with hint: "Link Employee"
    And I select menu option: "Logout" to call screen
    Then I am on login page

