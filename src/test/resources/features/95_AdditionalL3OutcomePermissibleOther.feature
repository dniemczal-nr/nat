##mvn clean verify -Dtags="@95" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123 -Dheadless=true
##mvn clean test -Dmaven.surefire.debug="-Xdebug -Xrunjdwp:transport=dt_socket,server=y,suspend=y,address=6666 -Xnoagent -Djava.compiler=NONE" -Dtags="@95" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.123
#
#@95
#
#Feature: Additional L3 Outcome - Sanctions: Permissible - Other
#
#  Background:
#    Given I open NetReveal Environment
#
#  @95-1
#  @Positive
#  @EBE000320-2996
#  @EBE000320-3147
#  Scenario Outline: Verify that "Permissible - Other" outcome is available for L3 Sanction units (investigator, trainee) on sanction matches for L3 alerts
#    When I log into NetReveal as "L3 TSS Sanction Investigator SE group"
#    And I am on Main Menu
#    And I change alert statuses with at_txn_identifier value like "%EBE000320-2996%"
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Watch List Manager"
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value                     |
#      | Created Between (From) | 01/01/2000                |
#      | Data Source            | SWIFT_MX                  |
#      | Message ID             | %EBE000320-2996%positive% |
#      | Active/Inactive        | Active                    |
#      | Status                 | <Statuses>                |
#      | Organization Unit      | Nordea Bank Sweden        |
#    And I open first alert from search results list on All Alerts screen
#    Then I assert that screen ID of the page contains: "RTAlertDetails"
#    And I assert that Outcome dropdown contains following options on WLM SEPA Alert Details screen:
#      | Sanctions: Permissible - Other |
#    And I am on Main Menu
#    And I log out
#
#    Examples:
#      | Statuses                |
#      | L3 Advice Received      |
#      | L3 Awaiting Advice      |
#      | L3 Awaiting Information |
#      | L3 Information Received |
#      | L3 Pending              |
#      | L3 Review Requested     |
#
#  @95-2
#  @Positive
#  @EBE000320-2996
#  @EBE000320-3147
#  Scenario: Verify that after setting L3 Information Received alert matches outcomes to "Permissible - Other" only "Release" and "Request Review" key actions can be performed
#    When I log into NetReveal as "L3 TSS Sanction Investigator SE group"
#    And I am on Main Menu
#    And I change alert statuses with at_txn_identifier value like "%EBE000320-2996%"
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Watch List Manager"
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value                    |
#      | Created Between (From) | 01/01/2000               |
#      | Data Source            | SWIFT_MX                 |
#      | Message ID             | %EBE000320-2996%outcome% |
#      | Active/Inactive        | Active                   |
#      | Status                 | L3 Information Received  |
#      | Organization Unit      | Nordea Bank Sweden       |
#    And I open first alert from search results list on All Alerts screen
#    Then I assert that screen ID of the page contains: "RTAlertDetails"
#    When I set Outcome to "Sanctions: Permissible - Other" with comment "AT comment" and click Save button on Alert Details WLM SEPA screen
#    And I perform the "Cancel" key action on the WLM SEPA RT Alert Details screen
#    Then I assert that I see following error or warning message on Common NetReveal screen:
#      | NORDWLM008 - Action cannot be performed because none of Matches have the 'Cancel' Outcome added. |
#    When I perform the "Freeze" key action on the WLM SEPA RT Alert Details screen
#    Then I assert that I see following error or warning message on Common NetReveal screen:
#      | NORDWLM012 - Action cannot be performed because none of Matches have the 'Freeze' Outcome added. |
#    When I perform the "Request Advice" key action on the WLM SEPA RT Alert Details screen
#    Then I assert that I see following error or warning message on Common NetReveal screen:
#      | NORDWLM018 - Action cannot be performed because none of Matches have the 'Request Advice' Outcome added. |
#    When I perform the "Request Transaction Information" key action on the WLM SEPA RT Alert Details screen
#    Then I assert that I see following error or warning message on Common NetReveal screen:
#      | NORDWLM017 - Action cannot be performed because none of Matches have the 'Request Information' Outcome added. |
#    When I perform the "Release" key action on the WLM SEPA RT Alert Details screen
#    Then I assert that screen ID of the page contains: "NORDWLM_SelectReasonMandatoryAndCommentMandatory_GetNext"
#    When I click button with label: "Cancel"
#    Then I assert that screen ID of the page contains: "NORDWLM__RTAlertDetails"
#    When I perform the "Request Review" key action on the WLM SEPA RT Alert Details screen
#    Then I assert that screen ID of the page contains: "WLM__SelectReasonAndComment_Edit"
#    When I click button with label: "Cancel"
#    Then I assert that screen ID of the page contains: "NORDWLM__RTAlertDetails"
#    And I am on Main Menu
#    And I log out
#
#  @95-3
#  @Positive
#  @EBE000320-2996
#  @EBE000320-3147
#  Scenario: Verify that after setting L3 Pending matches outcomes to "Permissible - Other" only "Release" and "Request Review" key actions can be performed
#    When I log into NetReveal as "L3 TSS Sanction Investigator SE group"
#    And I am on Main Menu
#    And I change alert statuses with at_txn_identifier value like "%EBE000320-2996%"
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Watch List Manager"
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value                    |
#      | Created Between (From) | 01/01/2000               |
#      | Data Source            | SWIFT_MX                 |
#      | Message ID             | %EBE000320-2996%outcome% |
#      | Active/Inactive        | Active                   |
#      | Status                 | L3 Pending               |
#      | Organization Unit      | Nordea Bank Sweden       |
#    And I open first alert from search results list on All Alerts screen
#    Then I assert that screen ID of the page contains: "RTAlertDetails"
#    When I set Outcome to "Sanctions: Permissible - Other" with comment "AT comment" and click Save button on Alert Details WLM SEPA screen
#    And I perform the "Cancel" key action on the WLM SEPA RT Alert Details screen
#    Then I assert that I see following error or warning message on Common NetReveal screen:
#      | NORDWLM008 - Action cannot be performed because none of Matches have the 'Cancel' Outcome added. |
#    When I perform the "Freeze" key action on the WLM SEPA RT Alert Details screen
#    Then I assert that I see following error or warning message on Common NetReveal screen:
#      | NORDWLM012 - Action cannot be performed because none of Matches have the 'Freeze' Outcome added. |
#    When I perform the "Request Advice" key action on the WLM SEPA RT Alert Details screen
#    Then I assert that I see following error or warning message on Common NetReveal screen:
#      | NORDWLM018 - Action cannot be performed because none of Matches have the 'Request Advice' Outcome added. |
#    When I perform the "Request Transaction Information" key action on the WLM SEPA RT Alert Details screen
#    Then I assert that I see following error or warning message on Common NetReveal screen:
#      | NORDWLM017 - Action cannot be performed because none of Matches have the 'Request Information' Outcome added. |
#    When I perform the "Release" key action on the WLM SEPA RT Alert Details screen
#    Then I assert that screen ID of the page contains: "NORDWLM_SelectReasonMandatoryAndCommentMandatory_GetNext"
#    When I click button with label: "Cancel"
#    Then I assert that screen ID of the page contains: "NORDWLM__RTAlertDetails"
#    When I perform the "Request Review" key action on the WLM SEPA RT Alert Details screen
#    Then I assert that screen ID of the page contains: "WLM__SelectReasonAndComment_Edit"
#    When I click button with label: "Cancel"
#    Then I assert that screen ID of the page contains: "NORDWLM__RTAlertDetails"
#    And I am on Main Menu
#    And I log out
#
#  @95-4
#  @Positive
#  @EBE000320-2996
#  @EBE000320-3147
#  Scenario: Verify that after setting L3 Review Requested alert matches outcomes to "Permissible - Other" only "Release" and "Request Review" key actions can be performed
#    When I log into NetReveal as "L3 TSS Sanction Investigator SE group"
#    And I am on Main Menu
#    And I change alert statuses with at_txn_identifier value like "%EBE000320-2996%"
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Watch List Manager"
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value                    |
#      | Created Between (From) | 01/01/2000               |
#      | Data Source            | SWIFT_MX                 |
#      | Message ID             | %EBE000320-2996%outcome% |
#      | Active/Inactive        | Active                   |
#      | Status                 | L3 Review Requested      |
#      | Organization Unit      | Nordea Bank Sweden       |
#    And I open first alert from search results list on All Alerts screen
#    Then I assert that screen ID of the page contains: "RTAlertDetails"
#    When I set Outcome to "Sanctions: Permissible - Other" with comment "AT comment" and click Save button on Alert Details WLM SEPA screen
#    And I perform the "Cancel" key action on the WLM SEPA RT Alert Details screen
#    Then I assert that I see following error or warning message on Common NetReveal screen:
#      | NORDWLM008 - Action cannot be performed because none of Matches have the 'Cancel' Outcome added. |
#    When I perform the "Freeze" key action on the WLM SEPA RT Alert Details screen
#    Then I assert that I see following error or warning message on Common NetReveal screen:
#      | NORDWLM012 - Action cannot be performed because none of Matches have the 'Freeze' Outcome added. |
#    When I perform the "Request Advice" key action on the WLM SEPA RT Alert Details screen
#    Then I assert that I see following error or warning message on Common NetReveal screen:
#      | NORDWLM018 - Action cannot be performed because none of Matches have the 'Request Advice' Outcome added. |
#    When I perform the "Request Transaction Information" key action on the WLM SEPA RT Alert Details screen
#    Then I assert that I see following error or warning message on Common NetReveal screen:
#      | NORDWLM017 - Action cannot be performed because none of Matches have the 'Request Information' Outcome added. |
#    When I confirm the review for the first match in the All Matches table on the WLM SEPA RT Alert Details screen
#    And I perform the "Release" key action on the WLM SEPA RT Alert Details screen
#    Then I assert that screen ID of the page contains: "NORDWLM_SelectReasonMandatoryAndCommentMandatory_GetNext"
#    When I click button with label: "Cancel"
#    Then I assert that screen ID of the page contains: "NORDWLM__RTAlertDetails"
#    And I am on Main Menu
#    And I log out
#
#  @95-5
#  @Positive
#  @EBE000320-2996
#  @EBE000320-3147
#  Scenario: Verify that after setting L3 Advice Received alert matches outcomes to "Permissible - Other" only "Release" and "Request Review" key actions can be performed
#    When I log into NetReveal as "L3 TSS Sanction Investigator SE group"
#    And I am on Main Menu
#    And I change alert statuses with at_txn_identifier value like "%EBE000320-2996%"
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Watch List Manager"
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value                    |
#      | Created Between (From) | 01/01/2000               |
#      | Data Source            | SWIFT_MX                 |
#      | Message ID             | %EBE000320-2996%outcome% |
#      | Active/Inactive        | Active                   |
#      | Status                 | L3 Advice Received       |
#      | Organization Unit      | Nordea Bank Sweden       |
#    And I open first alert from search results list on All Alerts screen
#    Then I assert that screen ID of the page contains: "RTAlertDetails"
#    When I set Outcome to "Sanctions: Permissible - Other" with comment "AT comment" and click Save button on Alert Details WLM SEPA screen
#    And I perform the "Cancel" key action on the WLM SEPA RT Alert Details screen
#    Then I assert that I see following error or warning message on Common NetReveal screen:
#      | NORDWLM008 - Action cannot be performed because none of Matches have the 'Cancel' Outcome added. |
#    When I perform the "Freeze" key action on the WLM SEPA RT Alert Details screen
#    Then I assert that I see following error or warning message on Common NetReveal screen:
#      | NORDWLM012 - Action cannot be performed because none of Matches have the 'Freeze' Outcome added. |
#    When I perform the "Request Advice" key action on the WLM SEPA RT Alert Details screen
#    Then I assert that I see following error or warning message on Common NetReveal screen:
#      | NORDWLM018 - Action cannot be performed because none of Matches have the 'Request Advice' Outcome added. |
#    When I perform the "Request Transaction Information" key action on the WLM SEPA RT Alert Details screen
#    Then I assert that I see following error or warning message on Common NetReveal screen:
#      | NORDWLM017 - Action cannot be performed because none of Matches have the 'Request Information' Outcome added. |
#    When I perform the "Release" key action on the WLM SEPA RT Alert Details screen
#    Then I assert that screen ID of the page contains: "NORDWLM_SelectReasonMandatoryAndCommentMandatory_GetNext"
#    When I click button with label: "Cancel"
#    Then I assert that screen ID of the page contains: "NORDWLM__RTAlertDetails"
#    When I perform the "Request Review" key action on the WLM SEPA RT Alert Details screen
#    Then I assert that screen ID of the page contains: "WLM__SelectReasonAndComment_Edit"
#    When I click button with label: "Cancel"
#    Then I assert that screen ID of the page contains: "NORDWLM__RTAlertDetails"
#    And I am on Main Menu
#    And I log out
#
#  @95-6
#  @Positive
#  @EBE000320-2996
#  @EBE000320-3147
#  Scenario: Verify that after setting L3 Awaiting Information alert matches outcomes to "Permissible - Other" only "Release" and "Request Review" key actions can be performed
#    When I log into NetReveal as "L3 TSS Sanction Investigator SE group"
#    And I am on Main Menu
#    And I change alert statuses with at_txn_identifier value like "%EBE000320-2996%"
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Watch List Manager"
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value                    |
#      | Created Between (From) | 01/01/2000               |
#      | Data Source            | SWIFT_MX                 |
#      | Message ID             | %EBE000320-2996%outcome% |
#      | Active/Inactive        | Active                   |
#      | Status                 | L3 Awaiting Information  |
#      | Organization Unit      | Nordea Bank Sweden       |
#    And I open first alert from search results list on All Alerts screen
#    Then I assert that screen ID of the page contains: "RTAlertDetails"
#    When I set Outcome to "Sanctions: Permissible - Other" with comment "AT comment" and click Save button on Alert Details WLM SEPA screen
#    And I perform the "Cancel" key action on the WLM SEPA RT Alert Details screen
#    Then I assert that I see following error or warning message on Common NetReveal screen:
#      | NORDWLM008 - Action cannot be performed because none of Matches have the 'Cancel' Outcome added. |
#    When I perform the "Freeze" key action on the WLM SEPA RT Alert Details screen
#    Then I assert that I see following error or warning message on Common NetReveal screen:
#      | NORDWLM012 - Action cannot be performed because none of Matches have the 'Freeze' Outcome added. |
#    When I perform the "Request Advice" key action on the WLM SEPA RT Alert Details screen
#    Then I assert that I see following error or warning message on Common NetReveal screen:
#      | NORDWLM018 - Action cannot be performed because none of Matches have the 'Request Advice' Outcome added. |
#    When I perform the "Info Received" key action on the WLM SEPA RT Alert Details screen
#    Then I assert that screen ID of the page contains: "WLM__SelectReasonAndComment_Edit"
#    When I click button with label: "Cancel"
#    Then I assert that screen ID of the page contains: "NORDWLM__RTAlertDetails"
#    When I perform the "Release" key action on the WLM SEPA RT Alert Details screen
#    Then I assert that screen ID of the page contains: "NORDWLM_SelectReasonMandatoryAndCommentMandatory_GetNext"
#    When I click button with label: "Cancel"
#    Then I assert that screen ID of the page contains: "NORDWLM__RTAlertDetails"
#    When I perform the "Request Review" key action on the WLM SEPA RT Alert Details screen
#    Then I assert that screen ID of the page contains: "WLM__SelectReasonAndComment_Edit"
#    When I click button with label: "Cancel"
#    Then I assert that screen ID of the page contains: "NORDWLM__RTAlertDetails"
#    And I am on Main Menu
#    And I log out
#
#  @95-7
#  @Positive
#  @EBE000320-2996
#  @EBE000320-3147
#  Scenario: Verify that after setting L3 Awaiting Advice alert matches outcomes to "Permissible - Other" only "Release" and "Request Review" key actions can be performed
#    When I log into NetReveal as "L3 TSS Sanction Investigator SE group"
#    And I am on Main Menu
#    And I change alert statuses with at_txn_identifier value like "%EBE000320-2996%"
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Watch List Manager"
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value                    |
#      | Created Between (From) | 01/01/2000               |
#      | Data Source            | SWIFT_MX                 |
#      | Message ID             | %EBE000320-2996%outcome% |
#      | Active/Inactive        | Active                   |
#      | Status                 | L3 Awaiting Advice       |
#      | Organization Unit      | Nordea Bank Sweden       |
#    And I open first alert from search results list on All Alerts screen
#    Then I assert that screen ID of the page contains: "RTAlertDetails"
#    When I set Outcome to "Sanctions: Permissible - Other" with comment "AT comment" and click Save button on Alert Details WLM SEPA screen
#    And I perform the "Advice Received" key action on the WLM SEPA RT Alert Details screen
#    Then I assert that screen ID of the page contains: "WLM__SelectReasonAndComment_Edit"
#    When I click button with label: "Cancel"
#    Then I assert that screen ID of the page contains: "NORDWLM__RTAlertDetails"
#    And I am on Main Menu
#    And I log out
#
#  @95-8
#  @Negative
#  @EBE000320-2996
#  @EBE000320-3147
#  Scenario Outline: Verify that "Permissible - Other" outcome cannot be set by L1, L2 and L3 Fraud units (investigator, trainee) on L1, L2 alerts and L3 Fraud alerts
#    When I log into NetReveal as "<User>"
#    And I am on Main Menu
#    And I change alert statuses with at_txn_identifier value like "%EBE000320-2996%"
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Watch List Manager"
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value              |
#      | Created Between (From) | 01/01/2000         |
#      | Data Source            | SWIFT_MX           |
#      | Message ID             | <Message ID>       |
#      | Active/Inactive        | Active             |
#      | Status                 | <Statuses>         |
#      | Organization Unit      | Nordea Bank Sweden |
#    And I open first alert from search results list on All Alerts screen
#    Then I assert that screen ID of the page contains: "RTAlertDetails"
#    And I assert that Outcome dropdown does not contain following options on WLM SEPA Alert Details screen:
#      | Sanctions: Permissible - Other |
#    And I am on Main Menu
#    And I log out
#
#    Examples:
#      | User                         | Statuses                | Message ID                        |
#      | L1 TSS Investigator SE group | L1 New                  | %EBE000320-2996%negative%         |
#      | L1 TSS Investigator SE group | L1 Review Requested     | %EBE000320-2996%negative%         |
#      | L2 TSS Investigator SE group | L2 Awaiting Information | %EBE000320-2996%negative%         |
#      | L2 TSS Investigator SE group | L2 Information Received | %EBE000320-2996%negative%         |
#      | L2 TSS Investigator SE group | L2 Pending              | %EBE000320-2996%negative%         |
#      | L2 TSS Investigator SE group | L2 Review Requested     | %EBE000320-2996%negative%         |
#      | L1 TSS Trainee SE group      | L1 New                  | %EBE000320-2996%negative#trainee% |
#      | L1 TSS Trainee SE group      | L1 Review Requested     | %EBE000320-2996%negative#trainee% |
#      | L2 TSS Trainee SE group      | L2 Awaiting Information | %EBE000320-2996%negative#trainee% |
#      | L2 TSS Trainee SE group      | L2 Information Received | %EBE000320-2996%negative#trainee% |
#      | L2 TSS Trainee SE group      | L2 Pending              | %EBE000320-2996%negative#trainee% |
#      | L2 TSS Trainee SE group      | L2 Review Requested     | %EBE000320-2996%negative#trainee% |
#
#  @95-9
#  @Negative
#  @EBE000320-2996
#  @EBE000320-3147
#  Scenario Outline: Verify that "Permissible - Other" outcome cannot be set by L1, L2 and L3 Fraud units (investigator, trainee) on L1, L2 alerts and L3 Fraud alerts
#    When I log into NetReveal as "<User>"
#    And I am on Main Menu
#    And I change alert statuses with at_txn_identifier value like "%EBE000320-2996%"
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Watch List Manager"
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value              |
#      | Created Between (From) | 01/01/2000         |
#      | Data Source            | SWIFT_MX           |
#      | Message ID             | <Message ID>       |
#      | Active/Inactive        | Active             |
#      | Status                 | <Statuses>         |
#      | Organization Unit      | Nordea Bank Sweden |
#    And I open first alert from search results list on All Alerts screen
#    Then I assert that screen ID of the page contains: "RTAlertDetails"
#    When I set Outcome to "Sanctions: Permissible - Other" with comment "AT comment" and click Save button on Alert Details WLM SEPA screen
#    Then I assert that the "You are not a member of the group related to chosen outcome type (Sanctions/Fraud)" warning is displayed on the WLM SEPA RT Alert Details screen
#    And I am on Main Menu
#    And I log out
#
#    Examples:
#      | User                               | Statuses                | Message ID                             |
#      | L3 TSS Fraud Investigator SE group | L3 Advice Received      | %EBE000320-2996%negative#fraud%        |
#      | L3 TSS Fraud Investigator SE group | L3 Awaiting Advice      | %EBE000320-2996%negative#fraud%        |
#      | L3 TSS Fraud Investigator SE group | L3 Awaiting Information | %EBE000320-2996%negative#fraud%        |
#      | L3 TSS Fraud Investigator SE group | L3 Information Received | %EBE000320-2996%negative#fraud%        |
#      | L3 TSS Fraud Investigator SE group | L3 Pending              | %EBE000320-2996%negative#fraud%        |
#      | L3 TSS Fraud Investigator SE group | L3 Review Requested     | %EBE000320-2996%negative#fraud%        |
#      | L3 TSS Fraud Trainee SE group      | L3 Advice Received      | %EBE000320-2996%negative#fraudtrainee% |
#      | L3 TSS Fraud Trainee SE group      | L3 Awaiting Advice      | %EBE000320-2996%negative#fraudtrainee% |
#      | L3 TSS Fraud Trainee SE group      | L3 Awaiting Information | %EBE000320-2996%negative#fraudtrainee% |
#      | L3 TSS Fraud Trainee SE group      | L3 Information Received | %EBE000320-2996%negative#fraudtrainee% |
#      | L3 TSS Fraud Trainee SE group      | L3 Pending              | %EBE000320-2996%negative#fraudtrainee% |
#      | L3 TSS Fraud Trainee SE group      | L3 Review Requested     | %EBE000320-2996%negative#fraudtrainee% |
#
#  @95-10
#  @Regression
#  @EBE000320-2996
#  @EBE000320-3147
#  Scenario Outline: Verify that outcomes can be set for L3 Sanction alerts
#    When I log into NetReveal as "L3 TSS Sanction Investigator SE group"
#    And I am on Main Menu
#    And I change alert statuses with at_txn_identifier value like "%EBE000320-2996%"
#    And I open menu item: "Group Work->All Alerts"
#    And I switch All Alerts screen view to "Watch List Manager"
#    And I provide and submit a search criteria on All Alerts screen:
#      | field                  | value                     |
#      | Created Between (From) | 01/01/2000                |
#      | Data Source            | SWIFT_MX                  |
#      | Message ID             | %EBE000320-2996%positive% |
#      | Active/Inactive        | Active                    |
#      | Status                 | L3 Pending                |
#      | Organization Unit      | Nordea Bank Sweden        |
#    And I open first alert from search results list on All Alerts screen
#    Then I assert that screen ID of the page contains: "RTAlertDetails"
#    When I set Outcome to "<Outcome>" with comment "AT comment" and click Save button on Alert Details WLM SEPA screen
#    Then I assert that I do not see any error or warning message
#    And I am on Main Menu
#    And I log out
#
#    Examples:
#      | Outcome                                         |
#      | Sanctions: Pass - False Positive                |
#      | Sanctions: Pass - No US Nexus                   |
#      | Sanctions: Pass - Sectoral Sanction             |
#      | Sanctions: Pass - GFCC Exemption in Place       |
#      | Sanctions: Permissible - General Licence        |
#      | Sanctions: Permissible - Specific Licence       |
#      | Sanctions: Cancel - Company Policy              |
#      | Sanctions: Cancel - Sanctions Concern           |
#      | Sanctions: Cancel - Lack of Information         |
#      | Sanctions: Cancel - Payment Cancelation Request |
#      | Sanctions: Cancel - AML Concern                 |
#      | Sanctions: Cancel - Other Reason                |
#      | Sanctions: Freeze                               |
#      | Request Advice                                  |
#      | Request Information                             |