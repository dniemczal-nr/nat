#mvn clean verify -Dcucumber.filter.tags="@NetRevealCustomerAccountTransactionBatchAcquisition" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Allianz_Background
@Allianz_SetPrerequisitesForAmlDetection

Feature: Check if SMBD detection process started for current ENDOFDAY date

  Scenario Outline: Check if SMBD detection process started for current ENDOFDAY date
    Given I set connection with SMBD server
    And I set SFTP Channel connection with connected REMOTE server
    And I create new directory with "automationTestsWorkspace" as name in SVN "Test Data" folder if it does not exist
    And I create new directory with "environment_name" as name in SVN "Automation Tests Workspace" folder if it does not exist
    And I get file "processing-config.xml" from "SMBD Config" REMOTE server directory and save it in local "Insurance AML Detection" test files directory
    And I replace "<target1>" with "<destination1>" in file "processing-config.xml" from local "Insurance AML Detection" test files directory
    And I replace "<target2>" with "<destination2>" in file "processing-config.xml" from local "Insurance AML Detection" test files directory

    When I put file "processing-config.xml" from "Insurance AML Detection" local test files into "SMBD Config" remote server folder

    And I disconnect from REMOTE server

    Examples:

      | target1                                                 | destination1                                               | target2                                                                                                           | destination2                                                                                                        |
      | <process name=\"AMLINS_Processing\" domain=\"AML_INS\"> | <!--process name=\"AMLINS_Processing\" domain=\"AML_INS\"> | apply name=\"AlertFeedback_profiling\"/>\n                </service>\n            </services>\n        </process> | apply name=\"AlertFeedback_profiling\"/>\n                </service>\n            </services>\n        </process--> |
