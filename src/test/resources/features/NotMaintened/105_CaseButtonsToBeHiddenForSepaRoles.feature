#mvn clean verify -Dtags="@105" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.64 -Dheadless=true
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@105" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.64

@EBE000320-3546
@ignore
@NetReveal
@P3
@105
@EBE000320-3547

Feature: Check that case buttons are hidden for SEPA L1 L2 L3 roles

  Background:
    Given I open NetReveal Environment

  @105-1
    @negative
  Scenario Outline: Check that L1/L2/L3 Sepa user <User> cannot see cases related buttons in the toolbar on My Work->My Alerts->My Active Alerts screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "My Work->My Alerts->My Active Alerts"
    Then I assert that screen ID of the page contains: "EIM__iMyAlertsSearch"
    And I assert that toolbar does not contain "My Cases" button on Common NetReveal screen
    And I assert that toolbar does not contain button with label "Create New Case" on Common NetReveal screen
    And I am on Main Menu
    And I log out

    Examples:
      | User                           |
      | qa_l1_investigator_se          |
      | qa_l1_investigator_no          |
      | qa_l1_investigator_dk          |
      | qa_l1_investigator_fi          |
      | qa_l1_trainee_se               |
      | qa_l1_trainee_no               |
      | qa_l1_trainee_dk               |
      | qa_l1_trainee_fi               |
      | qa_l2_investigator_se          |
      | qa_l2_investigator_no          |
      | qa_l2_investigator_dk          |
      | qa_l2_investigator_fi          |
      | qa_l2_trainee_se               |
      | qa_l2_trainee_no               |
      | qa_l2_trainee_dk               |
      | qa_l2_trainee_fi               |
      | qa_l3_sanction_trainee_se      |
      | qa_l3_sanction_trainee_no      |
      | qa_l3_sanction_trainee_dk      |
      | qa_l3_sanction_trainee_fi      |
      | qa_l3_fraud_trainee_se         |
      | qa_l3_fraud_trainee_no         |
      | qa_l3_fraud_trainee_dk         |
      | qa_l3_fraud_trainee_fi         |
      | qa_l3_sanction_investigator_se |
      | qa_l3_sanction_investigator_no |
      | qa_l3_sanction_investigator_dk |
      | qa_l3_sanction_investigator_fi |
      | qa_l3_fraud_investigator_se    |
      | qa_l3_fraud_investigator_no    |
      | qa_l3_fraud_investigator_dk    |
      | L3 TSS Fraud Investigator FI Group    |

  @105-2
    @negative
  Scenario Outline: Check that L1/L2/L3 Sepa user <User> cannot see My Cases button in the toolbar on Group Work->All Alerts screen
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    Then I assert that screen ID of the page contains: "EIM__iAlertsSearch"
    And I assert that toolbar does not contain "My Cases" button on Common NetReveal screen
    And I assert that toolbar does not contain button with label "Create New Case" on Common NetReveal screen
    And I am on Main Menu
    And I log out

    Examples:
      | User                           |
      | qa_l1_investigator_se          |
      | qa_l1_investigator_no          |
      | qa_l1_investigator_dk          |
      | qa_l1_investigator_fi          |
      | qa_l1_trainee_se               |
      | qa_l1_trainee_no               |
      | qa_l1_trainee_dk               |
      | qa_l1_trainee_fi               |
      | qa_l2_investigator_se          |
      | qa_l2_investigator_no          |
      | qa_l2_investigator_dk          |
      | qa_l2_investigator_fi          |
      | qa_l2_trainee_se               |
      | qa_l2_trainee_no               |
      | qa_l2_trainee_dk               |
      | qa_l2_trainee_fi               |
      | qa_l3_sanction_trainee_se      |
      | qa_l3_sanction_trainee_no      |
      | qa_l3_sanction_trainee_dk      |
      | qa_l3_sanction_trainee_fi      |
      | qa_l3_fraud_trainee_se         |
      | qa_l3_fraud_trainee_no         |
      | qa_l3_fraud_trainee_dk         |
      | qa_l3_fraud_trainee_fi         |
      | qa_l3_sanction_investigator_se |
      | qa_l3_sanction_investigator_no |
      | qa_l3_sanction_investigator_dk |
      | qa_l3_sanction_investigator_fi |
      | qa_l3_fraud_investigator_se    |
      | qa_l3_fraud_investigator_no    |
      | qa_l3_fraud_investigator_dk    |
      | L3 TSS Fraud Investigator FI Group    |

  @105-3
    @negative
  Scenario Outline: Check that L2/L3 Sepa user <user> do not see cases related buttons/dropdowns on the Subjects tab in customer details
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    Then I assert that screen ID of the page contains: "EIM_Customer_Search"
    When I provide and submit a search criteria on EIM Search Subjects screen:
      | field         | value    |
      | Customer Name | %C%      |
      | Subject Type  | Customer |
    And I open first customer from search results list on EIM Search Subjects screen
    And I click on tab with label: "Subjects"
    Then I assert that screen ID of the page contains: "EIM_Customer_AssociatedParties"
    And I assert that toolbar does not contain "My Cases" button on Common NetReveal screen
    And I assert that toolbar does not contain button with label "Create New Case" on Common NetReveal screen
    When I click on tab with label: "Customers"
    Then I assert that button with title "Create case on selected customer(s)" is not present on Common NetReveal screen
    And I assert that button with title "Link selected customer(s) to the current case" is not present on Common NetReveal screen
    And I assert that button with title "Link customer(s) to an existing case" is not present on Common NetReveal screen
    And I assert that below options in Main Action Button dropdown are not clickable on Common NetReveal screen:
      | Link to New Case      |
      | Link to Current Case  |
      | Link to Existing Case |
    When I click on tab with label: "Other Associated Parties"
    Then I assert that button with title "Create case on selected customer(s)" is not present on Common NetReveal screen
    And I assert that button with title "Link selected customer(s) to the current case" is not present on Common NetReveal screen
    And I assert that button with title "Link customer(s) to an existing case" is not present on Common NetReveal screen
    And I assert that below options in Main Action Button dropdown are not clickable on Common NetReveal screen:
      | Link to New Case      |
      | Link to Current Case  |
      | Link to Existing Case |
    And I am on Main Menu
    And I log out

    Examples:
      | User                           |
      | qa_l2_investigator_se          |
      | qa_l2_investigator_no          |
      | qa_l2_investigator_dk          |
      | qa_l2_investigator_fi          |
      | qa_l2_trainee_se               |
      | qa_l2_trainee_no               |
      | qa_l2_trainee_dk               |
      | qa_l2_trainee_fi               |
      | qa_l3_sanction_trainee_se      |
      | qa_l3_sanction_trainee_no      |
      | qa_l3_sanction_trainee_dk      |
      | qa_l3_sanction_trainee_fi      |
      | qa_l3_fraud_trainee_se         |
      | qa_l3_fraud_trainee_no         |
      | qa_l3_fraud_trainee_dk         |
      | qa_l3_fraud_trainee_fi         |
      | qa_l3_sanction_investigator_se |
      | qa_l3_sanction_investigator_no |
      | qa_l3_sanction_investigator_dk |
      | qa_l3_sanction_investigator_fi |
      | qa_l3_fraud_investigator_se    |
      | qa_l3_fraud_investigator_no    |
      | qa_l3_fraud_investigator_dk    |
      | L3 TSS Fraud Investigator FI group    |