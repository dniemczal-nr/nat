#mvn clean verify -Dtags="@91" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@91" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.247

@ignore
@NetReveal
@91
@Screens
Feature: Verify that match data is displayed correctly in the All Matches Section of Message Details tab for Location ISO checks

  Background:
    Given I open NetReveal Environment

  @91-1
    @Positive
    @P3
  Scenario Outline: Verify that by default the radio button 'No' is selected
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Single Lookup"
    And I change Data Source to "<Data Source>" on Single Lookup screen
    Then I assert that "No" option is checked on Single Lookup screen
    Examples:
      | Data Source         |
      | Generic Transaction |
      | SWIFT               |
      | SWIFT_MX            |
      | SWIFT_MX_CPL        |
      | Subject             |

    @91-2
    @Positive
    @P3
      Scenario Outline: Verify that org unit is mandatory before the alerts are processed
      When I log into NetReveal as "admin"
      And I am on Main Menu
      And I open menu item: "Watchlist Manager->Single Lookup"
      And I change Data Source to "<Data Source>" on Single Lookup screen
      And I process values with storing alerts on Single Lookup screen
      Then I assert that I see an error or warning message

      Examples:
        | Data Source         |
        | Generic Transaction |
        | SWIFT               |
        | SWIFT_MX            |
        | SWIFT_MX_CPL        |
        | Subject             |

  @91-3
    @Positive
    @P3
  Scenario Outline: Verify that detection checks where alerts are generated are displayed at the top
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Single Lookup"
    And I change Data Source to "SWIFT_MX" on Single Lookup screen
    And I enter following values to datasource fields on Single Lookup screen: "<Fields:Values>"
    And I process values with storing alerts on Single Lookup screen
    Then I assert that at least one alert was created on Single Lookup screen
    And I assert that checks where alerts are generated are displayed at the top on Single Lookup screen
    When I open generated alert on Single Lookup screen
    Then I assert that I do not see any error or warning message

    Examples:
      | Fields:Values |
      |               |
      |               |
      |               |
      |               |
