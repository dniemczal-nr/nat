#mvn clean verify -Dtags="@AXAGC-484" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.226
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-484" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@Dungeons&Dragons
@TestCaseId:TESTAUTOAI-446
@AXAGC-484

Feature: Unify Customer ID on insurance screens

  Background:
    Given I open NetReveal Environment

  Scenario: Unify Customer ID on Operations search screen
    When I log into NetReveal as "test_coe_investigator"
    And I am on Main Menu
    And I open menu item: "Back Office->Operations"
    Then I assert that the screen ID of the page contains: "INS_Operation_Search"
    When I search for customer that has operations using ref_id on Customers page
    Then I assert that in Search Results section there is at least one record found on Customers page
    And I log out