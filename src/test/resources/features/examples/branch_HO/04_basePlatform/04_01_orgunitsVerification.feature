#mvn clean verify -Dcucumber.filter.tags=@T3_04_01 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3BasePlatform
@ISPT3_branch_HO_04_basePlatform
@ISPT3_branch_HO_04_basePlatform_04_01
@ignore
Feature: 04 Base platform - 01 - Orgunit configuration

  Background:
    Given I open NetReveal Environment

  Scenario: Check if a given user can sign in to netreveal
    When I fetch orgunits from the database
    Then I check for presence of the following orgunits
      | 0306900000 | Intesa Sanpaolo               | Intesa Sanpaolo Head Office                                          |
      | 0329600000 | Fideuram                      | Fideuram                                                             |
      | 0323900000 | ISP Private Banking           | ISP Private Banking                                                  |
      | 0338500000 | ISYBank                       | ISYBank                                                              |
      | 3233400000 | Prestitalia                   | Prestitalia                                                          |
      | 7002000000 | Acantus                       | Acantus                                                              |
      | 0306908685 | ISP-London                    | ISP-London                                                           |
      | 0306909034 | ISP-Paris                     | ISP-Paris                                                            |
      | 0306900791 | ISP-Francoforte               | ISP-Francoforte                                                      |
      | 0306900871 | ISP-Madrid                    | ISP-Madrid                                                           |
      | 0306900797 | ISP-Singapore                 | ISP-Singapore                                                        |
      | 0306900788 | ISP-Tokyo                     | ISP-Tokyo                                                            |
      | 0306903706 | ISP-Varsavia                  | ISP-Varsavia                                                         |
      | 1153700000 | ISP-Luxembourg                | ISP-Luxembourg                                                       |
      | 0306914336 | ISP-Doha                      | ISP-Doha                                                             |
      | 0306909035 | ISP-Dubai                     | ISP-Dubai                                                            |
      | 0306914334 | ISP-Abu Dhabi                 | ISP-Abu Dhabi                                                        |
      | 0306921222 | ISP-Brazil                    | ISP-Brazil                                                           |
      | 0306908684 | ISP-New York                  | ISP-New York                                                         |
      | 0306908681 | ISP-Hong Kong                 | ISP-Hong Kong                                                        |
      | 0306921644 | ISP-Sydney                    | ISP-Sydney                                                           |
      | 0306908683 | ISP-Shanghai                  | ISP-Shanghai                                                         |
      | 0306936865 | ISP-Amsterdam                 | ISP-Amsterdam                                                        |
      | 0306911536 | ISP-Dublin                    | ISP-Dublin                                                           |
      | 0003800000 | BIB Banca Intesa Beograd      | BIB Banca Intesa Beograd                                             |
      | 8003000000 | BIH Intesa Sanpaolo Banka     | BIH Intesa Sanpaolo Banka                                            |
      | 8003100000 | CIB Bank                      | CIB Bank                                                             |
      | 8002300000 | Intesa Sanpaolo Bank Albania  | Intesa Sanpaolo Bank Albania                                         |
      | 8000700000 | Intesa Sanpaolo Bank Romania  | Intesa Sanpaolo Bank Romania                                         |
      | 8002600000 | Intesa Sanpaolo Bank Slovenia | Intesa Sanpaolo Bank Slovenia                                        |
      | 0003700000 | PBZ Privredna Banka Zagreb    | PBZ Privredna Banka Zagreb                                           |
      | 8003200000 | Pravex Bank                   | Pravex Bank                                                          |
      | 0003500000 | VUB Banka                     | VUB Banka                                                            |
      | 8006100000 | Eximbank                      | Eximbank                                                             |
      | 0306901595 | ISP-Istanbul                  | ISP-Istanbul                                                         |
      | SHA        | Shared                        | Shared organization - accessible to all orgs (child of all children) |
      | GRO        | Group                         | Highest Level of the Group of Banks (Parent for all children)        |
      | AP         | Asia Pacific                  | Asia Pacific                                                         |
      | EUR        | Europe                        | Europe                                                               |
      | NA         | North America                 | North America                                                        |
      | SA         | South America                 | South America                                                        |
      | TOP        | Global Organization           | Top level of bank Organization                                       |
      | NEWYORKAP  | ISP-New York Alert Purgatory  | ISP-New York Alert Purgatory                                         |