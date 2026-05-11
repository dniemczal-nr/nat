#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-905 -Dheadless=false

@VMNRUPGRX-905
@aml_regression
@aml_regression_set_01
@full_regression

Feature: [VMNRUPGRX-905] - Changes required to Customer Segment mapping - Scenario Manager

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified elements in Customer Segment are displayed
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - AML Suspicious Activity->Scenario Manager"
    And I wait here for: "10" seconds
    And I click on element with XPath: ".//a[text()='Development']"
    And I click on element with XPath: ".//th[span[text()='ID']]"
    And I click on element with XPath: ".//th[span[text()='ID']]"
    And I click first link that contains text "Configuration"
    And I wait here for: "10" seconds
    And I click on element with XPath: ".//a[text()='Parameters']"
    And I click button with label: "Start Editing"
    And I wait here for: "2" seconds
    And I click on element with XPath: "(//div[contains(@class, 'segmentation-2') and contains(@class, 'dropdown')])[3]"
    Then I see only following values in dropdown field at "(//div[contains(@class, 'segmentation-2') and contains(@class, 'dropdown')])[3]//select"
      | National Sectors                          |
      | Private Banking                           |
      | Personal                                  |
      | Small Business – Business Direct (Large)  |
      | Strategic Finance                         |
      | Unknown Segment                           |
      | Small Business – Business Direct (Medium) |
      | Regional Business Banking                 |
      | Default                                   |
      | NAB                                       |
      | Structured Finance                        |
      | Small Business – Coronavirus Support Team |
      | Excluded (Legacy Q6 codes)                |
      | Small Business – Business Direct (Small)  |
    And I click button with label: "Finish Editing"
    And I logout

    Examples:
      | user                |
      | test_lpe_risksysmgr |
