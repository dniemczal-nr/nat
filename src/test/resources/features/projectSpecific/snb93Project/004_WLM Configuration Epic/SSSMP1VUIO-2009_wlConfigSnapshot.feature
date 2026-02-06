#clean verify -Dcucumber.filter.tags=@SSSMP1VUIO-636 -Dbrowser=chrome -Dapplication.environment=snb_qa293 -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true


@Background

@snb_apps_93
@SSSMP1VUIO-2009
@snb_apps_93_2.0.0
@snb_apps_93_004

Feature: SSSMP1VUIO-2009 - Creation and Publishing of Watchlist Config Snapshot

  Background:
    Given I open NetReveal Environment

  Scenario: Creation and Publishing of Watchlist Config Snapshot

    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Watchlist Manager->Administration->Model Repository"
    And I click button with label: "Create Snapshot"
    And I wait for end of the processing
    And I enter random value to text field with Id: "SYSWLMAP_Create_SnapshotPopUp__SYSWLMAP_NewModelName" and store it
    And I click on checkbox with name: "All Data Source"
    And I enter value: "NATTestDescription1" to text field with Id: "SYSWLMAP_Create_SnapshotPopUp__SYSWLMAP_NewModelDesc"
    And I click button with label: "Create"
    Then I assert that I can see any element with the following texts
      | REMEMBERED          |
      | NATTestDescription1 |
    When I click button with label: "popup_SYSWLMAP_ProcessingGroupsrow0__SYSWLMAP_Model_Publish__SYSWLMAP_PublishModel"
    And I select last value from dropdown list name: "MODEL_ID" in the popup with id: "screenPopupContainer"
    And I click button with label: "Publish"
    And I wait for end of the processing
    Then I assert that word "REMEMBERED" is in the same row as "Currently in Use"
