#mvn clean verify -Dtags="@ZurichNetRevealSingleLookup" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true

@NetReveal
@NetRevealSanity
@ZurichNetRevealSingleLookup

Feature: Check if Single Lookup works properly

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify that Single Lookup returns matches without storing Alert
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Ad hoc Lookup"
    And I change Processing Group to "WLM Processing Group" on Single Lookup Page
    And I change Data Source to "<Data Source>" on Single Lookup Page
    And I enter following values to datasource fields on Single Lookup Page: "<Fields:Values>"
    And I process values without storing alerts on Single Lookup Page
    Then I assert that at least one alert was created on Single Lookup Page
    And I assert that following value is contained in Matches column on Single Lookup Page "<Highlighted Value>"

    Examples:
      | Data Source | Fields:Values                                                                                                                    | Highlighted Value |
      | Subject     | delta_record_flag:Y,subject_advm_screen:Y,subject_name:Michael SPILLAN,subject_pep_screen:Y,subject_sanc_screen:Y,subject_type:P | SPILLAN Michael S |

