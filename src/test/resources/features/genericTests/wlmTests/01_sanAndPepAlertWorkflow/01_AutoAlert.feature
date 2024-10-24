#mvn clean verify -Dcucumber.filter.tags="@01_AutoAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@OOTB_WLM
@WlmAlerts
@WlmSanAndPep
@WlmSanAndPepAlerts
@01_AutoAlert
@TESTAUTOAI-603

Feature: WLM - S&P - 001 - Alert - Generate an Alert from data provided by BatchBridge Data Acquisition

  Background:
    Given I open NetReveal Environment
    And I set connection with 1 BATCH server
    And I set SFTP Channel connection with connected REMOTE server

  Scenario Outline: Check if New Alert is generated from data provided by BatchBridge Data Acquisition
    When I check & store CURRENTDAY date in NetReveal DB
#    And I put remembered CURRENTDAY in endofday file on BATCH server
    And I create EntityType <entityType> random test file with date on CURRENTDAY and store its name
#    And I remove EntityType <entityType> file with the same name as the newly created one from Acquisition Done folder if exists
    And I put new created EntityType <entityType> test file into a waiting folder
#    And I wait 90 seconds for new created EntityType <entityType> test file in Acquisition Done folder
#    And I get & store "CustomerSourceRefId" column value from row 1 from new created test file with EntityType <entityType>
    And I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I search for an Alert related with stored "CustomerSourceRefId" value in 30 attempts
    Then I assert that the alert has "New" status
    And I remove new created EntityType <entityType> test file

    Examples:
      | user  | entityType |
      | admin | CUSTOMER   |