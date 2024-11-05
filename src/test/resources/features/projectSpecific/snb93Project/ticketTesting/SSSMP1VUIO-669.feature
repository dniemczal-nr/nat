#clean verify -Dcucumber.filter.tags=@GenerateTfAlerts -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa.ui.1.fs.caws.local -Dapplication.port=9080

@snb_apps_93
@snb_apps_93_1.0.0
@SSSMP1VUIO-669

Feature: SSSMP1VUIO-669

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Assign Alert to user
    When I log into NetReveal as "<user>"
    And I am providing and submitting a search criteria in WLM view on All Alerts:
      | field           | value                 |
      | Active/Inactive | Active                |
      | Status          | New                   |
    And I assign first not locked Alert to me (using hyperlink) on All Alerts Page
#    And I make sure that Alert Details information are visible on SL Alert Details Page
    And I am getting Alert ID from main content on Alert Details Page
    And I am searching for an alert with a remembered id on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I select key action "Assign" on Alert Details Page

    Then I assert that Alert is assigned to user "System User" on SL Alert Details Page

    Examples:
      | user  |
      | admin |
