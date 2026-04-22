#mvn clean verify -Dcucumber.filter.tags=@REYL_SMOKE_01 -Dbrowser=chrome -Dapplication.environment=QA3 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@REYL_SMOKE
@REYL_SMOKE_01

Feature: 01 Smoke - 01 - Application status check

  Scenario Outline: Checking the status of "<applicationHost>"
    When I open connection with the "<host>" and send the "<command>"
    Then I assert that the response "<contains>" the expected result

    Examples:
      | host  | contains                 | command                                   |
      | UI1   | Active: active (running) | sudo systemctl status $UI_SERVICE_NAME    |
      | UI2   | Active: active (running) | sudo systemctl status $UI_SERVICE_NAME    |
      | RT1   | Active: active (running) | sudo systemctl status $RT_SERVICE_NAME    |
      | RT2   | Active: active (running) | sudo systemctl status $RT_SERVICE_NAME    |
      | BATCH | Active: active (running) | sudo systemctl status $BATCH_SERVICE_NAME |
