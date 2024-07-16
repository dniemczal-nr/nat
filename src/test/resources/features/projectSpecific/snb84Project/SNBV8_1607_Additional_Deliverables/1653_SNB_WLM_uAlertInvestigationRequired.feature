#mvn clean verify -Dcucumber.filter.tags="@NetRevealLogin" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBv8_1607_AdditionalDeliverables
@SNBv8_1637_OperationsSupervisorPermissions
@SNBv8_1637_SNB_WLM_uAlertInvestigationRequired

Feature: Check if Operation Supervisor is able to perform workflow action SNB_WLM_uAlertInvestigationRequired

  Background:
    Given I open NetReveal Environment

  Scenario Outline: I perform workflow action SNB_WLM_uAlertInvestigationRequired using user: "<user>"
    When I log into NetReveal as "<user>"


    Examples:
      | user  |
      | admin |