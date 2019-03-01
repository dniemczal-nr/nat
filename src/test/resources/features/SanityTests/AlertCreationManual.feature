#mvn clean verify -Dtags="@NetRevealSanity" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@P1
Feature: NetReveal sanity tests - manual 'AML - Susp Activity' Alert can be created

  Background:
    Given I open NetReveal Environment
    And I log into NetReveal application by login: "amlinvestigator" and password: "Password1"
    And I am on Main Menu

  Scenario:
    When I am choosing My Work -> My Alerts -> Create Alert
    Then I see multiple Organization Unit on Create Alert 1:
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
    And I am providing and submitting a search criteria on Create Alert:
      | field             | value                     |
      | Score             | 1                         |
      | Alert Reason      | Money Laundering          |
    Then I see successfully created Manual Alert with alert ID, status and description