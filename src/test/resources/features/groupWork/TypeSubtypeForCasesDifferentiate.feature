#mvn clean verify -Dtags="@TESTAUTOAI-349" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@ReportedDefects
@AXAGC-1511
@AXAGC-1588

Feature: Type/subType for cases not differentiate between Sanction and PEP

  Background:
    Given I open NetReveal Environment

  Scenario: As a CoE Investigator - Type/subType for cases not differentiate between Sanction and PEP
    When I log into NetReveal as "test_coe_investigator"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    Then I assert that the screen ID of the page contains: "EIM_Case_Search_1"
    When I click button with label Create New Case on All Cases page
    Then I assert that the screen ID of the page contains: "EIM__CreateCaseStep1"
    When I provide data and execute Create New Case workflow:
      | field             | value                                    |
      | Name              | Case for AXAGC-1511                      |
      | Description       | Case created by AT for ticket AXAGC-1511 |
      | Type/Sub-Type     | Sanctions & PEP                          |
      | Organization Unit | ES                                       |
      | Risk              | Low                                      |
      | Case Reason       | Further Investigation on Case            |
      | Due Date          | 01/01/2025                               |
    Then I assert that workflow action is completed successfully on Case Details page
    When I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    Then I assert that the screen ID of the page contains: "EIM_Case_Search_1"
    When I click on first not locked case id link on All Cases page
    Then I assert that the "AlertSourceSystem" field option is visible on Case Details Page
    And I assert that the "TypeSubType" field option is visible on Case Details Page
    And I assert that the value of Type field option is correct on Case Details Page
    And I log out