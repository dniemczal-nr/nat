@e2ePerf
@SSSMP1VUIO-Performance-Check
Feature: Performance Check - New To Release Workflow Optimization Verification

    Background:
        Given I open NetReveal Environment

    # SCENARIO 1: Quick single iteration to verify optimization impact
    Scenario: SNB PERF-CHECK: Single Iteration New To Release Workflow (Performance Verification)
        When I log into NetReveal as "admin"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I execute New To Release workflow 1 times with:
            | Alert Domain       | Alert Domain Investigator Group       | Alert Domain Supervisor Group       | dataSource |
            | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | SarieMX    |
        Then I am logging out

    # SCENARIO 2: Medium load test - 10 iterations
    Scenario: SNB PERF-CHECK: 10 Iterations New To Release Workflow (Light Load Performance Test)
        When I log into NetReveal as "admin"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I execute New To Release workflow 10 times with:
            | Alert Domain       | Alert Domain Investigator Group       | Alert Domain Supervisor Group       | dataSource |
            | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | SarieMX    |
        Then I am logging out

    # SCENARIO 3: Full load test - 20 iterations
    Scenario: SNB PERF-CHECK: 20 Iterations New To Release Workflow (Performance Baseline)
        When I log into NetReveal as "admin"
        And I am on Main Menu
        And I open menu item: "Group Work->All Alerts"
        And I execute New To Release workflow 20 times with:
            | Alert Domain       | Alert Domain Investigator Group       | Alert Domain Supervisor Group       | dataSource |
            | Payment Operations | Payment Operations Investigator Group | Payment Operations Supervisor Group | SarieMX    |
        Then I am logging out

