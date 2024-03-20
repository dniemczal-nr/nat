#mvn clean verify -Dtags="@T3_04_04" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@T3BasePlatform
@T3_04_04

Feature: 04 Base platform - 04 - Menu item accessibility

  Background:
    Given I open NetReveal Environment

  Scenario Outline: A test for asserting that the menu item: "<page>" "<isItemAvailable>" available, as expected for user: "<user>"
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    Then I assert that menu item: "<page>" "<isItemAvailable>" available
    When I open menu item: "<page>" - step "<isStepActive>" active
    Then I assert that the title of the page contains: "<title>" - step "<isStepActive>" active

    # The following contains a template with all of the pages described in the specification - to adjust, add rows for different users/
    Examples:
      | user                  | page                                                                     | title                                | isItemAvailable | isStepActive |
      | 80026_cdd_aml_fx_user | My Work                                                                  |                                      | is              | is not       |
      | 80026_cdd_aml_fx_user | My Work->My Alerts->My Active Alerts                                     | My Alerts                            | is              | is           |
