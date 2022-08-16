#mvn clean verify -Dcucumber.filter.tags="@01_AutoAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@Wlm
@WlmAlerts
@01_AutoAlert
@TESTAUTOAI-603

Feature: WLM - 01 - Alert - Generate an Alert by BatchBridge Data Acquisition

  Background:
    Given I open NetReveal Environment
    And I set connection with BATCH server
    And I set SFTP Channel connection with BATCH server

  Scenario Outline: Check if New Alert is generated

    When I remove test file "<fileName>" from Acquisition Done folder if exists
    And I put test file "<fileName>" with Entity Type <entityType> into a waiting folder
    And I wait 30 seconds for a test file "<fileName>" in Acquisition Done folder
    And I get & store "CustomerSourceRefId" column value from a test file "<fileName>" with EntityType <entityType>
    And I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I search for an Alert related with stored "CustomerSourceRefId" value in 20 attempts
    Then I assert that the alert has "<status>" status

    Examples:
      | user  | fileName               | entityType |status|
      | admin | CUSTOMERS_20160122.txt | CUSTOMER   |New   |



