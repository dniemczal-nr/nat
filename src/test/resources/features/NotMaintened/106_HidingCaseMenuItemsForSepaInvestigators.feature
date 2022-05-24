#mvn clean verify -Dtags="@106" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.64 -Dheadless=true
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@106" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.64

@EBE000320-3465
@ignore
@NetReveal
@P3
@106
@EBE000320-3535

Feature: Check that case related menu items are hidden for SEPA roles

  Background:
    Given I open NetReveal Environment

  @106-1
    @negative
  Scenario Outline: Check that case related menu items are hidden for SEPA roles
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    Then I assert that I cannot open menu item: "My Work->My Cases->My Active Cases"
    And I assert that I cannot open menu item: "My Work->My Cases->Create Case"
    And I assert that I cannot open menu item: "Group Work->All Cases"
    And I log out

    Examples:
      | User                                             |
      | qa_l1_investigator_se                            |
      | qa_l1_investigator_no                            |
      | qa_l1_investigator_dk                            |
      | qa_l1_investigator_fi                            |
      | qa_l1_trainee_se                                 |
      | qa_l1_trainee_no                                 |
      | qa_l1_trainee_dk                                 |
      | qa_l1_trainee_fi                                 |
      | qa_l1_supervisor_se                              |
      | qa_l1_supervisor_no                              |
      | qa_l1_supervisor_dk                              |
      | qa_l1_supervisor_fi                              |
      | qa_l2_investigator_se                            |
      | qa_l2_investigator_no                            |
      | qa_l2_investigator_dk                            |
      | qa_l2_investigator_fi                            |
      | qa_l2_trainee_se                                 |
      | qa_l2_trainee_no                                 |
      | qa_l2_trainee_dk                                 |
      | qa_l2_trainee_fi                                 |
      | qa_l2_supervisor_se                              |
      | qa_l2_supervisor_no                              |
      | qa_l2_supervisor_dk                              |
      | qa_l2_supervisor_fi                              |
      | qa_l3_sanction_trainee_se                        |
      | qa_l3_sanction_trainee_no                        |
      | qa_l3_sanction_trainee_dk                        |
      | qa_l3_sanction_trainee_fi                        |
      | qa_l3_fraud_trainee_se                           |
      | qa_l3_fraud_trainee_no                           |
      | qa_l3_fraud_trainee_dk                           |
      | qa_l3_fraud_trainee_fi                           |
      | qa_l3_sanction_investigator_se                   |
      | qa_l3_sanction_investigator_no                   |
      | qa_l3_sanction_investigator_dk                   |
      | qa_l3_sanction_investigator_fi                   |
      | qa_l3_fraud_investigator_se                      |
      | qa_l3_fraud_investigator_no                      |
      | qa_l3_fraud_investigator_dk                      |
      | L3 TSS Fraud Investigator FI group               |
      | qa_l3_supervisor_se                              |
      | qa_l3_supervisor_no                              |
      | qa_l3_supervisor_dk                              |
      | qa_l3_supervisor_fi                              |
      | qa_international_units_investigator_cn_group     |
      | L3 TSS International Units Investigator GB group |