#mvn clean verify -Dcucumber.filter.tags="@AUV9-769" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@AIB_Disclosures
@AUV9-2222

Feature: Disclosures - Subject - AUV9-2222 - Check if NCA Disclosures Count works properly

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if NCA Disclosures Count works properly
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Back Office->Subjects->Customers"
    And I am searching customer by Customer ID "CUST-2276_RT_C-04" on Customers Page
    And I navigate to "Cases" tab on Customer Details Page
    And I click create case button on in Case tab on Subject Page
    And I create case with following data and save:
    And I select key action "Create NCA Disclosure" on Case Details Page
    And I select first value from dropdown list with name: "Main Subject"
    And I click all "Validate and Save" in step 2


    Examples:
      | user  |
      | admin |