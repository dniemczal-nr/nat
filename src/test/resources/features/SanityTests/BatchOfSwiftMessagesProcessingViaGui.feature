#mvn clean verify -Dtags="@Batch" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Batch
@NetReveal
@NetRevealSanity
@NoWLM
@P1
@ignore
Feature: NetReveal sanity tests - Batch Of Swift Messages Processing Via Gui

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal application by login: "admin" and password: "password"
    And I am on Main Menu

  Scenario:
    When I open menu item: "Watchlist Manager->Processing->Batch Processing"
    And In Data sources field I choose "SWIFT"
    And In Data Source Transformer I choose "SWIFT Transformer"
    And In Entire File Path I choose "file containing SWIFT message"
    And I click element by id: "Process button ID"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am setting search criteria
    And Click on an alert hyperlink in "Matching Alerts" section
    Then The alert screen appears
