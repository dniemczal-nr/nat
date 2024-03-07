#mvn clean verify -Dcucumber.filter.tags=@T3_04_01 -Dbrowser=chrome -Dapplication.environment=QA3 -Dapplication.hostname=ui-lb.qa3.ispfb.fs.caws.local -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@T3BasePlatform
@T3_04_01

Feature: 05 Base platform - 01 - Orgunit configuration

  Background:
    Given I open NetReveal Environment

  Scenario: Check if a given user can sign in to netreveal
    When I log into NetReveal as "admin"
    And I am on Main Menu
    And I open menu item: "Administration->Authorisation->Organizational Units"
    Then I check for presence of the following orgunits
      | 3069  | Intesa Sanpaolo               | Intesa Sanpaolo               |
      | 3296  | Fideuram                      | Fideuram                      |
      | 3239  | ISP Private Banking           | ISP Private Banking           |
      | 3385  | ISYBank                       | ISYBank                       |
      | 32334 | Prestitalia                   | Prestitalia                   |
      | 70020 | Acantus                       | Acantus                       |
      | 8685  | ISP-London                    | ISP-London                    |
      | 9034  | ISP-Paris                     | ISP-Paris                     |
      | 791   | ISP-Francoforte               | ISP-Francoforte               |
      | 871   | ISP-Madrid                    | ISP-Madrid                    |
      | 797   | ISP-Singapore                 | ISP-Singapore                 |
      | 788   | ISP-Tokyo                     | ISP-Tokyo                     |
      | 3706  | ISP-Varsavia                  | ISP-Varsavia                  |
      | 80013 | ISP-Luxembourg                | ISP-Luxembourg                |
      | 14336 | ISP-Doha                      | ISP-Doha                      |
      | 9035  | ISP-Dubai                     | ISP-Dubai                     |
      | 14334 | ISP-Abu Dhabi                 | ISP-Abu Dhabi                 |
      | 5913  | ISP-Brazil                    | ISP-Brazil                    |
      | 8684  | ISP-New York                  | ISP-New York                  |
      | 8681  | ISP-Hong Kong                 | ISP-Hong Kong                 |
      | 21644 | ISP-Sydney                    | ISP-Sydney                    |
      | 8683  | ISP-Shanghai                  | ISP-Shanghai                  |
      | 36865 | ISP-Amsterdam                 | ISP-Amsterdam                 |
      | 80094 | ISP-Dublin                    | ISP-Dublin                    |
      | 38    | BIB Banca Intesa Beograd      | BIB Banca Intesa Beograd      |
      | 80030 | BIH Intesa Sanpaolo Banka     | BIH Intesa Sanpaolo Banka     |
      | 80031 | CIB Bank                      | CIB Bank                      |
      | 80023 | Intesa Sanpaolo Bank Albania  | Intesa Sanpaolo Bank Albania  |
      | 80007 | Intesa Sanpaolo Bank Romania  | Intesa Sanpaolo Bank Romania  |
      | 80026 | Intesa Sanpaolo Bank Slovenia | Intesa Sanpaolo Bank Slovenia |
      | 37    | PBZ Privredna Banka Zagreb    | PBZ Privredna Banka Zagreb    |
      | 80032 | Pravex Bank                   | Pravex Bank                   |
      | 35    | VUB Banka                     | VUB Banka                     |
      | 80061 | Eximbank                      | Eximbank                      |
