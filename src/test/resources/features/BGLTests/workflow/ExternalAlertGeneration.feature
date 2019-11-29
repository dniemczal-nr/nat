#mvn clean verify -Dtags="@ExternalAlertGeneration" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@ExternalAlertGeneration
@BGL
@BGLN
@EBE000407-176
  #todo: lw0: later or cancel
@ignore

Feature: External Alert Generation
  Description: Test for generation of external alerts through Batch process

  Scenario: External Alerts generation - Batch bridge - file CORRECT
    Given Prepare external alerts data file - file correct: "yes"
    When I start generation of external alerts
    And I wait for files to be processed
    Then I assert that files were properly processed - file correct: "yes"

  Scenario: External Alerts generation - Batch bridge - file INCORRECT
    Given Prepare external alerts data file - file correct: "no"
    When I start generation of external alerts
    And I wait for files to be processed
    Then I assert that files were properly processed - file correct: "no"

  Scenario: External Alerts generation - App-side visibility
    Given Prepare external alerts data file - file correct: "yes"
    When I start generation of external alerts
    And I wait for files to be processed
    Then I assert that files were properly processed - file correct: "yes"
    When I open NetReveal Environment
    And I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for an alert with ID on all alerts page
    Then I select searched alert on All Alerts Page

  # todo: lw0: test in developmnet
  # todo: lw0: app side cehcks?