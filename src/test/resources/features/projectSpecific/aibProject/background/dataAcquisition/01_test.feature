#mvn clean verify -Dcucumber.filter.tags="@NetRevealAlertFromBatch" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Background
@NetReveal
@NetRevealSanity
@ManualTest

Feature: Test

  Scenario Outline: Test
    When I get and store the date of the last QA build from the DB
    And I get file "lastCustomersPutDate.txt" from SVN automationTestsWorkspace folder and put it locally in "CUSTOMERS" test files
    And I assert that WORLDCHECK WATCHLIST has already been imported after the last QA build
    And I get from DB and store "" alerts generated from remembered CUSTOMERS file after date from "" file located in "" test files directory
    And

    Examples:
      | user  |
      | admin |