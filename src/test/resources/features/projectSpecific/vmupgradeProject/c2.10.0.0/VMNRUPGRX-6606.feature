#mvn clean verify -Dcucumber.filter.tags="@VMNRUPGRX-6606" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@VMNRUPGRX-6606

Feature: [VMNRUPGRX-6606] Disc-ref section is having mismatch for 3 fields in caption & for 'Disclosure Date' caption, field formatter is not present in Del08 document.

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Disc-ref section is having mismatch for 3 fields in caption & for 'Disclosure Date' caption , field formatter is not present in Del08 document.
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->Historical Data->Search for Historical Cases"
    When I enter value: "C%" to text field with Id: "VMRO_EIM_HistCasesSearch__VMRO_EIM_HistCasesSearch_CaseIdentifier"
    Then I click button with label: "Submit"
    And I wait here for: "3" seconds
    Then I see section with name: "Matching Cases"
    And I click on element with XPath: "//tr[td[contains(@class,'STATUS') and normalize-space()='Disclosure In Progress']]//td[contains(@class,'CASE_IDENTIFIER')]//a"
    When I click on element with XPath: "(//table[contains(@id,'DisclosureDetails_listTable')]//td[contains(@class,'DisclosureId')]//a)[1]"
    Then I assert that I can see any element with the following texts
      | Related URN 1 |
      | Related URN 2 |
      | Related URN 3 |

    Examples:
      | user  |
      | admin |
