#mvn clean verify -Dcucumber.filter.tags="@RebuildEuListIndexes" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Background
@GenAI_AssistantTests

Feature: Create scenario based on passed documentation file

  Scenario Outline: Create scenario based on passed documentation file
    When I get and store all "delta" WLM AlertCheckEntry Check Definition Ids from DB
    When I get and store in "Delta Detection" local folder with name "WlmDeltaChecks.csv" all "delta" WLM AlertCheckEntry Conditions from DB
    When I test genAI to generate Case Workflow auto test scenarios from chapter 2.4

    Examples:
      | user  |
      | admin |