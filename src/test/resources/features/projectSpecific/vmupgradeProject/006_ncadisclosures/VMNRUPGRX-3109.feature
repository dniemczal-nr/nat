#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-3109 -Dheadless=false

@VMNRUPGRX-3109
@ncadisclosures_regression
@ncadisclosures_regression_set_05
@full_regression

Feature: [VMNRUPGRX-3109] - Group Work -> All Disclosures -> Under View -> Click on Audit log -> Able to see some backend options in Action LOV

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified actions are displayed
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    #Looking for action Update DAML Response
    And I am providing and submitting a search criteria on All Disclosures:
      | field             | value           |
      | Created Date From | 01/01/2015      |
      | Disclosure Type   | PoCA            |
      | Disclosure Status | Awaiting DAML   |
      | Org Unit          | Virgin Money UK |
    And I select the first available case to see audit log on All Disclosures Page
    Then I assert that all values in dropdown field "ACTION_ID" are among the following values
      | Approve Disclosure      |
      | Create NCA Disclosure   |
      | Enter Moratorium Period |
      | NCA Errors              |
      | Re-Send File Manually   |
      | Send File               |
      | Send for Approval       |
      | Update DAML Response    |
      | Update SAR Id           |
    When I click element by id: "back"
    #Looking for action Enter Moratorium Period
    And I am providing and submitting a search criteria on All Disclosures:
      | field             | value           |
      | Created Date From | 01/01/2015      |
      | Disclosure Type   | PoCA            |
      | Disclosure Status | DAML Declined   |
      | Org Unit          | Virgin Money UK |
    And I select the first available case to see audit log on All Disclosures Page
    Then I assert that all values in dropdown field "ACTION_ID" are among the following values
      | Approve Disclosure      |
      | Create NCA Disclosure   |
      | Enter Moratorium Period |
      | NCA Errors              |
      | Re-Send File Manually   |
      | Send File               |
      | Send for Approval       |
      | Update DAML Response    |
      | Update SAR Id           |
    When I click element by id: "back"
    #Looking for action Update Moratorium Response
    And I am providing and submitting a search criteria on All Disclosures:
      | field             | value           |
      | Created Date From | 01/01/2015      |
      | Disclosure Type   | PoCA            |
      | Disclosure Status | Moratorium      |
      | Org Unit          | Virgin Money UK |
    And I select the first available case to see audit log on All Disclosures Page
    Then I assert that all values in dropdown field "ACTION_ID" are among the following values
      | Approve Disclosure      |
      | Create NCA Disclosure   |
      | Enter Moratorium Period |
      | NCA Errors              |
      | Re-Send File Manually   |
      | Send File               |
      | Send for Approval       |
      | Update DAML Response    |
      | Update SAR Id           |
    And I logout

    Examples:
      | user                |
      | test_lpe_risksysmgr |
