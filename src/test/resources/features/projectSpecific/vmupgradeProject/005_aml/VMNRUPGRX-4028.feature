#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-4028" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-4028
@aml_regression
@aml_regression_set_03
@full_regression

Feature: [NU-2623] AML rules validated but failed on Alerting.

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if AML rules validated but failed on Alerting.
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Scenario Manager - AML Suspicious Activity->Scenario Manager"
    And I click on the sort icon in the "Status" column
    And I select first checkbox in the table with class : "sm-configurations-table"
    And I click on element with XPath: "//div[contains(@class,'panel')]//button[@title='Copy configuration']"
    And I click element by text: "Create copy"
    Then I assert that I can see any element with the following texts
      | Configuration Copied Successfully |
    When I click link with title: "Development"
    And I click first link that contains text "Configuration"
    And I click button with label: "Start Editing"
    And I click on element with XPath: "//ul[@class='nav nav-tabs col-md-2']//button[normalize-space()='General']"
    And I click on element with XPath: "//ul[contains(@class, 'cs-selectable-list')]//li[2]/button/span"
    Then The list with selector "ul.cs-selectable-list" should not contain "FORMAT"
    When I click link with title: "Profiling"
    And I click on element with XPath: "//*[@id='syntax-help-content-helpSyntaxDetection-ProfilingTab']/div/div/ul/li[3]/button"
    And I click on element with XPath: "//*[@id='syntax-help-content-helpSyntaxDetection-ProfilingTab']//ul[contains(@class,'cs-selectable-list')]/li[2]/button/span[@class='qb-value']"
    Then The list with selector "ul.cs-selectable-list" should not contain "FORMAT"
    When I click link with title: "Detection"
    And I click on element with XPath: "//*[@id='syntax-help-content-helpSyntaxDetection-DetectionTab']//ul[contains(@class,'nav-tabs')]//button[normalize-space()='General']"
    And I click on element with XPath: "//*[@id='syntax-help-content-helpSyntaxDetection-DetectionTab']//ul[contains(@class,'cs-selectable-list')][1]/li[2]/button/span[@class='qb-value']"
    Then The list with selector "ul.cs-selectable-list" should not contain "FORMAT"
    When I click link with title: "Data Labels"
    And I click button with label: "Add data label"
    And I enter value: "TestDataLabelTz" to text field with Id: "modal-add-data-label-name"
    And I click element by text: "Add"
    And I click on element with XPath: "//*[@id='collapse-Transaction-accordion-DataLabel']//button[normalize-space()='TestDataLabelTz']"
    And I enter value: "test" to text field with Id: "description"
    And I enter hardcoded value to the field with xpath "//textarea[@id='definition']"
    And I click on element with XPath: "//button[contains(@class,'btn-success') and text()='Update']"
    And I click on element with XPath: "//div[contains(@class, 'sm-view-edit-mode-toolbar')]//span[normalize-space(text())='Check Config']"
    And I click element by id: "review-errors"
    Then I assert that I can see any error span in the modal with the following texts
      | Unknown function: FORMAT |
    When I click on element with XPath: "//*[@id='modal-configuration-error-details']/div[1]/button/span"
    And I click on element with XPath: "//*[@id='collapse-Transaction-accordion-DataLabel']//button[normalize-space()='HighRisk']"
    And I enter hardcoded value to the field with xpath "//textarea[@id='definition']"
    And I click on element with XPath: "//button[contains(@class,'btn-success') and text()='Update']"
    And I click element by id: "review-errors"
    Then I assert that I can see any error span in the modal with the following texts
      | Unknown function: FORMAT |
    When I click on element with XPath: "//*[@id='modal-configuration-error-details']/div[1]/button/span"
    And I click link with title: "Detection"
    And I click button with label: "Add detection scenario"
    And I enter value: "TestDetectionTz" to text field with Id: "modal-add-detection-name"
    And I click element by text: "Add"
    And I click on element with XPath: "//div[@id='collapse-Transaction-accordion-Detection']//button[normalize-space(text())='TestDetectionTz']"
    And I enter value: "Cash" to text field with Xpath: "//textarea[@id='detection-high-risk-definition-form-data-labels']"
    And I enter hardcoded detection scenario value to the field with xpath "//textarea[@id='detection-high-risk-definition-form-definition']"
    And I wait here for: "3" seconds
    And I click on element with XPath: "//*[@id='tabs-detection']/div/div/div[2]/div[2]/div[1]/button[2]"
    And I click link with title: "Info and Weight"
    And I enter value: "test" to text field with Xpath: "//textarea[@id='detection-high-risk-info-weight-form-info']"
    And I enter value: "1" to text field with Xpath: "//textarea[@id='detection-high-risk-info-weight-weight']"
    And I wait here for: "3" seconds
    And I click on element with XPath: "//*[@id='tabs-detection']/div/div/div[2]/div[2]/div[1]/button[2]"
    And I click element by id: "review-errors"
    Then I assert that I can see any error span in the modal with the following texts
      | Scenarios                |
      | Unknown function: FORMAT |
    And I click on element with XPath: "//*[@id='modal-configuration-error-details']/div[1]/button/span"
    And I click button with label: "Finish Editing"
    And I click button with label: "Discard"
    And I click button with label: "Discard"
    And I logout

    Examples:
      | user  |
      | admin |

