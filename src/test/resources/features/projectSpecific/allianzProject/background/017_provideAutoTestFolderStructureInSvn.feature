#mvn clean verify -Dcucumber.filter.tags="@NetRevealCustomerAccountTransactionBatchAcquisition" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Allianz_Background
@Allianz_ProvideAutoTestFolderStructureInSvn

Feature: Provide AutoTest Folder Structure In SVN

  Scenario: Provide AutoTest Folder Structure In SVN
    When I create new directory with "automationTestsWorkspace" as name in SVN "Test Data" folder if it does not exist
    And I create new directory with "environment_name" as name in SVN "Automation Tests Workspace" folder if it does not exist
    #And I create new directory with "batchAlertsHistory" as name in SVN "Automation Tests Environment Workspace" folder if it does not exist
    #And I create new directory with "batchwatchAlertsHistory" as name in SVN "Automation Tests Environment Workspace" folder if it does not exist
    #And I create new directory with "errorsScreenshots" as name in SVN "Automation Tests Environment Workspace" folder if it does not exist
    #And I create new directory with "rtAlertsHistory" as name in SVN "Automation Tests Environment Workspace" folder if it does not exist

    #And I create test file "lastBatchwatchCustomersPutDate.txt" with content "1999-09-09 00:00" in "Temporary data" test files directory
    And I create test file "lastCustomersPutDate.txt" with content "1999-09-09 00:00" in "Temporary data" test files directory
    #And I create test file "lastImportedDeltaWorldcheckListName.txt" with content "" in "Temporary data" test files directory
    #And I create test file "lastSetCronScheduleDatetime.txt" with content "1999-09-09 00:00" in "Temporary data" test files directory
    #And I create test file "subjectsIdsAlreadyEnteredByBatch.txt" with content "" in "Temporary data" test files directory

    #And I put file "lastBatchwatchCustomersPutDate.txt" from "Temporary data" local test files to SVN "Automation Tests Environment Workspace" folder if it does not exist there
    And I put file "lastCustomersPutDate.txt" from "Temporary data" local test files to SVN "Automation Tests Environment Workspace" folder if it does not exist there
    #And I put file "lastImportedDeltaWorldcheckListName.txt" from "Temporary data" local test files to SVN "Automation Tests Environment Workspace" folder if it does not exist there
    #And I put file "lastSetCronScheduleDatetime.txt" from "Temporary data" local test files to SVN "Automation Tests Environment Workspace" folder if it does not exist there
    #And I put file "subjectsIdsAlreadyEnteredByBatch.txt" from "Temporary data" local test files to SVN "Automation Tests Environment Workspace" folder if it does not exist there