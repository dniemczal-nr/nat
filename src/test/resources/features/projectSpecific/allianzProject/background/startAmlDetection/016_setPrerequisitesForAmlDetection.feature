#mvn clean verify -Dcucumber.filter.tags="@NetRevealCustomerAccountTransactionBatchAcquisition" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Allianz_Background
@Allianz_SetPrerequisitesForAmlDetection

Feature: Check if SMBD detection process started for current ENDOFDAY date

  Scenario Outline: Check if SMBD detection process started for current ENDOFDAY date
    Given I set connection with SMBD server
    And I set SFTP Channel connection with connected REMOTE server
    And I get file "processing-config.xml" from "SMBD Config" REMOTE server directory and save it in local "Insurance AML Detection" test files directory
    And I replace "<target1>" with "<destination1>" in file "processing-config.xml" from local "Insurance AML Detection" test files directory
    And I replace "<target2>" with "<destination2>" in file "processing-config.xml" from local "Insurance AML Detection" test files directory
    And I put file "processing-config.xml" from "Insurance AML Detection" local test files into "SMBD Config" remote server folder
    And I get file "run_smbd_AllianzGC.sh" from SVN "Run AML script" folder and put it locally in "Insurance AML Detection" test files
    And I get file "run_smbd_dates_AllianzGC.txt" from SVN "Run AML script" folder and put it locally in "Insurance AML Detection" test files
    And I put file "run_smbd_AllianzGC.sh" from "Insurance AML Detection" local test files into "SMBD Bin" remote server folder
    And I put file "run_smbd_dates_AllianzGC.txt" from "Insurance AML Detection" local test files into "SMBD Bin" remote server folder
    And I send ssh command: "cd /;cd ./opt/NetReveal_SMBD_1/bin;sudo chmod 777 ./run_smbd_AllianzGC.sh;sudo chmod 777 ./run_smbd_dates_AllianzGC.txt;nohup ./run_smbd_AllianzGC.sh > ../logs/$(date -d \"today\" +\"%Y.%m.%d.%H:%M\")_manualSMBD.log  2>&1" and store response as: "Run_AML_response"

    And I disconnect from REMOTE server

    Examples:

      | target1                                                 | destination1                                               | target2                                                                                                           | destination2                                                                                                        |
      | <process name=\"AMLINS_Processing\" domain=\"AML_INS\"> | <!--process name=\"AMLINS_Processing\" domain=\"AML_INS\"> | apply name=\"AlertFeedback_profiling\"/>\n                </service>\n            </services>\n        </process> | apply name=\"AlertFeedback_profiling\"/>\n                </service>\n            </services>\n        </process--> |
