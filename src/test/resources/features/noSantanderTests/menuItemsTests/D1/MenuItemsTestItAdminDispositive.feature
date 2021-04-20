#mvn clean verify -Dcucumber.filter.tags="@Dispositive" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetReveal
@NetRevealNonSanity
@NetRevealSantander
@NetRevealSantanderBasePlatform
@NetRevealSantanderMenuItems
@NetRevealSantanderMenuItemsD1
@Dispositive

Feature: NetReveal Menu Items test for IT Admin Dispositive

  Background:
    Given I open NetReveal Environment

  Scenario Outline: A test for asserting that all of the menu items are displayed correctly
    When I log into NetReveal as "it administrator dispositive" - ISP
    When I am on Main Menu
    And I open menu item: "<page>"
    Then I assert that the title of the page contains: "<title>"

    Examples:
      | page                                                 | title                          |
      | Services Manager->Error Log                          | Services Manager Error Log     |
      | Services Manager->Acquisition Progress               | Acquisition Progress           |
      | Services Manager->Acquisition Results                | Check Alerts after acquisition |
      | Administration->Batch Process Monitor                | Batch Process Monitor          |
      | Administration->Auditing->Audit Log Search           | Audit Log Search               |
      | Administration->Auditing->Audit Configuration        | Audit Configuration            |
      | Administration->Auditing->Permission Analysis        | Permission Analysis            |
      | Administration->Auditing->Role Analysis              | Role Analysis                  |
      | Administration->Session Management->Active Sessions  | Active Sessions                |
      | Administration->Maintenance->Account Statuses        | Account Statuses               |
      | Administration->Maintenance->Product Source Types    | Product Source Types           |
      | Administration->Maintenance->Branches                | Branches                       |
      | Administration->Maintenance->Countries               | Countries                      |
      | Administration->Maintenance->Currencies              | Currencies                     |
      | Administration->Maintenance->Customer Statuses       | Customer Statuses              |
      | Administration->Maintenance->Customer Types          | Customer Types                 |
      | Administration->Maintenance->Lookup List             | Lookup Types                   |
      | Administration->Maintenance->Lookup Range List       | Lookup Range Types             |
      | Administration->Maintenance->Transaction Types       | Transaction Types              |
      | Administration->Operations->System Metrics           | System Metrics                 |
      | Administration->Operations->Server States            | Server States                  |
      | Administration->Operations->Database Release History | Database Release History       |
      | Administration->Operations->Login Notices            | Login Notices                  |