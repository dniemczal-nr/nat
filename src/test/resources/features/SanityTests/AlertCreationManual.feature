#mvn clean verify -Dtags="@AML" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AML
@NetReveal
@NetRevealSanity
@NetRevealNoWLMRT
@P1
Feature: NetReveal sanity tests - manual 'AML - Susp Activity' Alert can be created

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal application by login: "amlinvestigator" and password: "Password1"
    And I am on Main Menu

  Scenario:
    When I open menu item: "My Work->My Alerts->Create Alert"
    Then I see multiple Organization Unit on Create Alert:
      | Asia Pacific  |
      | Europe        |
      | Group         |
      | North America |
      | Shared        |
      | South America |
    When I am providing and submitting a search criteria on Create Alert:
      | field             | value                     |
      | Description       | [AUTOTEST] Testing        |
      | Type/Sub-Type     | AML - Suspicious Activity |
      | Organization Unit | Shared                    |
      | Alert Reason      | Money Laundering          |
      | Score             | 1                         |
    Then I see successfully created Manual Alert with alert ID, status and description