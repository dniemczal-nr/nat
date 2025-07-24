#mvn clean verify -Dcucumber.filter.tags="@RebuildEuListIndexes" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Background
@GenAI_AssistantTests

Feature: Create scenario based on passed documentation file


  @test2
  Scenario Outline: Create scenario based on passed documentation file
    When I send xml RT messages via REST API from file "REST_MSG_WLM_DELTA_CHECKS_NEW_ForTesting.txt" and store Response Info
    And I get and store RT messages data from file "REST_MSG_WLM_DELTA_CHECKS_NEW_ForTesting.txt"
    Then I assert that expected responses are equal to responses from message after sending WLM Subject message
    #When I get and store all "delta" WLM AlertCheckEntry Check Definition Ids from DB
    #When I get and store in "Delta Detection" local folder with name "WlmDeltaChecks.csv" all "delta" WLM AlertCheckEntry Conditions from DB
    #When I test genAI to operate on txt

    Examples:
      | user  |
      | admin |