#mvn clean verify -Dcucumber.filter.tags="@54_LinkToAnotherCase" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"

@Wlm
@WlmAlerts
@WlmTf
@55_UnlinkFromACase
@TESTAUTOAI-663

Feature: WLM - TF - 054 - Case - Link Case to Another Case

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Specified user can Remove Task from existing Case
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Cases"
    And I select the first not locked Case on All Cases Page
    And I navigate to "Entities" tab on Case Details Page
    And I navigate to "Related Cases" Tab in Entities Tab on Case Details Page
    And I link another Case to current Case in Related Cases tab on Case Details Page
    And I unlink first Entity on Case Details Page
    Then I assert that remembered Linked Case is not present on Case Details Page

    Examples:
      | user  |
      | admin |