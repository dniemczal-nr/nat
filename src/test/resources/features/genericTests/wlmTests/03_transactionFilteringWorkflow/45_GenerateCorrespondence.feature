#mvn clean verify -Dcucumber.filter.tags="@45_GenerateCorrespondence" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Wlm
@WlmAlerts
@WlmTf
@45_GenerateCorrespondence
@TESTAUTOAI-644
@JenkinsBG

Feature: WLM - TF - 044 - Case - Generate Correspondence

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Generate Correspondence for selected Customer on Case Details Page
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "My Work->My Cases->Create Case"
    And I create a new WLM case with following data and save
      | field             | value                 |
      | Name              | Create Case Test      |
      | Description       | Beast Create Case     |
      | Type/Sub-Type     | Transaction Filtering |
      | Organization Unit | Group                 |
    Then I see successfully created Case on case Details Page
    When I navigate to "Subjects" tab on Case Details Page
    And I navigate to "Customers" Tab in Subjects Tab on Case Details Page
    And I unlink all listed entities from Case on Case Details Page
    And I link Customer to current Case in Customers tab on Case Details Page
    Then I assert that remembered Customer is present on Case Details Page
    When I select first entity checkbox on Case Details Page
    And I Generate Correspondence using "Attestation" template for selected Customer on Case Details Page
    Then I assert that new Correspondence with "Attestation" template is generated on Case Details Page

    Examples:
      | user  |
      | admin |