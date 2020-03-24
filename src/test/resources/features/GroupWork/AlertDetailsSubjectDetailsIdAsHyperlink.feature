#mvn clean verify -Dtags="@AXAGC-920" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.247
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@AXAGC-920" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.227.7.247

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2
@TestCaseId:TESTAUTOAI-411
@AXAGC-920

Feature: Checks if value for field Subject ID in alert details has hyperlink to customer

  Background:
    Given I open NetReveal Environment

    Scenario: Checks if value for field Subject ID in alert details has hyperlink to customer
      When I log into NetReveal as "admin"
      And I am on Main Menu
      And I open menu item: "Group Work->All Alerts"
      And I provide and submit a search criteria on All Alerts page:
        | field         | value           |
        | Date From     | 01/10/2009      |
        | Type/Sub-Type | AML - Insurance |
      And I click on first alert id link on All Alerts page
      Then I assert that field Subject ID has hyperlink as value on Alert Details page
      When I click on Subject ID hyperlink on Alert Details page
      Then I assert that the screen ID of the page contains: "CustomerSummary"
      When I am on Home Page
      And I am logging out