#mvn clean verify -Dtags="@AXAGC-1059" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-187" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@GoldenGoal
@AXAGC-1149

Feature: As a CDD Investigator I want not to see Transaction button on CDD Alert and tab on Case Details screens

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "test_cdd_investigator"
    And I am on Main Menu

  Scenario: As a CDD Investigator I want not to see Transaction button on CDD Alert screen
    When I open menu item: "My Work->Get Next Alert"
    Then I assert that the screen ID of the page contains: "AXAGC__iCDDAlertDetailsSM"
    And I assert that the title of the page contains: "CDD - Customer Acceptance Alert"
    And I assert that there is "Operations" button displayed
    And I assert that there is "Transactions" button not displayed
    And I log out

  Scenario: As a CDD Investigator I want not to see Transaction tab on Case Details screens
    When I open menu item: "Group Work->All Cases"
    And I provide and submit a search criteria on All Cases page:
      | field                | value      |
      | Created Between From | 01/02/2010 |
      | Case Identifier      | %1%        |
    And I click on first not locked case id link on All Cases page
    Then I assert that the screen ID of the page contains: "CDD__iCddCaseDetails_v41"
    And I assert that following tabs are not present on CDD Case Details page:
      | name of tab     |
      | Transactions    |
      | CB Transactions |
    And I log out