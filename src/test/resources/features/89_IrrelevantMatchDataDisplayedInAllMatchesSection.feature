#mvn clean verify -Dtags="@89" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@89" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.247

@EBE000320-2548
@ignore
@NetReveal
@P2
@89
@EBE000320-2651

Feature: Verify that match data is displayed correctly in the All Matches Section of Message Details tab for Location ISO checks

  Background:
    Given I open NetReveal Environment

  @89-1-helper
  Scenario: Send message from SVN
    Given I have file "EBE000320-2548.xml" available in SVN
    When I send "EBE000320-2548.xml" file from SVN to queue "GPE2FACP.SCT.SCREENING.REQ.QL"

  @89-1
  @Positive
  Scenario Outline: Verify that match data is displayed correctly in the All Matches Section of Message Details tab for Location ISO checks
    When I log into NetReveal as "qa_tasks_l1_supervisor_2"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field      | value    |
      | Message ID | <Msg Id> |
    And I open first alert from search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "NORDWLM__RTAlertDetails"
    And I assert that following data is in All Matches section on Alert Details screen:
      | Check Name   | Match Data   |
      | <Check Name> | <Match Data> |
    And I don't see a match in All Matches section with Check Name "<Check Name>" that Match Data column contains "<Msg Id>" on Alert Details screen
    And I am on Main Menu
    And I log out

    @EBE000320-2548
    Examples:
      | Msg Id              | Check Name                                       | Match Data                                                                                             |
      | EBE000320-2548#01#1 | Ultimate Creditor Country against Location ISO   | currency = USD Restrictive Exact Match USD ultimate_creditor_country = CU Restrictive Exact Match CU   |
      | EBE000320-2548#01#1 | Remittance Invoicer Country against Location ISO | currency = USD Restrictive Exact Match USD remittance_invoicer_country = CU Restrictive Exact Match CU |