#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-205 -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -Dapplication.port=9080

@Background

@snb_apps_93
@SSSMP1VUIO-1272
@snb_apps_93_1.1.0
@snb_apps_93_003

Feature: SSSMP1VUIO-1272-Verify No of alerts Fields on Transaction worklist screen

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify Fields on Transaction worklist screen with admin user
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Worklist"
    And I see page with title: "Transaction Worklist"
    And I click on link with text: "Active Transactions"
    And I apply the following search criteria on Transaction Worklist Page:
      | field           | value               |
      | Date From       | 01/05/2009          |
    And I wait for end of the processing
    And I apply the following filters on Transaction Worklist Page:
      | field               | value                |
      | No. of Alerts       | Alert(s) 1           |
    And I open first Alert on Transaction Worklist Page

    Examples:
      | users |
      | admin |