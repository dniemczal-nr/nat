#mvn clean verify -Dcucumber.filter.tags="@NetRevealAlertFromBatch" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AIB_TestAmlAlertsExistCheck

Feature: Check generated AML alerts exist in DB

  Background:
    Given I set connection with UI server using proper method according to environment
    And I set SFTP Channel connection with connected REMOTE server
    And I get and store Client Version from UI server
    And I open NetReveal Environment
    And I log into NetReveal as "admin"
    Given I get and store in Scenario Container all currently NetReveal Version Details

  Scenario Outline: Check if AML alerts associated with file ""<customersFileName>" taken from SVN exist in DB
    When I get file "<customersFileName>" from SVN "Batch Acquisition" folder, put it locally in "CUSTOMERS" test files and store its name
    And I replace "" with "|" in file "<customersFileName>" from local "CUSTOMERS" test files directory
    And I get file "AML_lastCustomersPutDate.txt" from SVN "Batch Acquisition" folder and put it locally in "CUSTOMERS" test files
    And I get from DB and store AML alerts generated from remembered CUSTOMERS file after date from "AML_lastCustomersPutDate.txt" file located in "CUSTOMERS" test files directory
    Then I wait up to 1500 seconds for AML alerts to appear in the DB
    And I clear any alert data previously retrieved from the DB

    Examples:
      | customersFileName      |
      | CUSTOMERS_20160423.txt |