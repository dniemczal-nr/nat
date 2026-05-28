#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=vm_qa28 -Dcucumber.filter.tags=@VMNRUPGRX-907 -Dheadless=false

@VMNRUPGRX-907
@ncadisclosures_regression2
@ncadisclosures_regression_set_01
@full_regression

Feature: [VMNRUPGRX-907] - ADD NEW ACTIVE WORKFLOW STATUS CODES

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Check if specified elements are displayed
    When I log into NetReveal as "<user>"
    And I am on Main Menu
    And I open menu item: "Group Work->All Disclosures"
    And I click element by id: "DISC_SearchDiscSupplementaryRegion_1"
    Then I see following values in dropdown field
      | VALUE                             | DROPDOWN FIELD NAME |
      | Approved                          | STATUS_ID           |
      | Awaiting DAML                     | STATUS_ID           |
      | DAML Assumed                      | STATUS_ID           |
      | DAML Declined                     | STATUS_ID           |
      | DAML Declined - Asset Restriction | STATUS_ID           |
      | DAML Granted                      | STATUS_ID           |
      | Disclosure Deleted                | STATUS_ID           |
      | Moratorium                        | STATUS_ID           |
      | NCA Failure                       | STATUS_ID           |
      | NCA Rework Required               | STATUS_ID           |
      | New                               | STATUS_ID           |
      | Pending Approval                  | STATUS_ID           |
      | Rejected - Overturned             | STATUS_ID           |
      | Reported And Closed               | STATUS_ID           |
      | Rework Required                   | STATUS_ID           |
      | Submitted                         | STATUS_ID           |
    And I logout

    Examples:
      | user                |
      | test_lpe_risksysmgr |
