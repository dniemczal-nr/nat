#mvn clean verify -Dcucumber.filter.tags="@DS" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver87.exe"

@SMBD
@DS

Feature: Generate Transactions

  Scenario: Download excel file from Projectshare
    When I open Projectshare
    Then I open "01_ENIF D1->E.BE.000430 London Implementation->08 - Test cases and test data->ISP_AML_CB_SCENARIOS_TestData->Foreign Branches->CB_TestCases_ISP_3_0" Projectshare folder
    And I download Projectshare "DS" file into "TestFiles\DataAquisition\temp\DS"

  @api
  Scenario: Generate DS Transactions
    When I generate input files for DS transactions
    Then I put generated DS files into BatchBridge waiting folder
    And I put generated files into Hortonworks DS
    And Wait for Ds files to be processed
    And I run detection and processing for all generated Ds files
    And I check Ds detection using SQL