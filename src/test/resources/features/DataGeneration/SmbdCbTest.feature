#mvn clean verify -Dcucumber.filter.tags="@CB" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver87.exe"

@SMBD
@CB

Feature: Generate Transactions

  Scenario: Download excel file from Projectshare
    When I open Projectshare
    Then I open "01_ENIF D1->E.BE.000430 London Implementation->08 - Test cases and test data->ISP_AML_CB_SCENARIOS_TestData->Foreign Branches->CB_TestCases_ISP_2.9" Projectshare folder
    And I download Projectshare "CB" file into "TestFiles\DataAquisition\temp\CB"

  @api
  Scenario: Generate CB Transactions
    When I generate input files for CB transactions
    Then I put generated files into BatchBridge waiting folder
    And I put generated files into Hortonworks
    And Wait for files to be processed
    And I run detection and processing for all generated files
    And I check detection using SQL
