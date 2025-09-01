#mvn clean verify -Dcucumber.filter.tags="@SNBv8_1999_FixAttachmentDeletingOptionFromDocumentsSection" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@SNBv8_1620_C1DeliveryDefects
@SNBv8_1999_FixAttachmentDeletingOptionFromDocumentsSection

Feature: SNBV8-1999 - Fix attachment deleting option from Documents section

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Fix attachment deleting option from Documents section for "<type>"
    When I log into NetReveal as "<user1>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am providing and submitting a search criteria on All Alerts:
      | field             | value      |
      | Type/Sub-Type     | <type>     |
      | Date From         | 01/05/2025 |
      | Assignment Status | Unassigned |
      | Active/Inactive   | Active     |
      | Status            | New        |
    And I select the first not locked alert on All Alerts Page
    And I am getting Alert ID from main content on Alert Details Page
    And I click element by id: "WLM_ArchivedDocuments_New_EimInt_v47tab"
    And I click icon button with hint: "Add Document"
    # Attach a document
    And I attach document with name "<fileName>.<docType>" without clicking Save button on Alert Details Page
    Then I assert that Error message "There was an error uploading the file: <fileName>.<docType>" is not visible on Alert Details Page
    When I click button with label: "Save"
    # Assign to Supervisor
    #And I navigate to Alert Management on Alert Details Page
    And I am getting Alert ID from main content on Alert Details Page
    And I select key action "Assign" on Alert Details Page
    And I search and select for "<username2>" user in "<group2>" group on the Search EIM User Page
    And I add and save comment on the Reason and Comment page
    And I navigate to Alert Management on Alert Details Page
    And I am getting Alert ID from main content on Alert Details Page
    Then I assert that Alert is assigned to user "<assignedToUser2>" on Alert Details Page
    And I logout

    When I log into NetReveal as "<user2>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I am clearing search criteria on All Alerts Page
    And I am searching for an alert with a remembered id on All Alerts Page
    And I select the first not locked alert on All Alerts Page
    And I click element by id: "WLM_ArchivedDocuments_New_EimInt_v47tab"
    # Delete document
    When I delete first attached document using trash icon on Alert Details Page
    Then I assert that remembered document is deleted on Alert Details Page

    Examples:
      | user1            | user2          | username2                  | assignedToUser2                     | group2                       | fileName | docType | type           |
      | opsinvestigator  | opssupervisor  | SNB Operations Supervisor* | SNB Operations Supervisor Test User | Operations Supervisory Group | test     | txt     | Operations WLM |
      | ssuinvestigator  | ssusupervisor  | SSU Supervisor*            | SSU Supervisor Test User            | SSU Supervisory Group        | test     | txt     | SSU WLM        |
      | samainvestigator | samasupervisor | SNB SAMA Supervisor*       | SNB SAMA Supervisor Test User       | SAMA Supervisory Group       | test     | txt     | SAMA WLM       |
