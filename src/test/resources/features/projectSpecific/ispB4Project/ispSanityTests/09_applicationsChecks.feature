#mvn clean verify -Dcucumber.filter.tags="@09appCheck" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspBfd
@IspSanity
@09appCheck

Feature: 09 Checking the statuses of applications

  Scenario Outline: Checking the status of "<applicationHost>"
    When I open connection with the "<applicationHost>" and send the "<command>"
    Then I assert that the response "<contains>" the expected result

    Examples:
      | applicationHost | contains                 | command      |
      | BATCH           | Active: active (running) | ags_status   |
      | BATCH           | Active: active (running) | batch_status |
      | BATCH           | Active: active (running) | igs_status   |
      | UI              | Active: active (running) | nr_status    |
      | UI2             | Active: active (running) | nr_status    |
      | RT              | Active: active (running) | nr_status    |
      | RT2             | Active: active (running) | nr_status    |
      | RTDE            | Active: active (running) | ob_status    |
      | RTDE            | Active: active (running) | odd_status   |
      | MQ              | Active: active (running) | mq_status    |




