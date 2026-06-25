#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_perf93 -Dcucumber.filter.tags=@SSSMP1VUIO-NewToReject_PERF -Dheadless=false

@e2ePerf
@SSSMP1VUIO-NewToReject_PERF

Feature: New To Reject Workflow Action TC for Performance Testing

    Background:
        Given I open NetReveal Environment

    #SCENARIO 1 - login once, repeat core workflow N times, logout once
    Scenario: SNB 1: Workflow for Payment Operations SarieMX (New > Under Investigation > Reject Requested > Rejected)
        When I log into NetReveal as "admin"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I execute New To Reject workflow 10000 times with:
            | Alert Domain       | Alert Domain Investigator Group       | Alert Domain Supervisor Group       | dataSource |
            | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | SarieMX    |
        Then I am logging out
