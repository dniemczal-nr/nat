#mvn clean verify -Dtags="@146" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.64 -Dapplication.port=9090 -DisCurrentIterationDelta=true -DcurrentIterationNumber=44

@Css
@FacpCss
@CssPostProcessingPoorQualityReduction
@146
@Sanity
@Sanity146
@EBE000320-7060
@EbBE00320-7069

Feature: 146 - CSS - Post processing to reduce poor quality alerts for individuals

  Background:
    Given I open NetReveal Environment

  Scenario Outline:
    When I log into NetReveal as "<User Role>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    When I switch to CSS Watchlist Manager view on All Alerts page
    And I search for alert with "<id>" on All Alerts Page
    Then I assert that Customer Unique Id is matching the "<expectedCustomerId>" on the Alert Details Page
    And I assert that exclusion is flagged as "<Excluded/NotExcluded>" on the Alert Details Page
#    Then go to the all alert page nad search ???
#    Then I log out

    Examples:
      | User Role | id | expectedCustomerId | Excluded/NotExcluded |
      | admin     | 1  | 1                  | Excluded             |
      | admin     | 2  | 2                  | Not Excluded         |
      | admin     | 3  | 3                  | Not Excluded         |
      | admin     | 4  | 4                  | Not Excluded         |