#mvn clean verify -Dtags="@94" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@94" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123

@EBE000320-2985
@ignore
@NetReveal
@P3
@94
@EBE000320-3147

Feature: Amend outcome name for "Pass - GFCC Exemption"

  Background:
    Given I open NetReveal Environment

  @94-helper-1
  Scenario Outline: Send message from SVN
    Given I have file "<Message>" available in SVN
    When I send "<Message>" file from SVN to queue "GPE2FACP.SCT.SCREENING.REQ.QL"

    Examples:
      | Message                                                   |
      | EBE000320-2985#negative#JB#L3AdviceReceived#1_SE.xml      |
      | EBE000320-2985#negative#JB#L3AwaitingAdvice#1_SE.xml      |
      | EBE000320-2985#negative#JB#L3AwaitingInformation#1_SE.xml |
      | EBE000320-2985#negative#JB#L3InformationReceived#1_SE.xml |
      | EBE000320-2985#negative#JB#L3Pending#1_SE.xml             |
      | EBE000320-2985#negative#JB#L3ReviewRequested#1_SE.xml     |
      | EBE000320-2985#outcome#JB#L3AdviceReceived#1_SE.xml       |
      | EBE000320-2985#outcome#JB#L3AwaitingAdvice#1_SE.xml       |
      | EBE000320-2985#outcome#JB#L3AwaitingInformation#1_SE.xml  |
      | EBE000320-2985#outcome#JB#L3InformationReceived#1_SE.xml  |
      | EBE000320-2985#outcome#JB#L3Pending#1_SE.xml              |
      | EBE000320-2985#outcome#JB#L3ReviewRequested#1_SE.xml      |
      | EBE000320-2985#positive#JB#L3AdviceReceived#1_SE.xml      |
      | EBE000320-2985#positive#JB#L3AwaitingAdvice#1_SE.xml      |
      | EBE000320-2985#positive#JB#L3AwaitingInformation#1_SE.xml |
      | EBE000320-2985#positive#JB#L3InformationReceived#1_SE.xml |
      | EBE000320-2985#positive#JB#L3Pending#1_SE.xml             |
      | EBE000320-2985#positive#JB#L3ReviewRequested#1_SE.xml     |

  @94-helper-2
  Scenario: Convert alerts to alerts in different statuses
    When I change alert statuses with at_txn_identifier value like "%EBE000320-2985%"

  @94-1
    @positive
  Scenario Outline: Verify that "Pass – Sanctions Standards Exception" outcome is available for L3 Sanction units (investigator, trainee) on sanction matches for L3 alerts
    When I log into NetReveal as "qa_l3_sanction_investigator_se"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                    |
      | Created Between (From) | 01/01/2000               |
      | Data Source            | SWIFT_MX                 |
      | Message ID             | EBE000320-2985%positive% |
      | Active/Inactive        | Active                   |
      | Status                 | <Statuses>               |
      | Organization Unit      | Nordea Bank Sweden       |
    And I open first alert from search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "RTAlertDetails"
    And I assert that Outcome dropdown contains following options on WLM SEPA Alert Details screen:
      | Sanctions: Pass – Sanctions Standards Exception |
    And I am on Main Menu
    And I log out

    Examples:
      | Statuses                |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Review Requested     |

  @94-2
    @positive
  Scenario Outline: Verify that after setting L3 alert matches outcomes to "Pass – Sanctions Standards Exception" only "Release" and "Request Review" key actions can be performed
    When I log into NetReveal as "qa_l3_sanction_investigator_se"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                   |
      | Created Between (From) | 01/01/2000              |
      | Data Source            | SWIFT_MX                |
      | Message ID             | EBE000320-2985%outcome% |
      | Active/Inactive        | Active                  |
      | Status                 | <Statuses>              |
      | Organization Unit      | Nordea Bank Sweden      |
    And I open first alert from search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "RTAlertDetails"
    When I set Outcome to "Sanctions: Pass - Sanctions Standards Exception" with comment "AT comment" and click Save button on Alert Details WLM SEPA screen
    Then I assert that Key Actions section contains only following key actions on Alert Details screen:
      | Release        |
      | Request Review |
    And I am on Main Menu
    And I log out

    Examples:
      | Statuses                |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Review Requested     |

  @94-3
    @negative
  Scenario Outline: Verify that "Pass - GFCC Exemption in place" outcome is not available for L3 Sanction units (investigator, trainee) on sanction matches for L3 alerts
    When I log into NetReveal as "qa_l3_sanction_investigator_se"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                    |
      | Created Between (From) | 01/01/2000               |
      | Data Source            | SWIFT_MX                 |
      | Message ID             | EBE000320-2985%negative% |
      | Active/Inactive        | Active                   |
      | Status                 | <Statuses>               |
      | Organization Unit      | Nordea Bank Sweden       |
    And I open first alert from search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "RTAlertDetails"
    And I assert that Outcome dropdown does not contain following options on WLM SEPA Alert Details screen:
      | Sanctions: Pass - GFCC Exemption in Place |
    And I am on Main Menu
    And I log out

    Examples:
      | Statuses                |
      | L3 Advice Received      |
      | L3 Awaiting Advice      |
      | L3 Awaiting Information |
      | L3 Information Received |
      | L3 Pending              |
      | L3 Review Requested     |