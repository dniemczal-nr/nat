#mvn clean verify -Dcucumber.filter.tags="@jc_testing" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=10.222.85.14

@jc_testing
@wlm_regression
@full_regression

Feature: [VMNRUPGRX-3266] VM WLM Adhoc Lookup Screening

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Run Ad Hoc Lookup with multiple datasources and field configurations
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Ad hoc Lookup"
    Then I assert that the title of the page contains: "Ad hoc Lookup"
    And I change Data Source to "<any>" on Ad Hoc Lookup Page
    And I click button with label: "Change"
    #And I enter following values to datasource fields on Ad Hoc Lookup Page: "<any>"
    #And I click button with label: "Perform"
    Then I assert that I see the Alert link on List Of Alerts on Ad Hoc Lookup Page

    Examples:
      | user  				 | any  		  |
      | test_live_risksysmgr | Subjects VM FF |