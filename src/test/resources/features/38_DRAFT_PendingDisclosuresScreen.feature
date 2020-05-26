#
#  @38-2
#  @Positive
#  @Disclosures
#  @DeclineActionOnDisclosures
#  @Functional
#  @ignore
#  @draft
#  @NetReveal
#  @P2
#  @EBE000320-1218
#  Scenario: Verify that user with role AML Supervisor is able to perform 'Decline' mass action on Pending Disclosures
#    When I log into NetReveal as "AML Supervisor"
#    And I am on Main Menu
#    And I open menu item: "My Work->My Disclosures->Pending"
#    Then I assert that screen ID of the page contains: "MyDisclosuresList"
#    When I save Disclosure ID values for first "1" disclosures on My Pending Disclosures screen
#    And I select check box for first "1" disclosures on My Pending Disclosures screen
#    And I click on "Decline" action button on My Pending Disclosures screen
#    Then I assert that screen ID of the page contains: "DeclineDisclosure"
#    When I select "More investigation required" from Reason dropdown on Decline Disclosure screen
#    And I enter a comment "automated test for decline disclosure" and submit on Decline Disclosure screen
#    Then I assert that workflow action is completed successfully on Common NetReveal screen
#    When I am on Main Menu
#    And I open menu item: "Group Work-> All Disclosures"
#    And I search for saved Disclosures IDs and I assert their disclosure status is "Disclosure Declined" on Search Disclosures screen
#    And I search for saved Disclosures IDs and I assert their cases statuses are "Under Investigation" on Case Details screen
#    When I search for saved Disclosures IDs and I save user credentials of creator on Search Disclosures screen
#    And I click on "My Notifications" button on Search Disclosures screen
#    And I click on Sent Items button on My Notifications screen
#    Then I assert that notification was sent to saved user credentials on Sent Notifications creen
#    And I assert that sent notifications contains "automated test for decline disclosure" text on Sent Notifications/Sent Notifications Details screen
#    When I am on Main Menu
#    And I log out
#
#  @38-3
#  @Positive
#  @Disclosures
#  @ApproveActionOnDisclosures
#  @Functional
#  @ignore
#  @draft
#  @NetReveal
#  @P2
#  @EBE000320-1218
#  Scenario: Verify that user with role AML Supervisor is able to perform 'Approve' mass action on Pending Disclosures
#    When I log into NetReveal as "AML Supervisor"
#    And I am on Main Menu
#    And I open menu item: "My Work->My Disclosures->Pending"
#    Then I assert that screen ID of the page contains: "MyDisclosuresList"
#    When I save Disclosure ID values for first "1" disclosures on My Pending Disclosures screen
#    And I select check box for first "1" disclosures on My Pending Disclosures screen
#    And I click on "Approve" action button on My Pending Disclosures screen
#    Then I assert that screen ID of the page contains: "ApproveDisclosure"
#    When I select "More investigation required" from Reason dropdown on Approve Disclosure screen
#    And I enter a comment "automated test for approve disclosure" and submit on Approves creen
#    Then I assert that workflow action is completed successfully on Common NetReveal screen
#    When I am on Main Menu
#    And I open menu item: "Group Work-> All Disclosures"
#    And I search for saved Disclosures IDs and I assert their disclosure status is "Disclosure Approved" on Search Disclosures screen
#    And I search for saved Disclosures IDs and I assert their cases statuses are "Disclosure Review" on Case Details screen
#    When I search for saved Disclosures IDs and I save user credentials of creator on Search Disclosures screen
#    And I click on "My Notifications" button on Search Disclosures screen
#    And I click on Sent Items button on My Notifications screen
#    Then I assert that notification was sent to saved user credentials on Sent Notifications creen
#    And I assert that sent notifications contains "automated test for approve disclosure" text on Sent Notifications/Sent Notifications Details screen
#    When I am on Main Menu
#    And I log out

#  @38-5
#  @Negative
#  @Disclosures
#  @Functional
#  @ignore
#  @NetReveal
#  @P2
#  @EBE000320-1218
#  Scenario: Verify that user with role AML Investigator is not able to access Pending Disclosures screen
#    When I log into NetReveal as "AML Investigator"
#    And I am on Main Menu
#    And I open menu item: "My Work->My Disclosures->Pending"
#    Then I assert that screen ID of the page does not contain: "MyDisclosuresList"
#    And I assert error message with text: "XXX" is present on Common NetReveal screen
#    When I am on Main Menu
#    And I log out