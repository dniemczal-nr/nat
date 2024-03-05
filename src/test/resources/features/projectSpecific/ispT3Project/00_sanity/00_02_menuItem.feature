#mvn clean verify -Dcucumber.filter.tags=@T3_00_02 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3Sanity
@T3_00_02

Feature: 00 Sanity - 02 - Menu items availability

  Background:
    Given I open NetReveal Environment

  Scenario Outline: A test for asserting that the menu item: "<page>" "<isItemAvailable>" available, as expected for user: "<user>"
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    Then I assert that menu item: "<page>" "<isItemAvailable>" available
    When I open menu item: "<page>" - step "<isStepActive>" active
    Then I assert that the title of the page contains: "<title>" - step "<isStepActive>" active

    # To be amended after configuration is deployed
    Examples:
      | user                  | page                                                                     | title                                | isItemAvailable | isStepActive |
      | 80026_cdd_aml_fx_user | My Work                                                                  |                                      | is              | is not       |
