#mvn clean verify -Dcucumber.filter.tags="@ImportTestUsers" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@ZurichBackground
@CreateExpectedDirectoriesInSvn

Feature: Create directories in SVN that are essential for the proper functioning of the Test Set if they do not already exist

  Scenario Outline: Create directories in SVN if they do not exist
    When I create new directory with "Automation Tests Workspace" as name in SVN "Test Data" folder if it does not exist
    And I create new directory with "environment_name" as name in SVN "Automation Tests Workspace" folder if it does not exist
    And I create new directory with "rtAlertsHistory" as name in SVN "Automation Tests Environment Workspace" folder if it does not exist
    And I create new directory with "screenshots" as name in SVN "Automation Tests Environment Workspace" folder if it does not exist
    And I create new directory with "batchAlertsHistory" as name in SVN "Automation Tests Environment Workspace" folder if it does not exist
    And I create new directory with "batchwatchAlertsHistory" as name in SVN "Automation Tests Environment Workspace" folder if it does not exist

    Examples:
      | user  |
      | admin |