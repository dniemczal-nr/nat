#mvn clean verify -Dcucumber.filter.tags="@CreateExpectedDirectoriesInSvn" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@ZurichBackground
@CreateExpectedLocalAndSvnDirectories

Feature: Create local and SVN directories that are essential for the proper functioning of the Test Set if they do not already exist

  Scenario Outline: Create local and SVN directories if they do not exist
    When I create new directory with "automationTestsWorkspace" as name in SVN "Test Data" folder if it does not exist
    And I create new directory with "environment_name" as name in SVN "Automation Tests Workspace" folder if it does not exist
    And I create new directory with "rtAlertsHistory" as name in SVN "Automation Tests Environment Workspace" folder if it does not exist
    And I create new directory with "errorsScreenshots" as name in SVN "Automation Tests Environment Workspace" folder if it does not exist
    #And I delete "screenshots" file or folder from SVN "Automation Tests Environment Workspace" folder
    And I create new directory with "batchAlertsHistory" as name in SVN "Automation Tests Environment Workspace" folder if it does not exist
    And I create new directory with "batchwatchAlertsHistory" as name in SVN "Automation Tests Environment Workspace" folder if it does not exist
    And I create new "environment_name" directory in "Environment Dependent Data" test files directory if it does not exist
    And I create new "rtAlertsHistory" directory in "Environment" test files directory if it does not exist
    #And I create test file ".gitignore" with content "<content>" in "RT Alerts History" test files directory
    And I create new "errorsScreenshots" directory in "Environment" test files directory if it does not exist
    And I create new "batchwatchAlertsHistory" directory in "Environment" test files directory if it does not exist
    And I create new "watchlist" directory in "Environment" test files directory if it does not exist
    And I create new "watchlist/worldcheck" directory in "Environment" test files directory if it does not exist
    And I create new "watchlist/testDataAcquisition" directory in "Environment" test files directory if it does not exist
    And I create new "watchlist/testDataAcquisition/TRANSACTIONS" directory in "Environment" test files directory if it does not exist
    And I create new "watchlist/testDataAcquisition/CUSTOMERS" directory in "Environment" test files directory if it does not exist
    And I create new "watchlist/testDataAcquisition/batchwatch" directory in "Environment" test files directory if it does not exist
    And I create new "watchlist/testDataAcquisition/batchwatch/CUSTOMERS" directory in "Environment" test files directory if it does not exist

    Examples:
      | content                                                                  |
      | # Ignore everything in this directory*\\n# Except this file\n!.gitignore |