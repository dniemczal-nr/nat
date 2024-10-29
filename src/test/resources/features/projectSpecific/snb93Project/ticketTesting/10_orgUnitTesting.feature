#clean verify -Dcucumber.filter.tags=@SNBFeature10 -Dbrowser=chrome -Dapplication.environment=snb_qa293 -Dapplication.hostname=snb93nds.qa2.ui.1.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Background
@TestOnDemand102
@SNBFeature10
@screenshot

Feature: 10_orgUnitTesting
  Background: I check org units
    Given I open NetReveal Environment

  Scenario Outline: Check if a given user can sign in to netreveal

    When I fetch orgunits from the database

    Then I check for presence of the following orgunits

      | TOP   | Global Organization|Top level of bank Organization                                      |Y|
      | SHA   | Shared             |Shared organization - accessible to all orgs (child of all children)|N|
      | GRO   | Group              |Highest Level of the Group of Banks (Parent for all children)       |N|
      | NA    | North America      |North America                                                       |N|
      | SA    | South America      |South America                                                       |N|
      | AP    | Asia Pacific       |Asia Pacific                                                        |N|
      | EUR   | Europe             |Europe                                                              |N|
      | SNBM  | SNB SSS Main       |Main SNB SSS Group                                                  |N|
      | SNBSSS| SNB SSS            |Customized SNB Top level Group                                      |N|
      | SNBDUB| Dubai              |Dubai                                                               |N|

    Examples: