#mvn clean verify -Dtags="@AXAGC-195" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2

Feature: E-mail notification workflow action

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "test_coe_investigator"
    And I am on Main Menu

  @AXAGC-195
  @TESTAUTOAI-286
  @FromAXAWithLove
  Scenario: Checking if e-mail notification workflow action is performed successfully
    When I open menu item: "Group Work->All Alerts"
    And I select "Insurance" view on All Alerts page
    When I provide and submit a search criteria on All Alerts page:
      | field         | value           |
      | Date From     | 01/10/2009      |
      | Type/Sub-Type | AML - Insurance |
    And I select check box for first "1" alerts in Matching Alerts section on All Alerts page
    And I click on Assign button on All Alerts page
    And I search and select user "admin lastname" on Assign Alert workflow
    And I enter a comment "test" and submit on Action Comment section
    And I enter email address "centos@localhost.ld" and send a test message on Assign Alert workflow
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    And I assert that workflow action is completed successfully on All Alerts page
    Then I am on Main Menu
    And I am logging out