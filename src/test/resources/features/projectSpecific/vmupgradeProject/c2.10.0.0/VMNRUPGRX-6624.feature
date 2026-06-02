#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-6624" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-6624

Feature: [VMNRUPGRX-6624] Cases historical details screen - attachments should have date and time.

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Cases historical details screen - attachments should have date and time.
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    Then I open menu item: "Group Work->Historical Data->Search for Historical Cases"
    And I enter value: "C%" to text field with Id: "VMRO_EIM_HistCasesSearch__VMRO_EIM_HistCasesSearch_CaseIdentifier"
    And I click button with label: "Submit"
    And I wait here for: "3" seconds
    Then I see section with name: "Matching Cases"
    When I click on element with XPath: "//tr[td[contains(@class,'NUM_ALERTS') and normalize-space()='1']]//td[contains(@class,'CASE_IDENTIFIER')]//a"
    And I wait here for: "2" seconds
    Then I assert that I can see any button with the following XPath "(//div[contains(.,'Attachments')]//table//tr/td[1][contains(normalize-space(.),':')])[1]"

    Examples:
      | user  |
      | admin |
    