#mvn clean verify -Dcucumber.filter.tags="@RebuildEuListIndexes" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Background
@GenAI_CreateCaseActionFeature

Feature: Create scenario based on passed documentation file

  Scenario Outline: Create scenario based on passed documentation file
    When I test genAI

    Examples:
      | user  |
      | admin |