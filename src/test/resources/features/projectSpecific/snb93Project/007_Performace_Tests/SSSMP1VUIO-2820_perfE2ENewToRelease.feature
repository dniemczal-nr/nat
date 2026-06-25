#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_perf93 -Dcucumber.filter.tags=@SSSMP1VUIO-NewToRelease_PERF -Dheadless=false

@e2ePerf
@SSSMP1VUIO-NewToRelease_PERF

Feature: New To Release Workflow Action TC for Performance Testing

    Background:
        Given I open NetReveal Environment

    #SCENARIO 1 - login once, repeat core workflow N times, logout once
    Scenario: SNB 1: Workflow for Payment Operations SarieMX (New > Under Investigation > Release Requested > Released)
        When I log into NetReveal as "admin"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I execute New To Release workflow 10000 times with:
            | Alert Domain       | Alert Domain Investigator Group       | Alert Domain Supervisor Group       | dataSource |
            | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | SarieMX    |
        Then I am logging out


