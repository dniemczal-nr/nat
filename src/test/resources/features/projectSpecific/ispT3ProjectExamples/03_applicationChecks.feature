#mvn clean verify -Dcucumber.filter.tags=@ISPT3_branch_FR_IMI_CIB_00_sanity_07 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@ISPT3_branch_FR_IMI_CIB_00_sanity
@ISPT3_branch_FR_IMI_CIB_00_sanity_07

Feature: 00 Sanity - 07 - Application status check

  Scenario Outline: Checking the status of "<applicationHost>"
    When I open connection with the "<applicationHost>" and send the "<command>"
    Then I assert that the response "<contains>" the expected result

    Examples:
      | applicationHost | contains                 | command                                                      |
      | UI              | Active: active (running) | sudo systemctl status $UI_SERVICE_NAME                       |
      | UI              | Active: active           | sudo systemctl status $FTS_SERVICE_NAME                      |
      | UI              | 200                      | curl -s -o /dev/null -w '%{http_code}' http://localhost:9200 |
      | UI2             | Active: active (running) | sudo systemctl status $UI_SERVICE_NAME                       |
      | UI2             | Active: active           | sudo systemctl status $FTS_SERVICE_NAME                      |
      | UI2             | 200                      | curl -s -o /dev/null -w '%{http_code}' http://localhost:9200 |
      | BATCH           | Active: active (running) | sudo systemctl status $BATCH_SERVICE_NAME                    |
      | BATCH           | Active: active (running) | sudo systemctl status $AGS_SERVICE_NAME                      |
      | BATCH           | Active: active (running) | sudo systemctl status $IGS_SERVICE_NAME                      |
      | RT              | Active: active (running) | sudo systemctl status $PROC_SERVICE_NAME                     |
      | RT              | Active: active (running) | sudo systemctl status $RT_SERVICE_NAME                       |
      | RT2             | Active: active (running) | sudo systemctl status $PROC_SERVICE_NAME                     |
      | RT2             | Active: active (running) | sudo systemctl status $RT_SERVICE_NAME                       |
      | MQ              | Active: active (running) | sudo systemctl status $MQ_SERVICE_NAME                       |
