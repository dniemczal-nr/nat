#mvn clean verify -Dtags="@AXAGC-34" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@messagecomparison" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@GroupWork
@NetReveal
@NetRevealAxa
@NetRevealNonSanity
@P2

Feature: Tests alert comparison feature

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "admin"
    And I am on Main Menu

  @FistfulOfCommits
  @TESTAUTOAI-334
  @AXAGC-34
  Scenario: Trying to compare other alerts than WLM
    When I open menu item: "Group Work->All Alerts"
    And I select "Insurance" view on All Alerts page
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I am providing and submitting a search criteria on All Alerts:
      | field         | value           |
      | Date From     | 01/10/2009      |
      | Type/Sub-Type | AML - Insurance |
    And I select check box for first two alerts in Matching Alerts section on All Alerts page
    And I click Compare button on All Alerts page
    Then I assert I receive following warning message on All Alerts page:
      | AXAWRN0001 - You must select 2 WLM Alerts to run a comparison |

  @FistfulOfCommits
  @TESTAUTOAI-334
  @AXAGC-34
  Scenario: Trying to compare WLM alerts without selecting any alert
    When I open menu item: "Group Work->All Alerts"
    And I select "Insurance" view on All Alerts page
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I am providing and submitting a search criteria on All Alerts:
      | field         | value      |
      | Date From     | 01/10/2009 |
      | Type/Sub-Type | WLM        |
    And I click Compare button on All Alerts page
    Then I assert I receive following warning message on All Alerts page:
      | CFG-10033 - No items are selected. |

  @FistfulOfCommits
  @TESTAUTOAI-334
  @AXAGC-34
  Scenario: Trying to compare WLM alerts selecting only one alert
    When I open menu item: "Group Work->All Alerts"
    And I select "Insurance" view on All Alerts page
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I am providing and submitting a search criteria on All Alerts:
      | field         | value      |
      | Date From     | 01/10/2009 |
      | Type/Sub-Type | WLM        |
    And I select check box for first alert in Matching Alerts section on All Alerts page
    And I click Compare button on All Alerts page
    Then I assert I receive following warning message on All Alerts page:
      | AXAWRN0001 - You must select 2 WLM Alerts to run a comparison |

  @FistfulOfCommits
  @TESTAUTOAI-334
  @AXAGC-34
  Scenario: Comparing WLM alerts selecting more than two alerts
    When I open menu item: "Group Work->All Alerts"
    And I select "Insurance" view on All Alerts page
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I am providing and submitting a search criteria on All Alerts:
      | field         | value      |
      | Date From     | 01/10/2009 |
      | Type/Sub-Type | WLM        |
    And I select check box for first three alerts in Matching Alerts section on All Alerts page
    And I click Compare button on All Alerts page
    Then I assert that the screen ID of the page contains: "AXA_GC_Alert_Comparison"

  @FistfulOfCommits
  @TESTAUTOAI-334
  @AXAGC-34
  Scenario: Comparing WLM alerts selecting two alerts
    When I open menu item: "Group Work->All Alerts"
    And I select "Insurance" view on All Alerts page
    Then I assert that the screen ID of the page contains: "INS__iAlertsSearch"
    When I am providing and submitting a search criteria on All Alerts:
      | field         | value      |
      | Date From     | 01/10/2009 |
      | Type/Sub-Type | WLM        |
    And I select check box for first two alerts in Matching Alerts section on All Alerts page
    And I click Compare button on All Alerts page
    Then I assert that the screen ID of the page contains: "AXA_GC_Alert_Comparison"