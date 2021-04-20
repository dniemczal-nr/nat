#mvn clean verify -Dcucumber.filter.tags="@AML_ALERT_WORKFLOW_ACTION_21_WITH_PERMISSION" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@NetReveal
@NetRevealNonSanity
@NetRevealSantander
@NetRevealSantanderAlerts
@P3
@AML_ALERT_WORKFLOW_ACTION_21

Feature: Change Alert Status - Link To Current Case MA - Workflow 22

  Background:
    Given I open NetReveal Environment

  @AML_ALERT_WORKFLOW_ACTION_21_WITH_PERMISSION
  @ignore
  Scenario Outline: Checking if Alert move from Related to Current Alerts tab after Link to Current Case Mass Action for user with permissions
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I select the first available case on All Cases Page
    And I navigate to Related Alerts tab on Case Details Page
    And I am searching for all alerts in status "To be Escalated to Case" using subsearcher on Case Details Page
    And I select the first available alert on Case Details Page
    And I am getting Alert ID from main content on Alert Details Page
    And I click back button on Alert Details Page
    And I select first alert and choose icon link Alert to current Case (Mass Action) in Related Alerts tab on Case Detail Page
    And I enter the comment on Action Comment Section on Case Details Page
    And I navigate to Current Alerts tab on Case Details Page
    Then I assert that specific Alert is in Current Alerts tab on Case Details Page

    Examples:
      | user            |
      | admin           |
      | isp aml officer |
      | isp aml analyst |


  @AML_ALERT_WORKFLOW_ACTION_21_WITHOUT_PERMISSION
  Scenario Outline: Checking if Alert move from Related to Current Alerts tab after Link to Current Case Mass Action for user without permissions
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I select the first available case on All Cases Page
    And I navigate to Related Alerts tab on Case Details Page
    Then I assert that icon "link Alert to current Case" is not displayed on Case Details Page

    Examples:
      | user                        |
      | isp governance audit        |
      | isp governance2             |
      | isp delegate                |
      | isp reviewer                |
      | isp quality assurance       |
      | isp quality assurance local |


  @AML_ALERT_WORKFLOW_ACTION_21_WITHOUT_PERMISSION_BUSINESS_GROUP
  Scenario Outline: Checking if Alert move from Related to Current Alerts tab after Link to Current Case Mass Action for user without permissions - business group
    When I log into NetReveal as "<user>" - ISP
    And I am on Main Menu
    Then I am not able to access all cases as business group accessed from a Home Page

    Examples:
      | user                           |
      | assistant relationship manager |
      | isp relationship manager       |
      | isp general manager            |