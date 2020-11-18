#mvn clean verify -Dtags="@90" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@90" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.247

@EBE000320-2415
@ignore
@NetReveal
@P3
@90
@EBE000320-2487

Feature: Verify that match data is displayed correctly in the All Matches Section of Message Details tab for Location ISO checks

  Background:
    Given I open NetReveal Environment

  @90-1
  Scenario: Verify that Parsed Fields section on Alert Details screen is displayed correctly
    When I log into NetReveal as "qa_tasks_l1_investigator_2"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value             |
      | Created Between (From) | 01/01/2018        |
      | Data Source            | SWIFT_MX          |
      | Message ID             | EBE000320-2415#01 |
    And I open first alert from search results list on All Alerts screen
    Then I assert that I can see "Parsed Fields" tab on Alert Details screen
    When I click on tab with label: "Parsed Fields"
    Then I assert that following fields are visible in Parsed Fields section on WLM SEPA Alert Details screen:
      | transaction_identification          |
      | creditor_name                       |
      | creditor_address_line               |
      | creditor_account                    |
      | creditor_agent_bic                  |
      | debtor_address_line                 |
      | debtor_agent_bic                    |
      | remittance_information_unstructured |
      | ultimate_creditor_name              |
    And I assert that values of parsed fields do not contain the name of fields on WLM SEPA Alert Details screen
    And I am on Main Menu
    And I log out