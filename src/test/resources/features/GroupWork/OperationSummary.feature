#mvn clean verify -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2

Feature: Tests changes on the Alert Details screen - operation summary

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu

  @TESTAUTOAI-301
  @AXAGC-187
  Scenario:
    When I open menu item: "Group Work->All Alerts"
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    And I am providing and submitting a search criteria on All Alerts:
      | field         | value           |
      | Date From     | 01/10/2009      |
      | Type/Sub-Type | AML - Insurance |
    And I go to details of alert from first row on All Alerts page
    Then I assert that the screen ID of the page contains: "INS__iAlertDetails_SM_v45"
    When I click on first operation ID link on Alert Details page
    Then I assert that the screen ID of the page contains: "INS__iOperationSummaryDetails"
    And I assert that drop down contains option with text on Operation Summary page
      | drop down name   | drop down option |
      | Create New Case  | AML - Insurance  |
      | Create New Alert | AML - Insurance  |
    #And I assert that drop down "Create New Alert" contains link with text "AML - Insurance" on Operation Summary page
#    And I assert that drop down does not contain option with text
#      | drop down name             | drop down option |
#      | Go back to Alert->Subjects | Counterparties   |
#      | Go back to Alert->Entities | Cards            |
#      | Go back to Alert->Entities | Accounts         |
#      | Go back to Alert->Entities | Transactions     |
#      | Go back to Alert->Entities | CB Transactions  |
#
