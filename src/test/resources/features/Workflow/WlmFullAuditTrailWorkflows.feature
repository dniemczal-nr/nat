#mvn clean verify -Dtags="@TESTAUTOAI-352" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@GoldenCode
@TESTAUTOAI-378
@AXAGC-618
@P2

Feature: The case management solution must keep a full audit trail of all investigation results and decisions

  Background:
    Given I open NetReveal Environment

  @ignore
  @todo
  Scenario: The case management solution must keep a full audit trail of all investigation results and decisions
    When I log into NetReveal as "test_coe_analyst"
    And I am on Main Menu
    And I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "WLM__BatchAlertDetails_Subject_EimInt_v47"
    When I click Close button on WLM Alert Details page
    Then I assert that workflow action is completed successfully on WLM Alert Details page
    And I assert that status of the alert is "Closed" on WLM Alert Details page
    And I assert that there are labels with below names on WLM Alert Details page:
      | Audit |
    When I click Audit button on WLM Alert Details Page
    Then I assert that the screen ID of the page contains: "WLM__AlertAuditLog_Batch"
    When I provide and submit a search criteria on Alert Audit Log page:
      | field                | value   |
      | Performed Between To | /Today/ |
    Then I assert that elements are displayed on list table on Alert Audit Log page:
    When I am on Main Menu
    And I am logging out