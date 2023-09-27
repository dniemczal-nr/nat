#mvn clean verify -Dcucumber.filter.tags="@09appCheck" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@IspBfd
@IspSanity
@09appCheck

Feature: 09 Checking the statuses of applications

  Scenario Outline: Checking the status of "<applicationHost>"
    When I open connection with the "<applicationHost>" and send the "<command>"
    Then I assert that the response "<contains>" the expected result

    Examples:
      | applicationHost | contains                 | command                                             |
      | BATCH           | Active: active (running) | sudo systemctl status $NETREVEAL_BATCH_SERVICE_NAME |
      | BATCH           | Active: active (running) | sudo systemctl status $NETREVEAL_AGS_SERVICE_NAME   |
      | BATCH           | Active: active (running) | sudo systemctl status $NETREVEAL_IGS_SERVICE_NAME   |
      | UI              | Active: active (running) | sudo systemctl status $NETREVEAL_SERVICE_NAME       |
      | UI2             | Active: active (running) | sudo systemctl status $NETREVEAL_SERVICE_NAME       |
      | RT              | Active: active (running) | sudo systemctl status $NETREVEAL_SERVICE_NAME       |
      | RT2             | Active: active (running) | sudo systemctl status $NETREVEAL_SERVICE_NAME       |
      | RTDE            | Active: active (running) | sudo systemctl status $RTDE_ODD_SERVICE_NAME        |
      | RTDE            | Active: active (running) | sudo systemctl status $RTDE_OB_SERVICE_NAME         |
      | MQ              | Active: active (running) | sudo systemctl status $MQ_SERVICE_NAME              |




