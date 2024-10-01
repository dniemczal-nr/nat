#mvn clean verify -Dcucumber.filter.tags="@ImportTestUsers" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@ZurichBackground
@waitForCustomersToAppearInDoneFolder

Feature: Wait for CUSTOMERS files to appear in Done Folder on Batch servers

  Scenario: Assert that just added CUSTOMERS files to be processed by Batch appeared in Done folder on Batch servers
    Given I set connection with 1 BATCH server
    And I set SFTP Channel connection with connected REMOTE server

    When I get and store CUSTOMERS file name for orgUnit "ARG" from SVN "Automation Tests Environment Workspace" folder
    And I get and store CUSTOMERS file name for orgUnit "CAN" from SVN "Automation Tests Environment Workspace" folder
    Then I assert that file "remembered:ARG" appeared in "DONE" remote server directory waiting up to 1200 seconds
    And I assert that file "remembered:CAN" appeared in "DONE" remote server directory waiting up to 1200 seconds

    Then I disconnect from REMOTE server

    Given I set connection with 2 BATCH server
    And I set SFTP Channel connection with connected REMOTE server
    When I get and store CUSTOMERS file name for orgUnit "ITA" from SVN "Automation Tests Environment Workspace" folder
    And I get and store CUSTOMERS file name for orgUnit "USA" from SVN "Automation Tests Environment Workspace" folder
    And I get and store CUSTOMERS file name for orgUnit "LUX" from SVN "Automation Tests Environment Workspace" folder
    Then I assert that file "remembered:ITA" appeared in "DONE" remote server directory waiting up to 1200 seconds
    And I assert that file "remembered:USA" appeared in "DONE" remote server directory waiting up to 1200 seconds
    And I assert that file "remembered:LUX" appeared in "DONE" remote server directory waiting up to 1200 seconds

    Then I disconnect from REMOTE server