#mvn clean verify -Dtags="@AXAGC-510" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@TestCaseId:TESTAUTOAI-469
@AXAGC-697

Feature: To check if privilege to unlink alert for CoE Supervisor is visible

  Background:
    Given I open NetReveal Environment

  @AXAGC-Smoke
  Scenario: To check if screen All Cases is visible for test to check visibility of Create Disclosure for AML Supervisor
    When I log into NetReveal as "test_aml_entity_alert_supervisor"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    Then I assert that the screen ID of the page contains: "EIM_Case_Search_1"
    And I log out

  Scenario: To check Create Disclosure (SAR) Case workflow for AML Entity Alert Supervisor
    When I log into NetReveal as "test_aml_entity_alert_supervisor"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    Then I assert that the screen ID of the page contains: "EIM_Case_Search_1 "
    When I provide and submit a search criteria on All Cases page:
      | field           | value               |
      | Date From       | 01/10/2009          |
      | Type/Sub-Type   | AML - Insurance     |
      | Active/Inactive | Active              |
      | Status          | Under Investigation |
    And I click on first not locked case id link on All Cases page
    Then I assert that the screen ID of the page contains: "INS_AML__iCaseDetails_v32"
    And I assert that status of the case is "Under Investigation" on Case Details page
    When I click on "Create Disclosure (SAR)" action button on Case Details page
    And I fill fields To and CC with example data to complete Create Email workflow
    And I click Send button on Create Email workflow
    Then I assert that the screen ID of the page contains: "INS_AML__iCaseDetails_v32"
    And I assert that status of the case is "Reported" on Case Details page
    When I click on Audit button on Case Details page
    Then I assert that the screen ID of the page contains: "EIM_Alert_AuditLog"
    When I provide and submit a search criteria on Case Audit Log page:
      | field                  | value      |
      | Performed Between From | 01/01/2000 |
    Then I assert that following keys and values are present in audit log entries on Case Audit Log page:
      | Performed By | Aml Supervisor_AT       |
      | Action       | Create Disclosure (SAR) |
      | From Status  | Under Investigation     |
      | To Status    | Reported                |
      | Reason       | Disclosure determined   |
    When I click on Case Details button on Case Details page
    And I go to tab with label "Case Management" on Case Details page
    Then I assert that case is assigned to "" on Case Details page
    And I log out