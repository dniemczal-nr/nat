#mvn clean verify -Dcucumber.filter.tags="@01_AutoAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@Wlm
@WlmAlerts
@01_AutoAlert
@TESTAUTOAI-603

Feature: WLM - 01 - Alert - Generate an Alert by BatchBridge Data Acquisition

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if New Alert is generated
    When I connect to BATCH server & put a test file "<fileName>" from TestFiles path "<path>" into a waiting folder
    And I log into NetReveal as "<user>"
    
    Examples:
      | user  | fileName      | path                            |
      | admin | TEST12345.TXT | /Watchlist/TestDataAcquisition/ |



