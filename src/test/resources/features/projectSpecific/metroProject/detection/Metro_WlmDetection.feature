#mvn clean verify -Dcucumber.filter.tags="@RebuildEuListIndexes" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Background
@GenAI_AssistantTests

  # TODO:
  # Current status of work:
  # file: REST_MSG_WLM_Negative.txt returns expected results
  # file: REST_MSG_WLM_Positive_TODO.txt - for the time being is impossible to get particular checks, requires
  # further investigation

Feature: Create scenario based on passed documentation file

  Scenario Outline: Create scenario based on passed documentation file
    When I am changing customer id in xml message for incrementing one in file "<fileName>"
    When I send xml RT messages via REST API from file "<fileName>" and store Response Info
    And I get and store RT messages data from file "<fileName>"
    Then I assert that expected responses are equal to responses from message after sending WLM Subject message
    #When I get and store all "delta" WLM AlertCheckEntry Check Definition Ids from DB
    #When I get and store in "Delta Detection" local folder with name "WlmDeltaChecks.csv" all "delta" WLM AlertCheckEntry Conditions from DB
    #When I test genAI to operate on txt

    Examples:
      | fileName                       |
      | REST_MSG_WLM_Positive_TODO.txt |