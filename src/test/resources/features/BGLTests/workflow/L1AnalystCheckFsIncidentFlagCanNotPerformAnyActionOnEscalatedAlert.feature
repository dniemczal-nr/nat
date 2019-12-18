#mvn clean verify -Dtags="@L1AnalystCheckFsIncidentFlagCanNotPerformAnyActionOnEscalatedAlert" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@L1AnalystCheckFsIncidentFlagCanNotPerformAnyActionOnEscalatedAlert
@EBE000407-213
@EBE000407-214
@EBE000407-218
@BGL
@workflow
@todo
  #todo: wkow - weryfikacja i poprawka

Feature: L1 Analyst, check Fs Incident flag, can not perform any action
  Alert requirements for EBE000407-213: CA Sensitive, customer has no ongoing case customer case,
  no Fs incident customer, no employee of the bank customer(noEOB customer)
  Alert requirements for EBE000407-214: CA Sensitive, customer has no ongoing case customer case,
  no Fs incident customer, employee of the bank customer(EoB customer)
  Alert requirements for EBE000407-218: CA Non Sensitive, customer has no ongoing case customer case,
  no Fs incident customer,no employee of the bank customer(noEOB customer)

  Background:
    Given I open NetReveal Environment

  Scenario: L1 Analyst, check ca sensitive alert properties,fs flag and L1 can not perform any action (noEOB customer)
    When I find in database alert: ca sensitive, automated, customer; no ongoing cases, with Fs incident no employee of a bank
    And I log into NetReveal as "l1_analyst_commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for an alert with ID on all alerts page
    Then I assert that the alert properties are correct:
      | Type/sub-type | CA Sensitive         |
      | Status        | Escalated            |
      | AssignedTo    | Tech L2 Investigator |
      #| Fs incident flag | Yes                  |
    And I assert that user can not perform any action on alert
    And I am on Main Menu
    And I am logging out

  Scenario: L1 Analyst, check ca sensitive alert properties,fs flag and L1 can not perform any action (EOB customer)
    When I find in database alert: ca sensitive, automated, customer; no ongoing cases, with Fs incident, employee of a bank
    And I log into NetReveal as "l1_analyst_commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for an alert with ID on all alerts page
    Then I assert that the alert properties are correct:
      | Type/sub-type | CA Sensitive         |
      | Status        | Escalated            |
      | AssignedTo    | Tech L2 Investigator |
     # | Fs incident flag | Yes                  |
    And I assert that user can not perform any action on alert
    And I am on Main Menu
    And I am logging out

  Scenario: L1 Analyst, check ca sensitive alert properties,fs flag and L1 can not perform any action (noEOB customer)
    When I find in database alert: ca non sensitive, automated, customer; no ongoing cases, with Fs incident no employee of a bank
    And I log into NetReveal as "l1_analyst_commercial"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am searching for an alert with ID on all alerts page
    Then I assert that the alert properties are correct:
      | Type/sub-type | CA - Non Sensitive   |
      | Status        | Escalated            |
      | AssignedTo    | Tech L2 Investigator |
      #| Fs incident flag | Yes                  |
    And I assert that user can not perform any action on alert
    And I am on Main Menu
    And I am logging out
















