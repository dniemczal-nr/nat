#mvn clean verify -Dcucumber.filter.tags="@provideAutoTestFolderStructureInSvn" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@provideAutoTestFolderStructureInSvn

Feature: Background - 01 - Provide AutoTest Folder Structure in SVN and locally

  Scenario: Provide AutoTest Folder Structure In SVN
    #When I create new directory with "automationTestsWorkspace" as name in SVN "Test Data" folder if it does not exist
    And I create new directory with "environment_name" as name in SVN "Automation Tests Workspace" folder if it does not exist
    And I create new directory with "batchAcquisition" as name in SVN "Automation Tests Environment Workspace" folder if it does not exist
    #And I create new directory with "batchwatchAlertsHistory" as name in SVN "Automation Tests Environment Workspace" folder if it does not exist
    #And I create new directory with "errorsScreenshots" as name in SVN "Automation Tests Environment Workspace" folder if it does not exist
    #And I create new directory with "rtAlertsHistory" as name in SVN "Automation Tests Environment Workspace" folder if it does not exist

    And I create test file "lastAccountsPutDate.txt" with content "1999-09-09 00:00" in "Temporary data" test files directory
    And I create test file "lastCustomerAccountLinksPutDate.txt" with content "1999-09-09 00:00" in "Temporary data" test files directory
    And I create test file "lastCustomersPutDate.txt" with content "1999-09-09 00:00" in "Temporary data" test files directory
    And I create test file "lastTransactionPutDate.txt" with content "1999-09-09 00:00" in "Temporary data" test files directory
    #And I create test file "subjectsIdsAlreadyEnteredByBatch.txt" with content "" in "Temporary data" test files directory
    #And I put file "lastBatchwatchCustomersPutDate.txt" from "Temporary data" local test files to SVN "Automation Tests Environment Workspace" folder if it does not exist there

    And I put file "CUSTOMERS_20160201.txt" from "CUSTOMERS" local test files to SVN "Batch Acquisition" folder if it does not exist there
    And I put file "ACCOUNTS_20160201.txt" from "ACCOUNTS" local test files to SVN "Batch Acquisition" folder if it does not exist there
    And I put file "CUSTOMER_ACCOUNT_LINK_20160201.txt" from "CUSTOMER_ACCOUNT_LINKS" local test files to SVN "Batch Acquisition" folder if it does not exist there
    And I put file "TRANSACTIONS_20160201.txt" from "TRANSACTIONS" local test files to SVN "Batch Acquisition" folder if it does not exist there
    And I put file "CUSTOMERS_11111111.txt" from "CUSTOMERS" local test files to SVN "Batch Acquisition" folder if it does not exist there
    And I put file "lastAccountsPutDate.txt" from "Temporary data" local test files to SVN "Batch Acquisition" folder if it does not exist there
    And I put file "lastCustomerAccountLinksPutDate.txt" from "Temporary data" local test files to SVN "Batch Acquisition" folder if it does not exist there
    And I put file "lastCustomersPutDate.txt" from "Temporary data" local test files to SVN "Batch Acquisition" folder if it does not exist there
    And I put file "lastTransactionPutDate.txt" from "Temporary data" local test files to SVN "Batch Acquisition" folder if it does not exist there

    #And I put file "lastCatPutDate.txt" from "Temporary data" local test files to SVN "Batch Acquisition" folder if it does not exist there
    #And I delete "lastCustomersPutDate.txt" file or folder from SVN "Automation Tests Environment Workspace" folder
    #And I delete "BatchAcquisition" file or folder from SVN "Automation Tests Environment Workspace" folder
    #And I put file "lastImportedDeltaWorldcheckListName.txt" from "Temporary data" local test files to SVN "Automation Tests Environment Workspace" folder if it does not exist there
    #And I put file "lastSetCronScheduleDatetime.txt" from "Temporary data" local test files to SVN "Automation Tests Environment Workspace" folder if it does not exist there
    #And I put file "subjectsIdsAlreadyEnteredByBatch.txt" from "Temporary data" local test files to SVN "Automation Tests Environment Workspace" folder if it does not exist there