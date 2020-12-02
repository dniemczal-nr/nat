#mvn clean verify -Dtags="@95" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true
#mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@95" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123

@EBE000320-2996
@ignore
@NetReveal
@P3
@95
@EBE000320-3147

Feature: Additional L3 Outcome - Sanctions: Permissible - Other

  Background:
    Given I open NetReveal Environment

  @95-helper-1
  Scenario Outline: Send message from SVN
    Given I have file "<Message>" available in SVN
    When I send "<Message>" file from SVN to queue "GPE2FACP.SCT.SCREENING.REQ.QL"

    Examples:
      | Message                                                                |
      | EBE000320-2996#negative#fraud#JB#L3AdviceReceived#1_SE.xml             |
      | EBE000320-2996#negative#fraud#JB#L3AwaitingAdvice#1_SE.xml             |
      | EBE000320-2996#negative#fraud#JB#L3AwaitingInformation#1_SE.xml        |
      | EBE000320-2996#negative#fraud#JB#L3InformationReceived#1_SE.xml        |
      | EBE000320-2996#negative#fraud#JB#L3Pending#1_SE.xml                    |
      | EBE000320-2996#negative#fraud#JB#L3ReviewRequested#1_SE.xml            |
      | EBE000320-2996#negative#fraudtrainee#JB#L3AdviceReceived#1_SE.xml      |
      | EBE000320-2996#negative#fraudtrainee#JB#L3AwaitingAdvice#1_SE.xml      |
      | EBE000320-2996#negative#fraudtrainee#JB#L3AwaitingInformation#1_SE.xml |
      | EBE000320-2996#negative#fraudtrainee#JB#L3InformationReceived#1_SE.xml |
      | EBE000320-2996#negative#fraudtrainee#JB#L3Pending#1_SE.xml             |
      | EBE000320-2996#negative#fraudtrainee#JB#L3ReviewRequested#1_SE.xml     |
      | EBE000320-2996#negative#JB#L1New#1_SE.xml                              |
      | EBE000320-2996#negative#JB#L1ReviewRequested#1_SE.xml                  |
      | EBE000320-2996#negative#JB#L2AwaitingInformation#1_SE.xml              |
      | EBE000320-2996#negative#JB#L2InformationReceived#1_SE.xml              |
      | EBE000320-2996#negative#JB#L2Pending#1_SE.xml                          |
      | EBE000320-2996#negative#JB#L2ReviewRequested#1_SE.xml                  |
      | EBE000320-2996#negative#trainee#JB#L1New#1_SE.xml                      |
      | EBE000320-2996#negative#trainee#JB#L1ReviewRequested#1_SE.xml          |
      | EBE000320-2996#negative#trainee#JB#L2AwaitingInformation#1_SE.xml      |
      | EBE000320-2996#negative#trainee#JB#L2InformationReceived#1_SE.xml      |
      | EBE000320-2996#negative#trainee#JB#L2Pending#1_SE.xml                  |
      | EBE000320-2996#negative#trainee#JB#L2ReviewRequested#1_SE.xml          |
      | EBE000320-2996#outcome#JB#L3AdviceReceived#1_SE.xml                    |
      | EBE000320-2996#outcome#JB#L3AwaitingAdvice#1_SE.xml                    |
      | EBE000320-2996#outcome#JB#L3AwaitingInformation#1_SE.xml               |
      | EBE000320-2996#outcome#JB#L3InformationReceived#1_SE.xml               |
      | EBE000320-2996#outcome#JB#L3Pending#1_SE.xml                           |
      | EBE000320-2996#outcome#JB#L3ReviewRequested#1_SE.xml                   |
      | EBE000320-2996#positive#JB#L3AdviceReceived#1_SE.xml                   |
      | EBE000320-2996#positive#JB#L3AwaitingAdvice#1_SE.xml                   |
      | EBE000320-2996#positive#JB#L3AwaitingInformation#1_SE.xml              |
      | EBE000320-2996#positive#JB#L3InformationReceived#1_SE.xml              |
      | EBE000320-2996#positive#JB#L3Pending#1_SE.xml                          |
      | EBE000320-2996#positive#JB#L3ReviewRequested#1_SE.xml                  |

  @95-helper-2
  Scenario: Convert alerts to alerts in different statuses
    When I change alert statuses with at_txn_identifier value like "%EBE000320-2996%"

  @95-1
    @positive
  Scenario Outline: Verify that "Permissible - Other" outcome is available for L3 Sanction units (investigator, trainee) on sanction matches for L3 alerts
    When I log into NetReveal as "qa_l3_sanction_investigator_se"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                     |
      | Created Between (From) | 01/01/2000                |
      | Data Source            | SWIFT_MX                  |
      | Message ID             | %EBE000320-2996%positive% |
      | Active/Inactive        | Active                    |
      | Status                 | <Statuses>                |
      | Organization Unit      | Nordea Bank Sweden        |
    And I open first alert from search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "RTAlertDetails"
    And I assert that Outcome dropdown contains following options on WLM SEPA Alert Details screen:
      | Sanctions: Permissible - Other |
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

  @95-2a
  @positve
  Scenario: Verify that after setting L3 Information Received alert matches outcomes to "Permissible - Other" only "Release" and "Request Review" key actions can be performed
    When I log into NetReveal as "qa_l3_sanction_investigator_se"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                    |
      | Created Between (From) | 01/01/2000               |
      | Data Source            | SWIFT_MX                 |
      | Message ID             | %EBE000320-2996%outcome% |
      | Active/Inactive        | Active                   |
      | Status                 | L3 Information Received  |
      | Organization Unit      | Nordea Bank Sweden       |
    And I open first alert from search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "RTAlertDetails"
    When I set Outcome to "Sanctions: Permissible - Other" with comment "AT comment" and click Save button on Alert Details WLM SEPA screen
    And I perform the "Cancel" key action on the WLM SEPA RT Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM008 - Action cannot be performed because none of Matches have the 'Cancel' Outcome added. |
    When I perform the "Freeze" key action on the WLM SEPA RT Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM012 - Action cannot be performed because none of Matches have the 'Freeze' Outcome added. |
    When I perform the "Request Advice" key action on the WLM SEPA RT Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM018 - Action cannot be performed because none of Matches have the 'Request Advice' Outcome added. |
    When I perform the "Request Transaction Information" key action on the WLM SEPA RT Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM017 - Action cannot be performed because none of Matches have the 'Request Information' Outcome added. |
    When I perform the "Release" key action on the WLM SEPA RT Alert Details screen
    Then I assert that screen ID of the page contains: "NORDWLM_SelectReasonMandatoryAndCommentMandatory_GetNext"
    When I click button with label: "Cancel"
    Then I assert that screen ID of the page contains: "NORDWLM__RTAlertDetails"
    When I perform the "Request Review" key action on the WLM SEPA RT Alert Details screen
    Then I assert that screen ID of the page contains: "WLM__SelectReasonAndComment_Edit"
    When I click button with label: "Cancel"
    Then I assert that screen ID of the page contains: "NORDWLM__RTAlertDetails"
    And I am on Main Menu
    And I log out

  @95-2b
  @positve
  Scenario: Verify that after setting L3 Pending alert matches outcomes to "Permissible - Other" only "Release" and "Request Review" key actions can be performed
    When I log into NetReveal as "qa_l3_sanction_investigator_se"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                    |
      | Created Between (From) | 01/01/2000               |
      | Data Source            | SWIFT_MX                 |
      | Message ID             | %EBE000320-2996%outcome% |
      | Active/Inactive        | Active                   |
      | Status                 | L3 Information Received  |
      | Organization Unit      | Nordea Bank Sweden       |
    And I open first alert from search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "RTAlertDetails"
    When I set Outcome to "Sanctions: Permissible - Other" with comment "AT comment" and click Save button on Alert Details WLM SEPA screen
    And I perform the "Cancel" key action on the WLM SEPA RT Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM008 - Action cannot be performed because none of Matches have the 'Cancel' Outcome added. |
    When I perform the "Freeze" key action on the WLM SEPA RT Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM012 - Action cannot be performed because none of Matches have the 'Freeze' Outcome added. |
    When I perform the "Request Advice" key action on the WLM SEPA RT Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM018 - Action cannot be performed because none of Matches have the 'Request Advice' Outcome added. |
    When I perform the "Request Transaction Information" key action on the WLM SEPA RT Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM017 - Action cannot be performed because none of Matches have the 'Request Information' Outcome added. |
    When I perform the "Release" key action on the WLM SEPA RT Alert Details screen
    Then I assert that screen ID of the page contains: "NORDWLM_SelectReasonMandatoryAndCommentMandatory_GetNext"
    When I click button with label: "Cancel"
    Then I assert that screen ID of the page contains: "NORDWLM__RTAlertDetails"
    When I perform the "Request Review" key action on the WLM SEPA RT Alert Details screen
    Then I assert that screen ID of the page contains: "WLM__SelectReasonAndComment_Edit"
    When I click button with label: "Cancel"
    Then I assert that screen ID of the page contains: "NORDWLM__RTAlertDetails"
    And I am on Main Menu
    And I log out

  @95-2c
  @positve
  Scenario: Verify that after setting L3 Review Requested alert matches outcomes to "Permissible - Other" only "Release" and "Request Review" key actions can be performed
    When I log into NetReveal as "qa_l3_sanction_investigator_se"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                    |
      | Created Between (From) | 01/01/2000               |
      | Data Source            | SWIFT_MX                 |
      | Message ID             | %EBE000320-2996%outcome% |
      | Active/Inactive        | Active                   |
      | Status                 | L3 Review Requested      |
      | Organization Unit      | Nordea Bank Sweden       |
    And I open first alert from search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "RTAlertDetails"
    When I set Outcome to "Sanctions: Permissible - Other" with comment "AT comment" and click Save button on Alert Details WLM SEPA screen
    And I perform the "Cancel" key action on the WLM SEPA RT Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM008 - Action cannot be performed because none of Matches have the 'Cancel' Outcome added. |
    When I perform the "Freeze" key action on the WLM SEPA RT Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM012 - Action cannot be performed because none of Matches have the 'Freeze' Outcome added. |
    When I perform the "Request Advice" key action on the WLM SEPA RT Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM018 - Action cannot be performed because none of Matches have the 'Request Advice' Outcome added. |
    When I perform the "Request Transaction Information" key action on the WLM SEPA RT Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM017 - Action cannot be performed because none of Matches have the 'Request Information' Outcome added. |
    When I confirm the review for the first match in the All Matches table on the WLM SEPA RT Alert Details screen
    And I perform the "Release" key action on the WLM SEPA RT Alert Details screen
    Then I assert that screen ID of the page contains: "NORDWLM_SelectReasonMandatoryAndCommentMandatory_GetNext"
    When I click button with label: "Cancel"
    Then I assert that screen ID of the page contains: "NORDWLM__RTAlertDetails"
    And I am on Main Menu
    And I log out

  @95-2d
  @positve
  Scenario: Verify that after setting L3 Advice Received alert matches outcomes to "Permissible - Other" only "Release" and "Request Review" key actions can be performed
    When I log into NetReveal as "qa_l3_sanction_investigator_se"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                    |
      | Created Between (From) | 01/01/2000               |
      | Data Source            | SWIFT_MX                 |
      | Message ID             | %EBE000320-2996%outcome% |
      | Active/Inactive        | Active                   |
      | Status                 | L3 Advice Received       |
      | Organization Unit      | Nordea Bank Sweden       |
    And I open first alert from search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "RTAlertDetails"
    When I set Outcome to "Sanctions: Permissible - Other" with comment "AT comment" and click Save button on Alert Details WLM SEPA screen
    And I perform the "Cancel" key action on the WLM SEPA RT Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM008 - Action cannot be performed because none of Matches have the 'Cancel' Outcome added. |
    When I perform the "Freeze" key action on the WLM SEPA RT Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM012 - Action cannot be performed because none of Matches have the 'Freeze' Outcome added. |
    When I perform the "Request Advice" key action on the WLM SEPA RT Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM018 - Action cannot be performed because none of Matches have the 'Request Advice' Outcome added. |
    When I perform the "Request Transaction Information" key action on the WLM SEPA RT Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM017 - Action cannot be performed because none of Matches have the 'Request Information' Outcome added. |
    When I perform the "Release" key action on the WLM SEPA RT Alert Details screen
    Then I assert that screen ID of the page contains: "NORDWLM_SelectReasonMandatoryAndCommentMandatory_GetNext"
    When I click button with label: "Cancel"
    Then I assert that screen ID of the page contains: "NORDWLM__RTAlertDetails"
    When I perform the "Request Review" key action on the WLM SEPA RT Alert Details screen
    Then I assert that screen ID of the page contains: "WLM__SelectReasonAndComment_Edit"
    When I click button with label: "Cancel"
    Then I assert that screen ID of the page contains: "NORDWLM__RTAlertDetails"
    And I am on Main Menu
    And I log out

  @95-2e
  @positve
  Scenario: Verify that after setting L3 Awaiting Information alert matches outcomes to "Permissible - Other" only "Release" and "Request Review" key actions can be performed
    When I log into NetReveal as "qa_l3_sanction_investigator_se"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                    |
      | Created Between (From) | 01/01/2000               |
      | Data Source            | SWIFT_MX                 |
      | Message ID             | %EBE000320-2996%outcome% |
      | Active/Inactive        | Active                   |
      | Status                 | L3 Awaiting Information  |
      | Organization Unit      | Nordea Bank Sweden       |
    And I open first alert from search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "RTAlertDetails"
    When I set Outcome to "Sanctions: Permissible - Other" with comment "AT comment" and click Save button on Alert Details WLM SEPA screen
    And I perform the "Cancel" key action on the WLM SEPA RT Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM008 - Action cannot be performed because none of Matches have the 'Cancel' Outcome added. |
    When I perform the "Freeze" key action on the WLM SEPA RT Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM012 - Action cannot be performed because none of Matches have the 'Freeze' Outcome added. |
    When I perform the "Request Advice" key action on the WLM SEPA RT Alert Details screen
    Then I assert that I see following error or warning message on Common NetReveal screen:
      | NORDWLM018 - Action cannot be performed because none of Matches have the 'Request Advice' Outcome added. |
    When I perform the "Info Received" key action on the WLM SEPA RT Alert Details screen
    Then I assert that screen ID of the page contains: "WLM__SelectReasonAndComment_Edit"
    When I click button with label: "Cancel"
    Then I assert that screen ID of the page contains: "NORDWLM__RTAlertDetails"
    When I perform the "Release" key action on the WLM SEPA RT Alert Details screen
    Then I assert that screen ID of the page contains: "NORDWLM_SelectReasonMandatoryAndCommentMandatory_GetNext"
    When I click button with label: "Cancel"
    Then I assert that screen ID of the page contains: "NORDWLM__RTAlertDetails"
    When I perform the "Request Review" key action on the WLM SEPA RT Alert Details screen
    Then I assert that screen ID of the page contains: "WLM__SelectReasonAndComment_Edit"
    When I click button with label: "Cancel"
    Then I assert that screen ID of the page contains: "NORDWLM__RTAlertDetails"
    And I am on Main Menu
    And I log out

  @95-2f
    @positve
  Scenario: Verify that after setting L3 Awaiting Advice alert matches outcomes to "Permissible - Other" only "Release" and "Request Review" key actions can be performed
    When I log into NetReveal as "qa_l3_sanction_investigator_se"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                    |
      | Created Between (From) | 01/01/2000               |
      | Data Source            | SWIFT_MX                 |
      | Message ID             | %EBE000320-2996%outcome% |
      | Active/Inactive        | Active                   |
      | Status                 | L3 Awaiting Advice       |
      | Organization Unit      | Nordea Bank Sweden       |
    And I open first alert from search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "RTAlertDetails"
    When I set Outcome to "Sanctions: Permissible - Other" with comment "AT comment" and click Save button on Alert Details WLM SEPA screen
    When I perform the "Advice Received" key action on the WLM SEPA RT Alert Details screen
    Then I assert that screen ID of the page contains: "WLM__SelectReasonAndComment_Edit"
    When I click button with label: "Cancel"
    Then I assert that screen ID of the page contains: "NORDWLM__RTAlertDetails"
    And I am on Main Menu
    And I log out

  @95-3a
    @negative
  Scenario Outline: Verify that "Permissible - Other" outcome cannot be set by L1, L2 and L3 Fraud units (investigator, trainee) on L1, L2 alerts and L3 Fraud alerts
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value              |
      | Created Between (From) | 01/01/2000         |
      | Data Source            | SWIFT_MX           |
      | Message ID             | <Message ID>       |
      | Active/Inactive        | Active             |
      | Status                 | <Statuses>         |
      | Organization Unit      | Nordea Bank Sweden |
    And I open first alert from search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "RTAlertDetails"
    And I assert that Outcome dropdown does not contain following options on WLM SEPA Alert Details screen:
      | Sanctions: Permissible - Other |
    And I am on Main Menu
    And I log out

    Examples:
      | User                  | Statuses                | Message ID                        |
      | qa_l1_investigator_se | L1 New                  | %EBE000320-2996%negative%         |
      | qa_l1_investigator_se | L1 Review Requested     | %EBE000320-2996%negative%         |
      | qa_l2_investigator_se | L2 Awaiting Information | %EBE000320-2996%negative%         |
      | qa_l2_investigator_se | L2 Information Received | %EBE000320-2996%negative%         |
      | qa_l2_investigator_se | L2 Pending              | %EBE000320-2996%negative%         |
      | qa_l2_investigator_se | L2 Review Requested     | %EBE000320-2996%negative%         |
      | qa_l1_trainee_se      | L1 New                  | %EBE000320-2996%negative#trainee% |
      | qa_l1_trainee_se      | L1 Review Requested     | %EBE000320-2996%negative#trainee% |
      | qa_l2_trainee_se      | L2 Awaiting Information | %EBE000320-2996%negative#trainee% |
      | qa_l2_trainee_se      | L2 Information Received | %EBE000320-2996%negative#trainee% |
      | qa_l2_trainee_se      | L2 Pending              | %EBE000320-2996%negative#trainee% |
      | qa_l2_trainee_se      | L2 Review Requested     | %EBE000320-2996%negative#trainee% |

  @95-3b
    @negative
  Scenario Outline: Verify that "Permissible - Other" outcome cannot be set by L1, L2 and L3 Fraud units (investigator, trainee) on L1, L2 alerts and L3 Fraud alerts
    When I log into NetReveal as "<User>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value              |
      | Created Between (From) | 01/01/2000         |
      | Data Source            | SWIFT_MX           |
      | Message ID             | <Message ID>       |
      | Active/Inactive        | Active             |
      | Status                 | <Statuses>         |
      | Organization Unit      | Nordea Bank Sweden |
    And I open first alert from search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "RTAlertDetails"
    When I set Outcome to "Sanctions: Permissible - Other" with comment "AT comment" and click Save button on Alert Details WLM SEPA screen
    Then I assert that the "You are not a member of the group related to chosen outcome type (Sanctions/Fraud)" warning is displayed on the WLM SEPA RT Alert Details screen
    And I am on Main Menu
    And I log out

    Examples:
      | User                        | Statuses                | Message ID                             |
      | qa_l3_fraud_investigator_se | L3 Advice Received      | %EBE000320-2996%negative#fraud%        |
      | qa_l3_fraud_investigator_se | L3 Awaiting Advice      | %EBE000320-2996%negative#fraud%        |
      | qa_l3_fraud_investigator_se | L3 Awaiting Information | %EBE000320-2996%negative#fraud%        |
      | qa_l3_fraud_investigator_se | L3 Information Received | %EBE000320-2996%negative#fraud%        |
      | qa_l3_fraud_investigator_se | L3 Pending              | %EBE000320-2996%negative#fraud%        |
      | qa_l3_fraud_investigator_se | L3 Review Requested     | %EBE000320-2996%negative#fraud%        |
      | qa_l3_fraud_trainee_se      | L3 Advice Received      | %EBE000320-2996%negative#fraudtrainee% |
      | qa_l3_fraud_trainee_se      | L3 Awaiting Advice      | %EBE000320-2996%negative#fraudtrainee% |
      | qa_l3_fraud_trainee_se      | L3 Awaiting Information | %EBE000320-2996%negative#fraudtrainee% |
      | qa_l3_fraud_trainee_se      | L3 Information Received | %EBE000320-2996%negative#fraudtrainee% |
      | qa_l3_fraud_trainee_se      | L3 Pending              | %EBE000320-2996%negative#fraudtrainee% |
      | qa_l3_fraud_trainee_se      | L3 Review Requested     | %EBE000320-2996%negative#fraudtrainee% |

  @95-4
    @regression
  Scenario Outline: Verify that outcomes can be set for L3 Sanction alerts
    When I log into NetReveal as "qa_l3_sanction_investigator_se"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I switch All Alerts screen view to "Watch List Manager"
    And I provide and submit a search criteria on All Alerts screen:
      | field                  | value                     |
      | Created Between (From) | 01/01/2000                |
      | Data Source            | SWIFT_MX                  |
      | Message ID             | %EBE000320-2996%positive% |
      | Active/Inactive        | Active                    |
      | Status                 | L3 Pending                |
      | Organization Unit      | Nordea Bank Sweden        |
    And I open first alert from search results list on All Alerts screen
    Then I assert that screen ID of the page contains: "RTAlertDetails"
    When I set Outcome to "<Outcome>" with comment "AT comment" and click Save button on Alert Details WLM SEPA screen
    Then I assert that I do not see any error or warning message
    And I am on Main Menu
    And I log out

    Examples:
      | Outcome                                         |
      | Sanctions: Pass - False Positive                |
      | Sanctions: Pass - No US Nexus                   |
      | Sanctions: Pass - Sectoral Sanction             |
#      remove below line when @EBE000320-2985 is finished
      | Sanctions: Pass - GFCC Exemption in Place       |
#      | Sanctions: Pass - Sanctions Standards Exception | uncomment when @EBE000320-2985 is finished
      | Sanctions: Permissible - General Licence        |
      | Sanctions: Permissible - Specific Licence       |
      | Sanctions: Cancel - Company Policy              |
      | Sanctions: Cancel - Sanctions Concern           |
      | Sanctions: Cancel - Lack of Information         |
      | Sanctions: Cancel - Payment Cancelation Request |
      | Sanctions: Cancel - AML Concern                 |
      | Sanctions: Cancel - Other Reason                |
      | Sanctions: Freeze                               |
      | Request Advice                                  |
      | Request Information                             |