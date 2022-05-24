#mvn clean verify -Dtags="@118" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.64 -Dheadless=true
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@118" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.64

@EBE000320-3886
@ignore
@NetReveal
@Functional
@P3
@118
@EBE000320-3913

Feature: Checking access to Audit Log Search

  Background:
    Given I open NetReveal Environment

  @118-1
    @positive
  Scenario Outline: Check if <User> has access to Audit Log Search screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Administration->Auditing->Audit Log Search"
    Then I assert that screen ID of the page contains: "base_AuditLogSearch"
    When I click on tab with label: "User Activity"
    And I search for all recorded logs on Audit Log Search screen
    Then I assert that results are found in User Activity table on Audit Log Search screen
    And I am on Main Menu
    And I log out

    Examples:
      | User                                             |
      | qa_l1_supervisor_se                              |
      | qa_l1_supervisor_no                              |
      | qa_l1_supervisor_dk                              |
      | qa_l1_supervisor_fi                              |
      | qa_l2_supervisor_se                              |
      | qa_l2_supervisor_no                              |
      | qa_l2_supervisor_dk                              |
      | qa_l2_supervisor_fi                              |
      | qa_l3_supervisor_se                              |
      | qa_l3_supervisor_no                              |
      | qa_l3_supervisor_dk                              |
      | qa_l3_supervisor_fi                              |
      | L3 TSS International Units Investigator CN group |
      | L3 TSS International Units Investigator GB group |

  @118-2
    @negative
  Scenario Outline: Check if <User> do not see tab with label "System Activity"
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Administration->Auditing->Audit Log Search"
    Then I assert that screen ID of the page contains: "base_AuditLogSearch"
    And I assert that tab with label "System Activity" is not present on Common NetReveal screen
    And I am on Main Menu
    And I log out

    Examples:
      | User                                             |
      | qa_l1_supervisor_se                              |
      | qa_l1_supervisor_no                              |
      | qa_l1_supervisor_dk                              |
      | qa_l1_supervisor_fi                              |
      | qa_l2_supervisor_se                              |
      | qa_l2_supervisor_no                              |
      | qa_l2_supervisor_dk                              |
      | qa_l2_supervisor_fi                              |
      | qa_l3_supervisor_se                              |
      | qa_l3_supervisor_no                              |
      | qa_l3_supervisor_dk                              |
      | qa_l3_supervisor_fi                              |
      | L3 TSS International Units Investigator CN group |
      | L3 TSS International Units Investigator GB group |