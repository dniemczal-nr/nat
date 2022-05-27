#mvn clean verify -Dtags="@TransactionWorklist" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=iedc1nkmdevv0732
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@TransactionWorklist" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.23

@EBE000320-1627
@EBE000320-1959
@TransactionWorklist
@TransactionWorklistScreen
@NetReveal
@ignore
@P2
@Positive

Feature: Verify changes on the Transaction Worklist screen

  Background:
    Given I open NetReveal Environment
    When I log into NetReveal as "qa_tw_l2_investigator_1"
    And I am on Main Menu
    And I open menu item: "Group Work->Transaction Worklist"
    Then I assert that screen ID of the page contains: "TransactionWorklist"

  @77-1
  Scenario: Check if added fields to the Transaction Worklist screen are present
    Then I assert that following fields are present on Transaction Worklist screen:
      | Local Instrument Code: |
      | Category Purpose Code: |
    And I assert that following columns are present on Transaction Worklist screen:
      | Local Instrument Code |
      | Category Purpose Code |
    And I am on Main Menu
    And I log out

  @77-2
  @EBE000320-2431
  Scenario: Check if OOTB fields are present on the Transaction Worklist screen
    Then I assert that following fields are present on Transaction Worklist screen:
      | Message Type:                  |
      | Value Date Between:            |
      | Message Direction:             |
      | Origin:                        |
      | Sender BIC:                    |
      | Organization Unit:             |
      | Receiver BIC:                  |
      | Active Flag:                   |
      | Currency:                      |
      | Assigned:                      |
      | UETR:                          |
      | Alert Date Between:            |
      | Transaction Reference:         |
      | Amount Between:                |
      | Related Transaction Reference: |
    And I assert that following columns are present on Transaction Worklist screen:
      | No. of Alerts                 |
      | Transaction Id                |
      | Transaction Reference         |
      | Related Transaction Reference |
      | Alert Date/Time               |
      | Message Type                  |
      | I/O                           |
      | Sender BIC                    |
      | Receiver BIC                  |
      | UETR                          |
      | Value Date                    |
      | Currency                      |
      | Amount                        |
      | Response                      |
      | Origin                        |
      | Organization Unit             |
      | No. of Matches                |
      | Message Id                    |
      | Linked Flag                   |
    And I am on Main Menu
    And I log out