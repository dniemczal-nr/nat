#mvn clean verify -Dcucumber.filter.tags=@T3_04_01 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3BasePlatform
@T3_04_01

Feature: 04 Base platform - 01 - Orgunit configuration

  Background:
    Given I open NetReveal Environment

  Scenario: Check if a given user can sign in to netreveal
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authorisation->Organizational Units"
    Then I check for presence of the following orgunits
      | 03069 | Intesa Sanpaolo               | Intesa Sanpaolo               |
      | 03296 | Fideuram                      | Fideuram                      |
      | 03239 | ISP Private Banking           | ISP Private Banking           |
      | 03385 | ISYBank                       | ISYBank                       |
      | 32334 | Prestitalia                   | Prestitalia                   |
      | 70020 | Acantus                       | Acantus                       |
      | 08685 | ISP-London                    | ISP-London                    |
      | 09034 | ISP-Paris                     | ISP-Paris                     |
      | 00791 | ISP-Francoforte               | ISP-Francoforte               |
      | 00871 | ISP-Madrid                    | ISP-Madrid                    |
      | 00797 | ISP-Singapore                 | ISP-Singapore                 |
      | 00788 | ISP-Tokyo                     | ISP-Tokyo                     |
      | 03706 | ISP-Varsavia                  | ISP-Varsavia                  |
      | 80013 | ISP-Luxembourg                | ISP-Luxembourg                |
      | 14336 | ISP-Doha                      | ISP-Doha                      |
      | 09035 | ISP-Dubai                     | ISP-Dubai                     |
      | 14334 | ISP-Abu Dhabi                 | ISP-Abu Dhabi                 |
      | 05913 | ISP-Brazil                    | ISP-Brazil                    |
      | 08684 | ISP-New York                  | ISP-New York                  |
      | 08681 | ISP-Hong Kong                 | ISP-Hong Kong                 |
      | 21644 | ISP-Sydney                    | ISP-Sydney                    |
      | 08683 | ISP-Shanghai                  | ISP-Shanghai                  |
      | 36865 | ISP-Amsterdam                 | ISP-Amsterdam                 |
      | 80094 | ISP-Dublin                    | ISP-Dublin                    |
      | 00038 | BIB Banca Intesa Beograd      | BIB Banca Intesa Beograd      |
      | 80030 | BIH Intesa Sanpaolo Banka     | BIH Intesa Sanpaolo Banka     |
      | 80031 | CIB Bank                      | CIB Bank                      |
      | 80023 | Intesa Sanpaolo Bank Albania  | Intesa Sanpaolo Bank Albania  |
      | 80007 | Intesa Sanpaolo Bank Romania  | Intesa Sanpaolo Bank Romania  |
      | 80026 | Intesa Sanpaolo Bank Slovenia | Intesa Sanpaolo Bank Slovenia |
      | 00037 | PBZ Privredna Banka Zagreb    | PBZ Privredna Banka Zagreb    |
      | 80032 | Pravex Bank                   | Pravex Bank                   |
      | 00035 | VUB Banka                     | VUB Banka                     |
      | 80061 | Eximbank                      | Eximbank                      |
