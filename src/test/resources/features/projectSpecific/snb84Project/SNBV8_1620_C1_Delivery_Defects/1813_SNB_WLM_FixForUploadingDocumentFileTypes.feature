#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=
#snb_qa1 -Dcucumber.filter.tags=@SNBv8_1813_FixForUploadingDocumentFileTypes

@SNBv8_1620_C1DeliveryDefects
@SNBv8_1813_FixForUploadingDocumentFileTypes

Feature: SNBV8-1813 - Fix for uploading document file types

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Adding and deleting documents with type: <docType>
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Alerts"
    And I change search view to "Watch List Manager" on All Alerts Page
    And I am providing and submitting a search criteria on All Alerts:
      | field           | value          |
      | Type/Sub-Type   | Operations WLM |
      | Date From       | 01/01/2000     |
      | Active/Inactive | Active         |
      | Status          | New            |
    And I select the first available alert on All Alerts Page
    And I navigate to "Attached Files" Tab in Content Tab on Alert Details Page
    And I click icon button with hint: "Attach File"
    # attach
    And I attach document with name "<fileName>.<docType>" without clicking Save button on Alert Details Page
    Then I assert that Error message "There was an error uploading the file: <fileName>.<docType>" is not visible on Alert Details Page
    When I click button with label: "Save"
    And I get first attached document name on Alert Details Page
    Then I assert that remembered document is present on Alert Details Page
    # delete
    When I delete first attached document using trash icon on Alert Details Page
    And I wait for end of the processing
    Then I assert that remembered document is deleted on Alert Details Page

    Examples:
      | user  | fileName | docType |
      | admin | test     | pdf     |
      | admin | test     | docx    |
      | admin | test     | doc     |
      | admin | test     | bmp     |
      | admin | TEST     | jpg     |
      | admin | testNew  | png     |
      | admin | test     | pptx    |
      | admin | test     | xls     |
      | admin | test     | xlsx    |
      | admin | eeg      | dat     |
      | admin | testNew  | gif     |
      | admin | test     | ppt     |
      | admin | test     | txt     |
      | admin | test     | zip     |
