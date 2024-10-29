#clean verify -Dcucumber.filter.tags=@SNBFeature9 -Dbrowser=chrome -Dapplication.environment=snb_qa293 -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -Dapplication.port=9080

@Background
@TestOnDemand102
@SNBFeature10
@screenshot

Feature: 10_orgUnitTesting
  Background:
    Given I open NetReveal Environment
  Scenario Outline: Verify if Org Units are set
    When I log into NetReveal as "<users>"
    And I am on Main Menu
    And I open menu item: "Administration->Authorisation->Organizational Units"
    Then I check for presence of the following orgunits

      | TOP   | Global Organization|Top level of bank Organization                                      |
      | SHA   | Shared             |Shared organization - accessible to all orgs (child of all children)|
      | GRO   | Group              |Highest Level of the Group of Banks (Parent for all children)       |
      | NA    | North America      |North America                                                       |
      | SA    | South America      |South America                                                       |
      | AP    | Asia Pacific       |Asia Pacific                                                        |
      | EUR   | Europe             |Europe                                                              |
      | SNBM  | SNB SSS Main       |Main SNB SSS Group                                                  |
      | SNBSSS| SNB SSS            |Customized SNB Top level Group                                      |
      | SNBDUB| Dubai              |Dubai                                                               |


    Examples:

      | users |
      | admin |