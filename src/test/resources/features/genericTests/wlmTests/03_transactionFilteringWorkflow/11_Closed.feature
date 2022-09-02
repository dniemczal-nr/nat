##mvn clean verify -Dcucumber.filter.tags="@11_Closed" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dwebdriver.chrome.driver="C:/WebDrivers/chromedriver89.exe"
#
#@WlmSa
#@WlmSaAlerts
#@WlmTf
#@11_Closed
#
#Feature: WLM - TF - Alert - 11 - Close the alert
#
#  Background:
#    Given I open NetReveal Environment
#
#  Scenario Outline: Check if specified user can Close the alert (key action)
#    When I log into NetReveal as "<user>"
#    And I am on Main Menu
#    And I open menu item: "Group Work->All Alerts"
#    And I am providing and submitting a search criteria on All Alerts:
#      | field           | value                 |
#      | Type/Sub-Type   | Transaction Filtering |
#      | Date From       | 01/01/2000            |
#      | Active/Inactive | Active                |
#      | Status          |                       |
#    And I select the first not locked alert on All Alerts Page
#    And I select the first not locked alert with not <linked> status on All Alert page
#    And I select first alert on the alert list on Alert detail page
#    And I select key action "Block" on WLM Alert Details Page
#    And I enter the comment on Action Comment Section and choosing checkbox "Stay on this alert" on Alert Details Page
#    Then I assert that Workflow completion success message is visible on Alert Details Page
#    When I select the second alert on the Alert detail page
#    Then I assert that Alert status is "Closed by system"
#
#    Examples:
#      | user  |
#      | admin |
#
##    transaction should generate two alerts
##    one alert is blocked
##     another alert status should change to "Closed by system"
##  status xpath = //td[contains(@class, 'STATUS')] get Text and compare to Linked