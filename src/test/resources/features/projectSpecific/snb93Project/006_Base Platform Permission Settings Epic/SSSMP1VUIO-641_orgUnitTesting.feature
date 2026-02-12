#clean verify -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.environment=snb_qa93 -Dcucumber.filter.tags=@SSSMP1VUIO-641 -Dheadless=false



@snb_apps_93
@SSSMP1VUIO-641
@snb_apps_93_1.1.0
@snb_apps_93_006

Feature: SSSMP1VUIO-641- Test the organization unit presence

  Background:
    Given I open NetReveal Environment

  Scenario Outline: Verify orgunits config is set properly

    When I fetch orgunits from the database

    Then I check for presence of the following orgunits

      | TOP    | Global Organization | Top level of bank Organization                                       | Y |
      | SHA    | Shared              | Shared organization - accessible to all orgs (child of all children) | N |
      | GRO    | Group               | Highest Level of the Group of Banks (Parent for all children)        | N |
      | NA     | North America       | North America                                                        | N |
      | SA     | South America       | South America                                                        | N |
      | AP     | Asia Pacific        | Asia Pacific                                                         | N |
      | EUR    | Europe              | Europe                                                               | N |
      | SNBM   | SNB SSS Main        | Main SNB SSS Group                                                   | N |
      | SNBSSS | SNB SSS             | Customized SNB Top level Group                                       | N |
      | SNBDUB | Dubai               | Dubai                                                                | N |

    Examples:

      | user  |
      | admin |