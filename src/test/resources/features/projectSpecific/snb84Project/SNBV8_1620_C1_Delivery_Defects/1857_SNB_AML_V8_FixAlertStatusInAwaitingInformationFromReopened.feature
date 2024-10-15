#mvn clean verify -Dcucumber.filter.tags="@SNBv8_1857_2_FixAlertStatusInAwaitingInformation" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBv8_1620_C1DeliveryDefects
@SNBv8_1857_FixAlertStatusInAwaitingInformationFromReopened

Feature: Fix alert status in Awaiting Information

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Fix alert status in Awaiting Information test for user
    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value      |
      | Date From       | 01/01/2000 |
      | Active/Inactive | Active     |
      | Status          | Reopened   |
    And I select the first not locked alert on All Alerts Page
    And I am getting Alert ID from main content on Alert Details Page
    And I select key action "Assign" on Alert Details Page
    And I search and select for "<username1>" user in "<group1>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    And I am getting Alert ID from main content on Alert Details Page
    And I select key action "Request Info" on Alert Details Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Awaiting Information" on Alert Details Page
    And I navigate to Alert Management on Alert Details Page
    And I logout

    When I log into NetReveal as "<user2>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I search remembered Alert on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I select key action "Assign" on Alert Details Page
    And I search and select for "<username2>" user in "<group2>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    Then I assert that Alert is assigned to user "<assignedToUser2>" on Alert Details Page
    And I select key action "Assign" on Alert Details Page
    And I search and select for "<username1>" user in "<group1>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    Then I assert that Alert is assigned to user "<assignedToUser1>" on Alert Details Page
    And I logout

    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am clearing search criteria on All Alerts Page
    And I am searching for an alert with a remembered id on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I select key action "Info Received" on Alert Details Page
    And I add and save comment on the Reason and Comment page
    Then I assert that Alert status is "Reopened" on Alert Details Page
    And I navigate to Alert Management on Alert Details Page
    And I logout

    Examples:
<<<<<<< HEAD:src/test/resources/features/projectSpecific/snb84Project/SNBV8_1620_C1_Delivery_Defects/1857_2_SNB_AML_V8_FixAlertStatusInAwaitingInformation.feature
      | user1              | user2             | username1                      | assignedToUser1                      | username2                     | assignedToUser2                     | group1                         | group2                |
      | ssuinvestigator    | ssusupervisor     | SNB SSU Investigator Test User | SNB SSU Investigator Test User       | SSU Supervisor Test User      | SSU Supervisor Test User            | SSU Investigation Group        | SSU Supervisory Group |
      #| samainvestigator   | samasupervisor    | SNB SAMA Investigator Test User| SNB SAMA Investigator Test User      | SNB SAMA Supervisor Test User | SNB SAMA Supervisor Test User       | SAMA Investigation Group       | SAMA Supervisory Group |
      #| sanctinvestigator  | sanctsupervisor   | SNB Sanctions Investigator*    | SNB Sanctions Investigator Test User | SNB Sanctions Supervisor*     | SNB Sanctions Supervisor Test User  | Sanctions Investigation Group  | Sanctions Supervisory Group |
      #| opsinvestigator    | opssupervisor     | SNB Ops Investigator*          | SNB Ops Investigator Test User       | SNB Operations Supervisor*    | SNB Operations Supervisor Test User | Operations Investigation Group | Operations Supervisory Group |
=======
      | user1             | user2           | username1                             | username2                           | group1                         | group2                       |
      | ssuinvestigator   | ssusupervisor   | SNB SSU Investigator Test User        | SSU Supervisor Test User            | SSU Investigation Group        | SSU Supervisory Group        |
      | samainvestigator  | samasupervisor  | SNB SAMA Investigator Test User       | SNB SAMA Supervisor Test User       | SAMA Investigation Group       | SAMA Supervisory Group       |
      | sanctinvestigator | sanctsupervisor | SNB Sanctions Investigator Test Users | SNB Sanctions Supervisor Test User  | Sanctions Investigation Group  | Sanctions Supervisory Group  |
      | opsinvestigator   | opssupervisor   | SNB Ops Investigator Test User        | SNB Operations Supervisor Test User | Operations Investigation Group | Operations Supervisory Group |
>>>>>>> 64bcb53ac1d212b0738e813842bed9d435b21e4b:src/test/resources/features/projectSpecific/snb84Project/SNBV8_1620_C1_Delivery_Defects/1857_SNB_AML_V8_FixAlertStatusInAwaitingInformationFromReopened.feature
