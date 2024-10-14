@all
@common
@P2
@Common_XMLParsingIssue
Feature: [DNBPLATMIG-6194] XML Parsing issue (pipe symbol)

  Background:
    Given I open environment

  @DNBPLATMIG-6194
  Scenario Outline: Send message
    When I log into application by login: "<login>" and password: "<password>"
    And I send "1" number of messages with name: "<messageName>"
    And I logout from application

    Examples:
      | login | password | messageName  |
      | admin | password | DNBPLATMIG_6194_message_pipe.xml |

    @DNBPLATMIG-6194
    Scenario: Display verification on Customer CDD Risk History
      When I log into application by login: "admin" and password: "password"
      And I go to Customer with id: "929245459"
      And I click on tab with label: "CDD Risk"
      And I click on link in row: "1" in field "cell_DNB_XML_Report" in section name: "Customer CDD Risk History"
      Then I see text: "Test for norwegian characters: Æ, Ø, Å, æ, ø, å and ampersant & and pipe (;) characaters." in section: "XML Message Content"
      And I see text: "The special characters: Æ, Ø, Å, æ, ø, å and & and pipe (;), %, @, $, %, ^, 2*2, 4/2 characaters." in section: "XML Message Content"