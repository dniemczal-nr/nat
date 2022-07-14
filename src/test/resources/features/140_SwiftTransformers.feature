##mvn clean verify -Dtags="@140-1" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#
#@140
#@NetReveal
#@SWIFT
#@Transformers
#@WLM
#
#Feature: 140 SWIFT Transformers
#  Background:
#    Given I open NetReveal Environment
#    When I log into NetReveal as "admin"
#
#  @140-1
#  @Positive
#  @MQ
#  @SWIFT
#  @REFMTMT760#I#1
#  Scenario: Data source fields are populated correctly by AccountBICFieldTransformer
#    Given I have a real time SWIFT message named "REFMTMT760#I#" with IDs:
#      | 1 |
#    Then I am sending the real time SWIFT messages to MQ server
#    And I download Norkom.log file from RT to "temp/SwiftTransformedMessages.log"
#    When Transformed messages are stored in "temp/SwiftTransformedMessages.log" file
#    Then Messages are parsed into a list
#    And Following data is stored in data source fields of message:
#      | msgID | tag and option     | data source field | data source value                                                                 | seq |
#      | 1     | 20                 | 20                | REFMTMT760#I#1\n                                                                  | 0   |
#      | 1     | 20                 | 20_ref5           | REFMT\n                                                                           | 0   |
#      | 1     | 44H                | 44_iso2           | PL\n                                                                              | 0   |
#      | 1     | 44H                | 44_text_h         | Narrative\n                                                                       | 0   |
#      | 1     | 50                 | 50_na             | L1 NORDEA DANMARK\nL2 GRONJORDSVEJ 10\nL3 DK-2300 KOBENHAVN\nL4 REST OF ADDRESS\n | 0   |
#      | 1     | 50                 | 50_na_l1          | L1 NORDEA DANMARK\n                                                               | 0   |
#      | 1     | 50                 | 50_na_l2          | L2 GRONJORDSVEJ 10\n                                                              | 0   |
#      | 1     | 50                 | 50_na_l3          | L3 DK-2300 KOBENHAVN\n                                                            | 0   |
#      | 1     | 50                 | 50_na_l4          | L4 REST OF ADDRESS\n                                                              | 0   |
#      | 1     | 58A                | 58_acc            | PL890123456789012345678901234\n                                                   | 0   |
#      | 1     | 58A                | 58_bic            | KHMIIRXX\n                                                                        | 0   |
#      | 1     | 58A                | 58_bic11          | KHMIIRXXXXX\n                                                                     | 0   |
#      | 1     | 58A                | 58_iso2           | IR\n                                                                              | 0   |
#      | 1     | 58A                | 58_bic6           | KHMIIR\n                                                                          | 0   |
#      | 1     | 72Z                | 72_code           | TELEBEN\nTELEBEN\n                                                                | 0   |
#      | 1     | 72Z                | 72_text           | BNACESM1XXX\nDETAILS OF BANK INFO\n                                               | 0   |
#      | 1     | 72Z                | 72_text_bic       | BNACESM1\n                                                                        | 0   |
#      | 1     | 72Z                | 72_text_bic11     | BNACESM1XXX\n                                                                     | 0   |
#      | 1     | 72Z                | 72_text_bic6      | BNACES\n                                                                          | 0   |
#      | 1     | 72Z                | 72_text_iso2      | ES\n                                                                              | 0   |
#      | 1     | Header Block 1 BIC | direction         | I:\n                                                                              | 0   |
#      | 1     | Header Block 1 BIC | senderbic         | NDEADKKK\n                                                                        | 0   |
#      | 1     | Header Block 1 BIC | senderbic_bic6    | NDEADK\n                                                                          | 0   |
#      | 1     | Header Block 1 BIC | senderbic_iso2    | DK\n                                                                              | 0   |
#      | 1     | Header Block 2 BIC | direction         | I:\n                                                                              | 0   |
#      | 1     | Header Block 2 BIC | receiverbic       | CHASUS33\n                                                                        | 0   |
#      | 1     | Header Block 2 BIC | receiverbic_bic6  | CHASUS\n                                                                          | 0   |
#      | 1     | Header Block 2 BIC | receiverbic_iso2  | US\n                                                                              | 0   |
#
#  @140-2
#  @SWIFT
#  @Positive
#  @MQ
#  @REFMT#430#O#02
#  Scenario: Data source fields are populated correctly by AccountBICFieldTransformer
#    Given I have a real time SWIFT message named "REFMT#430#O#" with IDs:
#      | 02 |
#    Then I am sending the real time SWIFT messages to MQ server
#    And I download Norkom.log file from RT to "temp/SwiftTransformedMessages.log"
#    When Transformed messages are stored in "temp/SwiftTransformedMessages.log" file
#    Then Messages are parsed into a list
#    And Following data is stored in data source fields of message:
#      | msgID | tag and option | data source field | data source value                                                                                                                                                      | seq |
#      | 02    | 74             | 74_code           | [HOLDCEP, HOLDCEP]\n                                                                                                                                                   | 0   |
#      | 02    | 74             | 74_text           | [/HOLDCEP/PLEASEXXXXX BE INFORMED THAT CORRECT\nCOLLECTION AMOUNTXX IS EUR 11.628,04.\nPLEASE UPDATEXX YOUR FILES AND\nCONFIRMX BY RETURN SWIFT., /HOLDCEP/BOIMIRXX]\n | 0   |
#      | 02    | 74             | 74_text_bic       | [PLEASEXX, INFORMED, AMOUNTXX, UPDATEXX, CONFIRMX, BOIMIRXX]\n                                                                                                         | 0   |
#      | 02    | 74             | 74_text_bic11     | [PLEASEXXXXX, INFORMEDXXX, AMOUNTXXXXX, UPDATEXXXXX, CONFIRMXXXX, BOIMIRXXXXX]\n                                                                                       | 0   |
#      | 02    | 74             | 74_text_bic6      | [PLEASE, INFORM, AMOUNT, UPDATE, CONFIR, BOIMIR]\n                                                                                                                     | 0   |
#      | 02    | 74             | 74_text_iso2      | [SE, RM, NT, TE, IR]\n                                                                                                                                                 | 0   |
#
#  @140-3
#  @SWIFT
#  @Positive
#  @MQ
#  @REFMT#708#O#01
#  Scenario: Data source fields are populated correctly by AccountBICFieldTransformer
#    Given I have a real time SWIFT message named "REFMT#708#O#" with IDs:
#      | 01 |
#    Then I am sending the real time SWIFT messages to MQ server
#    And I download Norkom.log file from RT to "temp/SwiftTransformedMessages.log"
#    When Transformed messages are stored in "temp/SwiftTransformedMessages.log" file
#    Then Messages are parsed into a list
#    And Following data is stored in data source fields of message:
#      | msgID | tag and option | data source field | data source value                                                                  | seq |
#      | 01    | 49M            | 49_text           | [/ADD/NO SPECIAL\n/ADD/BOIMIRXX FOR BENEF, /ADD/NO SPECIAL\nCONDITIONS FOR RECV]\n | 0   |
#      | 01    | 49M            | 49_text_bic       | BOIMIRXX\n                                                                         | 0   |
#      | 01    | 49M            | 49_text_bic11     | BOIMIRXXXXX\n                                                                      | 0   |
#      | 01    | 49M            | 49_text_bic6      | BOIMIR\n                                                                           | 0   |
#      | 01    | 49M            | 49_text_iso2      | IR\n                                                                               | 0   |
#
#  @140-4
#  @SWIFT
#  @Positive
#  @MQ
#  @REFMT#708#O#02
#  Scenario: Data source fields are populated correctly by AccountBICFieldTransformer
#    Given I have a real time SWIFT message named "REFMT#708#O#" with IDs:
#      | 02 |
#    Then I am sending the real time SWIFT messages to MQ server
#    And I download Norkom.log file from RT to "temp/SwiftTransformedMessages.log"
#    When Transformed messages are stored in "temp/SwiftTransformedMessages.log" file
#    Then Messages are parsed into a list
#    And Following data is stored in data source fields of message:
#      | msgID | tag and option | data source field | data source value                                                                  | seq |
#      | 02    | 49M            | 49_text           | [/ADD/NO SPECIAL\n/ADD/BOIMIRXX FOR BENEF, /ADD/NO SPECIAL\nCONDITIONS FOR RECV]\n | 0   |
#      | 02    | 49M            | 49_text_bic       | BOIMIRXX\n                                                                         | 0   |
#      | 02    | 49M            | 49_text_bic11     | BOIMIRXXXXX\n                                                                      | 0   |
#      | 02    | 49M            | 49_text_bic6      | BOIMIR\n                                                                           | 0   |
#      | 02    | 49M            | 49_text_iso2      | IR\n                                                                               | 0   |
#
#  @140-5
#  @SWIFT
#  @Positive
#  @MQ
#  @REFMT#708#O#03
#  Scenario: Data source fields are populated correctly by AccountBICFieldTransformer
#    Given I have a real time SWIFT message named "REFMT#708#O#" with IDs:
#      | 03 |
#    Then I am sending the real time SWIFT messages to MQ server
#    And I download Norkom.log file from RT to "temp/SwiftTransformedMessages.log"
#    When Transformed messages are stored in "temp/SwiftTransformedMessages.log" file
#    Then Messages are parsed into a list
#    And Following data is stored in data source fields of message:
#      | msgID | tag and option | data source field | data source value                                      | seq |
#      | 03    | 49M            | 49_text           | /ADD/\n/ADD/GHJKOIUYETW ASDRFGHJ\nBOIMIRXX FOR BENEF\n | 0   |
#      | 03    | 49M            | 49_text_bic       | [BOIMIRXX, GHJKOIUY, ASDRFGHJ]\n                       | 0   |
#      | 03    | 49M            | 49_text_bic11     | [BOIMIRXXXXX, GHJKOIUYETW, ASDRFGHJXXX]\n              | 0   |
#      | 03    | 49M            | 49_text_bic6      | [BOIMIR, GHJKOI, ASDRFG]\n                             | 0   |
#      | 03    | 49M            | 49_text_iso2      | [IR, OI, FG]\n                                         | 0   |
#
#  @140-6
#  @SWIFT
#  @Positive
#  @MQ
#  @REFMT#734#I#03
#  Scenario: Data source fields are populated correctly by AccountBICFieldTransformer
#    Given I have a real time SWIFT message named "REFMT#734#I#" with IDs:
#      | 03 |
#    Then I am sending the real time SWIFT messages to MQ server
#    And I download Norkom.log file from RT to "temp/SwiftTransformedMessages.log"
#    When Transformed messages are stored in "temp/SwiftTransformedMessages.log" file
#    Then Messages are parsed into a list
#    And Following data is stored in data source fields of message:
#      | msgID | tag and option | data source field | data source value                                                                                           | seq |
#      | 03    | 77B            | 77_code           | BENEFRES\n                                                                                                  | 0   |
#      | 03    | 77B            | 77_country        | empty\n                                                                                                     | 0   |
#      | 03    | 77B            | 77_text           | [LATE SHIPMENT AND\nLATE PRESENTATION, 29 OTHER BUYING/SELLING GOODS\nBOIMIRXX COMPLIANT WITH OTHER BANK]\n | 0   |
#      | 03    | 77B            | 77_text_bic       | [SHIPMENT, BOIMIRXX]\n                                                                                      | 0   |
#      | 03    | 77B            | 77_text_bic11     | [SHIPMENTXXX, BOIMIRXXXXX]\n                                                                                | 0   |
#      | 03    | 77B            | 77_text_bic6      | [SHIPME, BOIMIR]\n                                                                                          | 0   |
#      | 03    | 77B            | 77_text_iso2      | [ME, IR]\n                                                                                                  | 0   |
#
#  @140-7
#  @SWIFT
#  @Positive
#  @MQ
#  @REFMT103#I#72#2
#  Scenario: Data source fields are populated correctly by AccountBICFieldTransformer
#    Given I have a real time SWIFT message named "REFMT103#I#72#" with IDs:
#      | 2 |
#    Then I am sending the real time SWIFT messages to MQ server
#    And I download Norkom.log file from RT to "temp/SwiftTransformedMessages.log"
#    When Transformed messages are stored in "temp/SwiftTransformedMessages.log" file
#    Then Messages are parsed into a list
#    And Following data is stored in data source fields of message:
#      | msgID | tag and option | data source field | data source value                                                                          | seq |
#      | 2     | 72             | 72_code           | ACC\nACC\nACC\nACC\n                                                                       | 0   |
#      | 2     | 72             | 72_text           | PLEASE ONLY ADVISE AND/OR CONFIR\nM THIS KHMIIRXXXXX CREDIT IF BEN\nLU120010001234567891\n | 0   |
#      | 2     | 72             | 72_text_bic       | KHMIIRXX\n                                                                                 | 0   |
#      | 2     | 72             | 72_text_bic11     | KHMIIRXXXXX\n                                                                              | 0   |
#      | 2     | 72             | 72_text_bic6      | KHMIIR\n                                                                                   | 0   |
#      | 2     | 72             | 72_text_iso2      | IR\n                                                                                       | 0   |
#
#  @140-8
#  @SWIFT
#  @Positive
#  @MQ
#  @REFMT103#I#72
#  Scenario: Data source fields are populated correctly by AccountBICFieldTransformer
#    Given I have a real time SWIFT message named "REFMT103#I#" with IDs:
#      | 72 |
#    Then I am sending the real time SWIFT messages to MQ server
#    And I download Norkom.log file from RT to "temp/SwiftTransformedMessages.log"
#    When Transformed messages are stored in "temp/SwiftTransformedMessages.log" file
#    Then Messages are parsed into a list
#    And Following data is stored in data source fields of message:
#      | msgID | tag and option | data source field | data source value                                                                                                                                                                                   | seq |
#      | 72    | 72             | 72_code           | ACC\n                                                                                                                                                                                               | 0   |
#      | 72    | 72             | 72_text           | LU120010001234567891\nPLEASE ONLY ADVISE AND/OR CONFIR\nM THIS KHMIIRXXXXX CREDIT IF BEN\nEFICIARY AGREES TO PAY ALL YOUR\nCOMMISSIONS/CHARGES AND ANY SUBS\nEQUENT bicworld COMMISSIONS/CHARGES.\n | 0   |
#      | 72    | 72             | 72_text_bic       | [KHMIIRXX, EFICIARY, bicworld, COMMISSI]\n                                                                                                                                                          | 0   |
#      | 72    | 72             | 72_text_bic11     | [KHMIIRXXXXX, EFICIARYXXX, bicworldXXX, COMMISSIONS]\n                                                                                                                                              | 0   |
#      | 72    | 72             | 72_text_bic6      | [KHMIIR, EFICIA, bicwor, COMMIS]\n                                                                                                                                                                  | 0   |
#      | 72    | 72             | 72_text_iso2      | [IR, IA, or, IS]\n                                                                                                                                                                                  | 0   |
#
#  @140-9
#  @SWIFT
#  @Positive
#  @MQ
#  @REFMT103#I50F
#  Scenario: Data source fields are populated correctly by AccountBICFieldTransformer
#    Given I have a real time SWIFT message named "REFMT103#" with IDs:
#      | I50F |
#    Then I am sending the real time SWIFT messages to MQ server
#    And I download Norkom.log file from RT to "temp/SwiftTransformedMessages.log"
#    When Transformed messages are stored in "temp/SwiftTransformedMessages.log" file
#    Then Messages are parsed into a list
#    And Following data is stored in data source fields of message:
#      | msgID | tag and option | data source field | data source value                               | seq |
#      | I50F  | 50F            | 50_na_l1          | NORDIC MANAGEMENT\n                             | 0   |
#      | I50F  | 50F            | 50_iso2           | DK\n                                            | 0   |
#      | I50F  | 50F            | 50_na_l3          | DK/6100 HADERSLEV\n                             | 0   |
#      | I50F  | 50F            | 50_na_l2          | FAELLEDVEJ 4\n                                  | 0   |
#      | I50F  | 50F            | 50_acc            | DK13830600029225635\n                           | 0   |
#      | I50F  | 50F            | 50_name           | NORDIC MANAGEMENT\n                             | 0   |
#      | I50F  | 50F            | 50_na             | NORDIC MANAGEMENT FAELLEDVEJ 4 6100 HADERSLEV\n | 0   |
#      | I50F  | 50F            | 50_addr           | FAELLEDVEJ 4\n6100 HADERSLEV,\n                 | 0   |
#
#  @140-10
#  @SWIFT
#  @Positive
#  @MQ
#  @REFMT103#I50F2
#  Scenario: Data source fields are populated correctly by AccountBICFieldTransformer
#    Given I have a real time SWIFT message named "REFMT103#" with IDs:
#      | I50F2 |
#    Then I am sending the real time SWIFT messages to MQ server
#    And I download Norkom.log file from RT to "temp/SwiftTransformedMessages.log"
#    When Transformed messages are stored in "temp/SwiftTransformedMessages.log" file
#    Then Messages are parsed into a list
#    And Following data is stored in data source fields of message:
#      | msgID | tag and option | data source field | data source value                               | seq |
#      | I50F2 | 50F            | 50_na_l1          | ZIRAAT BANK\n                                   | 0   |
#      | I50F2 | 50F            | 50_iso2           | TR\n                                            | 0   |
#      | I50F2 | 50F            | 50_na_l3          | TR/ALTINDAG ANKARA 06050\n                      | 0   |
#      | I50F2 | 50F            | 50_na_l2          | HACI BAYRAM\n                                   | 0   |
#      | I50F2 | 50F            | 50_na_l8          | TR1141890000035116\n                            | 0   |
#      | I50F2 | 50F            | 50_name           | ZIRAAT BANK\n                                   | 0   |
#      | I50F2 | 50F            | 50_na             | ZIRAAT BANK HACI BAYRAM ALTINDAG ANKARA 06050\n | 0   |
#      | I50F2 | 50F            | 50_addr           | HACI BAYRAM ALTINDAG ANKARA 06050\n             | 0   |
#      | I50F2 | 50F            | 50_nidin          | 7334674\n                                       | 0   |
#      | I50F2 | 50F            | 50_info           | TR1141890000035116\n                            | 0   |
#
#  @140-11
#  @SWIFT
#  @Positive
#  @MQ
#  @REFMT103#I50F3
#  Scenario: Data source fields are populated correctly by AccountBICFieldTransformer
#    Given I have a real time SWIFT message named "REFMT103#" with IDs:
#      | I50F3 |
#    Then I am sending the real time SWIFT messages to MQ server
#    And I download Norkom.log file from RT to "temp/SwiftTransformedMessages.log"
#    When Transformed messages are stored in "temp/SwiftTransformedMessages.log" file
#    Then Messages are parsed into a list
#    And Following data is stored in data source fields of message:
#      | msgID | tag and option | data source field | data source value                                                   | seq |
#      | I50F3 | 50F            | 50_na_l1          | ZIRAAT BANK\n                                                       | 0   |
#      | I50F3 | 50F            | 50_iso2           | AQ\n                                                                | 0   |
#      | I50F3 | 50F            | 50_iso2           | TR\n                                                                | 0   |
#      | I50F3 | 50F            | 50_na_l3          | TR/ALTINDAG ANKARA 06050\n                                          | 0   |
#      | I50F3 | 50F            | 50_na_l2          | HACI BAYRAMANAFARTALAR CD NO 16\n                                   | 0   |
#      | I50F3 | 50F            | 50_na_l8          | TR1141890000035116\n                                                | 0   |
#      | I50F3 | 50F            | 50_name           | ZIRAAT BANK\n                                                       | 0   |
#      | I50F3 | 50F            | 50_na             | ZIRAAT BANK HACI BAYRAMANAFARTALAR CD NO 16 ALTINDAG ANKARA 06050\n | 0   |
#      | I50F3 | 50F            | 50_addr           | [HACI BAYRAMANAFARTALAR CD NO 16 ALTINDAG ANKARA 06050\n            | 0   |
#      | I50F3 | 50F            | 50_info           | TR1141890000035116\n                                                | 0   |
#      | I50F3 | 50F            | 50_passid         | 99999999999999\n                                                    | 0   |
#
#  @140-12
#  @SWIFT
#  @Positive
#  @MQ
#  @REFMT103#I250K
#  Scenario: Data source fields are populated correctly by AccountBICFieldTransformer
#    Given I have a real time SWIFT message named "REFMT103#" with IDs:
#      | I250K |
#    Then I am sending the real time SWIFT messages to MQ server
#    And I download Norkom.log file from RT to "temp/SwiftTransformedMessages.log"
#    When Transformed messages are stored in "temp/SwiftTransformedMessages.log" file
#    Then Messages are parsed into a list
#    And Following data is stored in data source fields of message:
#      | msgID | tag and option | data source field | data source value                                | seq |
#      | I250K | 50K            | 50_acc            | GB82WEST12345698765432\n                         | 0   |
#      | I250K | 50K            | 50_na             | \nAloos\nTAUNUSANLAGE 12\nDE-6032500 FRANKFURT\n | 0   |
#      | I250K | 50K            | 50_na_l1          | Aloos\n                                          | 0   |
#      | I250K | 50K            | 50_na_l2          | TAUNUSANLAGE 12\n                                | 0   |
#      | I250K | 50K            | 50_na_l3          | DE-6032500 FRANKFURT\n                           | 0   |
#      | I250K | 50K            | 50_iso2           | GB\n                                             | 0   |
#
#  @140-13
#  @SWIFT
#  @Positive
#  @MQ
#  @REFMT103#I250K2
#  Scenario: Data source fields are populated correctly by AccountBICFieldTransformer
#    Given I have a real time SWIFT message named "REFMT103#" with IDs:
#      | I250K2 |
#    Then I am sending the real time SWIFT messages to MQ server
#    And I download Norkom.log file from RT to "temp/SwiftTransformedMessages.log"
#    When Transformed messages are stored in "temp/SwiftTransformedMessages.log" file
#    Then Messages are parsed into a list
#    And Following data is stored in data source fields of message:
#      | msgID  | tag and option | data source field | data source value                              | seq |
#      | I250K2 | 50K            | 50_na             | Aloos\nTAUNUSANLAGE 12\nDE-6032500 FRANKFURT\n | 0   |
#      | I250K2 | 50K            | 50_na_l1          | Aloos\n                                        | 0   |
#      | I250K2 | 50K            | 50_na_l2          | TAUNUSANLAGE 12\n                              | 0   |
#      | I250K2 | 50K            | 50_na_l3          | DE-6032500 FRANKFURT\n                         | 0   |
#
#  @140-14
#  @SWIFT
#  @Positive
#  @MQ
#  @REFMT103#I253B
#  Scenario: Data source fields are populated correctly by AccountBICFieldTransformer
#    Given I have a real time SWIFT message named "REFMT103#" with IDs:
#      | I253B |
#    Then I am sending the real time SWIFT messages to MQ server
#    And I download Norkom.log file from RT to "temp/SwiftTransformedMessages.log"
#    When Transformed messages are stored in "temp/SwiftTransformedMessages.log" file
#    Then Messages are parsed into a list
#    And Following data is stored in data source fields of message:
#      | msgID | tag and option | data source field | data source value        | seq |
#      | I253B | 53B            | 53_acc            | GB82WEST12345698765432\n | 0   |
#      | I253B | 53B            | 53_location       | SVERIGE\n                | 0   |
#      | I253B | 53B            | 53_iso2           | GB\n                     | 0   |
#
#  @140-15
#  @SWIFT
#  @Positive
#  @MQ
#  @REFMT103#I259F
#  Scenario: Data source fields are populated correctly by AccountBICFieldTransformer
#    Given I have a real time SWIFT message named "REFMT103#" with IDs:
#      | I259F |
#    Then I am sending the real time SWIFT messages to MQ server
#    And I download Norkom.log file from RT to "temp/SwiftTransformedMessages.log"
#    When Transformed messages are stored in "temp/SwiftTransformedMessages.log" file
#    Then Messages are parsed into a list
#    And Following data is stored in data source fields of message:
#      | msgID | tag and option | data source field | data source value                                                         | seq |
#      | I259F | 59F            | 59_name           | TORSTEN HOFFMANN\n                                                        | 0   |
#      | I259F | 59F            | 59_na             | TORSTEN HOFFMANN SIEGENER STRASSE 5065963 FRANKFURT AM MAIN DEUTSCHLAND\n | 0   |
#      | I259F | 59F            | 59_na_l3          | DE/DEUTSCHLAND\n                                                          | 0   |
#      | I259F | 59F            | 59_na_l2          | SIEGENER STRASSE 5065963 FRANKFURT AM MAIN\n                              | 0   |
#      | I259F | 59F            | 59_na_l1          | TORSTEN HOFFMANN\n                                                        | 0   |
#      | I259F | 59F            | 59_iso2           | DE\n                                                                      | 0   |
#      | I259F | 59F            | 59_addr           | SIEGENER STRASSE 5065963 FRANKFURT AM MAIN DEUTSCHLAND\n                  | 0   |
#
#  @140-16
#  @SWIFT
#  @Positive
#  @MQ
#  @REFMT103#I270
#  Scenario: Data source fields are populated correctly by AccountBICFieldTransformer
#    Given I have a real time SWIFT message named "REFMT103#" with IDs:
#      | I270 |
#    Then I am sending the real time SWIFT messages to MQ server
#    And I download Norkom.log file from RT to "temp/SwiftTransformedMessages.log"
#    When Transformed messages are stored in "temp/SwiftTransformedMessages.log" file
#    Then Messages are parsed into a list
#    And Following data is stored in data source fields of message:
#      | msgID | tag and option | data source field | data source value                                                         | seq |
#      | I259F | 59F            | 59_name           | TORSTEN HOFFMANN\n                                                        | 0   |
#      | I259F | 59F            | 59_acc            | DE933400001981\n                                                          | 0   |
#      | I259F | 59F            | 59_na             | TORSTEN HOFFMANN SIEGENER STRASSE 5065963 FRANKFURT AM MAIN DEUTSCHLAND\n | 0   |
#      | I259F | 59F            | 59_na_l3          | DE/DEUTSCHLAND\n                                                          | 0   |
#      | I259F | 59F            | 59_na_l2          | SIEGENER STRASSE 5065963 FRANKFURT AM MAIN\n                              | 0   |
#      | I259F | 59F            | 59_na_l1          | TORSTEN HOFFMANN\n                                                        | 0   |
#      | I259F | 59F            | 59_iso2           | DE\n                                                                      | 0   |
#      | I259F | 59F            | 59_addr           | SIEGENER STRASSE 5065963 FRANKFURT AM MAIN DEUTSCHLAND\n                  | 0   |
#      | I259F | 70             | 70_text           | :/INV/abc/SDF-96//KHMIIRXXXXX///ROC/98I\nU87\n                            | 0   |
#      | I259F | 70             | 70_text_bic       | KHMIIRXX\n                                                                | 0   |
#      | I259F | 70             | 70_text_bic11     | KHMIIRXXXXX\n                                                             | 0   |
#      | I259F | 70             | 70_text_bic6      | KHMIIR\n                                                                  | 0   |
#      | I259F | 70             | 70_text_iso2      | IR\n                                                                      | 0   |
#
#  @140-17
#  @SWIFT
#  @Positive
#  @MQ
#  @REFMT103#I277B1
#  Scenario: Data source fields are populated correctly by AccountBICFieldTransformer
#    Given I have a real time SWIFT message named "REFMT103#" with IDs:
#      | I277B1 |
#    Then I am sending the real time SWIFT messages to MQ server
#    And I download Norkom.log file from RT to "temp/SwiftTransformedMessages.log"
#    When Transformed messages are stored in "temp/SwiftTransformedMessages.log" file
#    Then Messages are parsed into a list
#    And Following data is stored in data source fields of message:
#      | msgID  | tag and option | data source field | data source value                                                                                     | seq |
#      | I277B1 | 77B            | 77_country        | BE\n                                                                                                  | 0   |
#      | I277B1 | 77B            | 77_text_iso2      | [ME, OS]\n                                                                                            | 0   |
#      | I277B1 | 77B            | 77_text_bic6      | [DOCUME, DISPOS]\n                                                                                    | 0   |
#      | I277B1 | 77B            | 77_text_bic11     | [DOCUMENTXXX, DISPOSALXXX]\n                                                                          | 0   |
#      | I277B1 | 77B            | 77_code           | BENEFRES\n                                                                                            | 0   |
#      | I277B1 | 77B            | 77_text_bic       | [DOCUMENT, DISPOSAL]\n                                                                                | 0   |
#      | I277B1 | 77B            | 77_text           | DOCUMENT OR DOCUMENTS HELD AT YOUR\nDISPOSAL UNTIL WE RECEIVE WAIVER\nAND ACCEPTANCE FROM APPLICANT\n | 0   |
#
#  @140-18
#  @SWIFT
#  @Positive
#  @MQ
#  @REFMT103#I277B2
#  Scenario: Data source fields are populated correctly by AccountBICFieldTransformer
#    Given I have a real time SWIFT message named "REFMT103#" with IDs:
#      | I277B2 |
#    Then I am sending the real time SWIFT messages to MQ server
#    And I download Norkom.log file from RT to "temp/SwiftTransformedMessages.log"
#    When Transformed messages are stored in "temp/SwiftTransformedMessages.log" file
#    Then Messages are parsed into a list
#    And Following data is stored in data source fields of message:
#      | msgID  | tag and option | data source field | data source value                              | seq |
#      | I277B2 | 77B            | 77_code           | BENEFRES\n                                     | 0   |
#      | I277B2 | 77B            | 77_country        | CU\n                                           | 0   |
#      | I277B2 | 77B            | 77_text           | /BENEFRES/CU//29\nOTHER BUYING/SELLING GOODS\n | 0   |
#      | I277B2 | 77B            | 77_text_bic       | BENEFRES\n                                     | 0   |
#      | I277B2 | 77B            | 77_text_bic11     | BENEFRESXXX\n                                  | 0   |
#      | I277B2 | 77B            | 77_text_bic6      | BENEFR\n                                       | 0   |
#      | I277B2 | 77B            | 77_text_iso2      | FR\n                                           | 0   |
#      | I277B2 | 77B            | 77_text           | /BENEFRES\n                                    | 0   |
#
#  @140-19
#  @SWIFT
#  @Positive
#  @MQ
#  @REFMT103#I277T
#  Scenario: Data source fields are populated correctly by AccountBICFieldTransformer
#    Given I have a real time SWIFT message named "REFMT103#" with IDs:
#      | I277T |
#    Then I am sending the real time SWIFT messages to MQ server
#    And I download Norkom.log file from RT to "temp/SwiftTransformedMessages.log"
#    When Transformed messages are stored in "temp/SwiftTransformedMessages.log" file
#    Then Messages are parsed into a list
#    And Following data is stored in data source fields of message:
#      | msgID | tag and option | data source field | data source value                   | seq |
#      | I277T | 77T            | 77_text_iso2      | ON\n                                | 0   |
#      | I277T | 77T            | 77_text_bic6      | DISHON\n                            | 0   |
#      | I277T | 77T            | 77_text_bic11     | DISHONOURED\n                       | 0   |
#      | I277T | 77T            | 77_text_bic       | DISHONOU\n                          | 0   |
#      | I277T | 77T            | 77_text           | /NARR/REMITTANCE/DISHONOURED ITEM\n | 0   |
#
#  @140-20
#  @SWIFT
#  @Positive
#  @MQ
#  @REFMT422#I1751
#  Scenario: Data source fields are populated correctly by AccountBICFieldTransformer
#    Given I have a real time SWIFT message named "REFMT422#" with IDs:
#      | I1751 |
#    Then I am sending the real time SWIFT messages to MQ server
#    And I download Norkom.log file from RT to "temp/SwiftTransformedMessages.log"
#    When Transformed messages are stored in "temp/SwiftTransformedMessages.log" file
#    Then Messages are parsed into a list
#    And Following data is stored in data source fields of message:
#      | msgID | tag and option | data source field | data source value                                                                                                                                                                                                                                 | seq |
#      | I1751 | 75             | 75_text_bic       | [KHMIIRXX, EFICIARY, bicworld, COMMISSI]\n                                                                                                                                                                                                        | 0   |
#      | I1751 | 75             | 75_text_bic11     | [KHMIIRXXXXX, EFICIARYXXX, bicworldXXX, COMMISSIONS]\n                                                                                                                                                                                            | 0   |
#      | I1751 | 75             | 75_text_bic6      | [KHMIIR, EFICIA, bicwor, COMMIS]\n                                                                                                                                                                                                                | 0   |
#      | I1751 | 75             | 75_text_iso2      | [IR, IA, or, IS]\n                                                                                                                                                                                                                                | 0   |
#      | I1751 | 75             | 75_text           | /14/LU120010001234567891 PLEASE SEE BELOW COPY OF PAYMENT\n//PLEASE ONLY ADVISE AND/OR CONFIR\n//M THIS KHMIIRXXXXX CREDIT IF BEN\n//EFICIARY AGREES TO PAY ALL YOUR\n//COMMISSIONS/CHARGES AND ANY SUBS\n//EQUENT bicworld COMMISSIONS/CHARGES\n | 0   |
#
#  @140-21
#  @SWIFT
#  @Positive
#  @MQ
#  @REFMT422#I1752
#  Scenario: Data source fields are populated correctly by AccountBICFieldTransformer
#    Given I have a real time SWIFT message named "REFMT422#" with IDs:
#      | I1752 |
#    Then I am sending the real time SWIFT messages to MQ server
#    And I download Norkom.log file from RT to "temp/SwiftTransformedMessages.log"
#    When Transformed messages are stored in "temp/SwiftTransformedMessages.log" file
#    Then Messages are parsed into a list
#    And Following data is stored in data source fields of message:
#      | msgID | tag and option | data source field | data source value                                                                                                                                     | seq |
#      | I1752 | 75             | 75_text_bic       | [bicworld, COMMISSI, KHMIIRXX]\n                                                                                                                      | 0   |
#      | I1752 | 75             | 75_text_bic11     | [bicworldXXX, COMMISSIONS, KHMIIRXXXXX]\n                                                                                                             | 0   |
#      | I1752 | 75             | 75_text_bic6      | [bicwor, COMMIS, KHMIIR]\n                                                                                                                            | 0   |
#      | I1752 | 75             | 75_text_iso2      | [or, IS, IR]\n                                                                                                                                        | 0   |
#      | I1752 | 75             | 75_text           | /16/\n/16/COMMISSIONS/CHARGES AND ANY SUBS\n/16/EQUENT bicworld COMMISSIONS/CHARGES\n/16/M THIS KHMIIRXXXXX CREDIT IF BEN\n/16/LU120010001234567891\n | 0   |
#
#  @140-22
#  @SWIFT
#  @Positive
#  @MQ
#  @REFMT456#I177D
#  Scenario: Data source fields are populated correctly by AccountBICFieldTransformer
#    Given I have a real time SWIFT message named "REFMT456#" with IDs:
#      | I177D |
#    Then I am sending the real time SWIFT messages to MQ server
#    And I download Norkom.log file from RT to "temp/SwiftTransformedMessages.log"
#    When Transformed messages are stored in "temp/SwiftTransformedMessages.log" file
#    Then Messages are parsed into a list
#    And Following data is stored in data source fields of message:
#      | msgID | tag and option | data source field | data source value                            | seq |
#      | I177D | 77D            | 77_text_iso2      | ON\n                                         | 0   |
#      | I177D | 77D            | 77_text_bic6      | DISHON\n                                     | 0   |
#      | I177D | 77D            | 77_text_bic11     | DISHONOURED\n                                | 0   |
#      | I177D | 77D            | 77_text_bic       | DISHONOU\n                                   | 0   |
#      | I177D | 77D            | 77_text           | [EXAMPLE TEXT\nFOR TAG , DISHONOURED ITEM]\n | 0   |
#
#  @140-23
#  @SWIFT
#  @Positive
#  @MQ
#  @REFMT540#I#1
#  Scenario: Data source fields are populated correctly by AccountBICFieldTransformer
#    Given I have a real time SWIFT message named "REFMT540#I#" with IDs:
#      | 1 |
#    Then I am sending the real time SWIFT messages to MQ server
#    And I download Norkom.log file from RT to "temp/SwiftTransformedMessages.log"
#    When Transformed messages are stored in "temp/SwiftTransformedMessages.log" file
#    Then Messages are parsed into a list
#    And Following data is stored in data source fields of message:
#      | msgID | tag and option | data source field | data source value | seq |
#      | 1     | 35B            | 35_isin           | US0123456704\n    | 0   |
#      | 1     | 35B            | 35_iso2           | US\n              | 0   |
#      | 1     | 35B            | 35_text_b         | null\n            | 0   |
#
#  @140-24
#  @SWIFT
#  @Positive
#  @MQ
#  @REFMT540#I#2
#  Scenario: Data source fields are populated correctly by AccountBICFieldTransformer
#    Given I have a real time SWIFT message named "REFMT540#I#" with IDs:
#      | 2 |
#    Then I am sending the real time SWIFT messages to MQ server
#    And I download Norkom.log file from RT to "temp/SwiftTransformedMessages.log"
#    When Transformed messages are stored in "temp/SwiftTransformedMessages.log" file
#    Then Messages are parsed into a list
#    And Following data is stored in data source fields of message:
#      | msgID | tag and option | data source field | data source value | seq |
#      | 2     | 35B            | 35_isin           | null\n            | 0   |
#      | 2     | 35B            | 35_iso2           | GB\n              | 0   |
#      | 2     | 35B            | 35_text_b         | /GB/0123456\n     | 0   |
#
#  @140-25
#  @SWIFT
#  @Positive
#  @MQ
#  @REFMT540#I#3
#  Scenario: Data source fields are populated correctly by AccountBICFieldTransformer
#    Given I have a real time SWIFT message named "REFMT540#I#" with IDs:
#      | 3 |
#    Then I am sending the real time SWIFT messages to MQ server
#    And I download Norkom.log file from RT to "temp/SwiftTransformedMessages.log"
#    When Transformed messages are stored in "temp/SwiftTransformedMessages.log" file
#    Then Messages are parsed into a list
#    And Following data is stored in data source fields of message:
#      | msgID | tag and option | data source field | data source value | seq |
#      | 3     | 35B            | 35_isin           | null\n            | 0   |
#      | 3     | 35B            | 35_iso2           | null\n            | 0   |
#      | 3     | 35B            | 35_text_b         | /TS/NYSE:F\n      | 0   |
#
#  @140-26
#  @SWIFT
#  @Positive
#  @MQ
#  @REFMT540#I#4
#  Scenario: Data source fields are populated correctly by AccountBICFieldTransformer
#    Given I have a real time SWIFT message named "REFMT540#I#" with IDs:
#      | 4 |
#    Then I am sending the real time SWIFT messages to MQ server
#    And I download Norkom.log file from RT to "temp/SwiftTransformedMessages.log"
#    When Transformed messages are stored in "temp/SwiftTransformedMessages.log" file
#    Then Messages are parsed into a list
#    And Following data is stored in data source fields of message:
#      | msgID | tag and option | data source field | data source value           | seq |
#      | 4     | 35B            | 35_isin           | null\n                      | 0   |
#      | 4     | 35B            | 35_iso2           | null\n                      | 0   |
#      | 4     | 35B            | 35_text_b         | /XX/SCHEMEUSED 0123456700\n | 0   |
#
#  @140-27
#  @SWIFT
#  @Positive
#  @MQ
#  @REFMT540#I#5
#  Scenario: Data source fields are populated correctly by AccountBICFieldTransformer
#    Given I have a real time SWIFT message named "REFMT540#I#" with IDs:
#      | 5 |
#    Then I am sending the real time SWIFT messages to MQ server
#    And I download Norkom.log file from RT to "temp/SwiftTransformedMessages.log"
#    When Transformed messages are stored in "temp/SwiftTransformedMessages.log" file
#    Then Messages are parsed into a list
#    And Following data is stored in data source fields of message:
#      | msgID | tag and option | data source field | data source value | seq |
#      | 5     | 35B            | 35_isin           | null\n            | 0   |
#      | 5     | 35B            | 35_iso2           | null\n            | 0   |
#      | 5     | 35B            | 35_text_b         | /FCIN/12345\n     | 0   |
#
#  @140-28
#  @SWIFT
#  @Positive
#  @MQ
#  @REFMT540#I#6#2
#  Scenario: Data source fields are populated correctly by AccountBICFieldTransformer
#    Given I have a real time SWIFT message named "REFMT540#I#6#" with IDs:
#      | 2 |
#    Then I am sending the real time SWIFT messages to MQ server
#    And I download Norkom.log file from RT to "temp/SwiftTransformedMessages.log"
#    When Transformed messages are stored in "temp/SwiftTransformedMessages.log" file
#    Then Messages are parsed into a list
#    And Following data is stored in data source fields of message:
#      | msgID | tag and option | data source field | data source value          | seq |
#      | 2     | 94B            | 94_qualifier      | TRAD\n                     | 0   |
#      | 2     | 94B            | 94_qualifier      | SAFE\n                     | 0   |
#      | 2     | 94B            | 94_qualifier      | PLIS\n                     | 0   |
#      | 2     | 94B            | 94_code           | BOIMIR\n                   | 0   |
#      | 2     | 94B            | 94_scode          | EXCH\n                     | 0   |
#      | 2     | 94B            | 94_scode          | SHHE\n                     | 0   |
#      | 2     | 94B            | 94_scode          | OTCO\n                     | 0   |
#      | 2     | 94B            | 94_text           | seqB OFF-MARKET BOIMIRXX\n | 0   |
#      | 2     | 94B            | 94_text           | seqB1 BSIRLBXX\n           | 0   |
#      | 2     | 94B            | 94_text           | seqC SEPBIRXX\n            | 0   |
#      | 2     | 94B            | 94_text_bic       | BOIMIRXX\n                 | 0   |
#      | 2     | 94B            | 94_text_bic       | BSIRLBXX\n                 | 0   |
#      | 2     | 94B            | 94_text_bic       | SEPBIRXX\n                 | 0   |
#      | 2     | 94B            | 94_text_bic11     | BOIMIRXXXXX\n              | 0   |
#      | 2     | 94B            | 94_text_bic11     | BSIRLBXXXXX\n              | 0   |
#      | 2     | 94B            | 94_text_bic11     | SEPBIRXXXXX\n              | 0   |
#      | 2     | 94B            | 94_text_bic6      | BOIMIR\n                   | 0   |
#      | 2     | 94B            | 94_text_bic6      | BSIRLB\n                   | 0   |
#      | 2     | 94B            | 94_text_bic6      | SEPBIR\n                   | 0   |
#      | 2     | 94B            | 94_text_iso2      | IR\n                       | 0   |
#      | 2     | 94B            | 94_text_iso2      | LB\n                       | 0   |
#
#  @140-29
#  @SWIFT
#  @Positive
#  @MQ
#  @REFMT540#I#6#3
#  Scenario: Data source fields are populated correctly by AccountBICFieldTransformer
#    Given I have a real time SWIFT message named "REFMT540#I#6#" with IDs:
#      | 3 |
#    Then I am sending the real time SWIFT messages to MQ server
#    And I download Norkom.log file from RT to "temp/SwiftTransformedMessages.log"
#    When Transformed messages are stored in "temp/SwiftTransformedMessages.log" file
#    Then Messages are parsed into a list
#    And Following data is stored in data source fields of message:
#      | msgID | tag and option | data source field | data source value | seq |
#      | 3     | 94F            | 94_qualifier      | TRAD\n            | 0   |
#      | 3     | 94F            | 94_code           | BOIMIR\n          | 0   |
#      | 3     | 94F            | 94_text_bic       | BOIMIRXX\n        | 0   |
#      | 3     | 94F            | 94_text_bic11     | BOIMIRXXXXX\n     | 0   |
#      | 3     | 94F            | 94_text_bic6      | BOIMIR\n          | 0   |
#      | 3     | 94F            | 94_text_iso2      | IR\n              | 0   |
#      | 3     | 94F            | 94_qualifier      | PLIS\n            | 0   |
#      | 3     | 94F            | 94_text_bic       | BSIRLBXX\n        | 0   |
#      | 3     | 94F            | 94_text_bic11     | BSIRLBXXXXX\n     | 0   |
#      | 3     | 94F            | 94_text_bic6      | BSIRLB\n          | 0   |
#      | 3     | 94F            | 94_text_iso2      | LB\n              | 0   |
#      | 3     | 94F            | 94_qualifier      | SAFE\n            | 0   |
#      | 3     | 94F            | 94_code           | SHHE\n            | 0   |
#      | 3     | 94F            | 94_bic            | ARMJAMXX\n        | 0   |
#      | 3     | 94F            | 94_bic11          | ARMJAMXXXXX\n     | 0   |
#      | 3     | 94F            | 94_iso2           | AM\n              | 0   |
#      | 3     | 94F            | 94_bic6           | ARMJAM\n          | 0   |
#
#  @140-30
#  @SWIFT
#  @Positive
#  @MQ
#  @REFMT540#I#6#4
#  Scenario: Data source fields are populated correctly by AccountBICFieldTransformer
#    Given I have a real time SWIFT message named "REFMT540#I#6#" with IDs:
#      | 4 |
#    Then I am sending the real time SWIFT messages to MQ server
#    And I download Norkom.log file from RT to "temp/SwiftTransformedMessages.log"
#    When Transformed messages are stored in "temp/SwiftTransformedMessages.log" file
#    Then Messages are parsed into a list
#    And Following data is stored in data source fields of message:
#      | msgID | tag and option | data source field | data source value          | seq |
#      | 4     | 94B            | 94_qualifier      | TRAD\n                     | 0   |
#      | 4     | 94B            | 94_code           | BOIMIR\n                   | 0   |
#      | 4     | 94B            | 94_scode          | OTCO\n                     | 0   |
#      | 4     | 94B            | 94_text           | seqB OFF-MARKET BOIMIRXX\n | 0   |
#      | 4     | 94B            | 94_text_bic       | BOIMIRXX\n                 | 0   |
#      | 4     | 94B            | 94_text_bic11     | BOIMIRXXXXX\n              | 0   |
#      | 4     | 94B            | 94_text_bic6      | BOIMIR\n                   | 0   |
#      | 4     | 94B            | 94_text_iso2      | IR\n                       | 0   |
#      | 4     | 94B            | 94_qualifier      | PLIS\n                     | 0   |
#      | 4     | 94B            | 94_scode          | EXCH\n                     | 0   |
#      | 4     | 94B            | 94_text           | seqB1 BSIRLBXX\n           | 0   |
#      | 4     | 94B            | 94_text_bic       | BSIRLBXX\n                 | 0   |
#      | 4     | 94B            | 94_text_bic11     | BSIRLBXXXXX\n              | 0   |
#      | 4     | 94B            | 94_text_bic6      | BSIRLB\n                   | 0   |
#      | 4     | 94B            | 94_text_iso2      | LB\n                       | 0   |
#      | 4     | 94C            | 94_qualifier      | SAFE\n                     | 0   |
#      | 4     | 94C            | 94_iso2           | US\n                       | 0   |
#
#  @140-31
#  @SWIFT
#  @Positive
#  @MQ
#  @REFMT540#I#6#5
#  Scenario: Data source fields are populated correctly by AccountBICFieldTransformer
#    Given I have a real time SWIFT message named "REFMT540#I#6#" with IDs:
#      | 5 |
#    Then I am sending the real time SWIFT messages to MQ server
#    And I download Norkom.log file from RT to "temp/SwiftTransformedMessages.log"
#    When Transformed messages are stored in "temp/SwiftTransformedMessages.log" file
#    Then Messages are parsed into a list
#    And Following data is stored in data source fields of message:
#      | msgID | tag and option | data source field | data source value | seq |
#      | 5     | 94H            | 94_qualifier      | TRAD\n            | 0   |
#      | 5     | 94H            | 94_bic            | BOIMIRXX\n        | 0   |
#      | 5     | 94H            | 94_bic11          | BOIMIRXXXXX\n     | 0   |
#      | 5     | 94H            | 94_iso2           | IR\n              | 0   |
#      | 5     | 94H            | 94_bic6           | BOIMIR\n          | 0   |
#
#  @140-32
#  @SWIFT
#  @Positive
#  @MQ
#  @REFMT540#I#6
#  Scenario: Data source fields are populated correctly by AccountBICFieldTransformer
#    Given I have a real time SWIFT message named "REFMT540#I#6" with IDs:
#      | 6 |
#    Then I am sending the real time SWIFT messages to MQ server
#    And I download Norkom.log file from RT to "temp/SwiftTransformedMessages.log"
#    When Transformed messages are stored in "temp/SwiftTransformedMessages.log" file
#    Then Messages are parsed into a list
#    And Following data is stored in data source fields of message:
#      | msgID | tag and option | data source field | data source value   | seq |
#      | 6     | 94B            | 94_qualifier      | TRAD\n              | 0   |
#      | 6     | 94B            | 94_code           | BOIMIR\n            | 0   |
#      | 6     | 94B            | 94_scode          | OTCO\n              | 0   |
#      | 6     | 94B            | 94_text           | OFF-MARKET BOIMIR\n | 0   |
#      | 6     | 94B            | 94_text_bic       | BOIMIRXX\n          | 0   |
#      | 6     | 94B            | 94_text_bic11     | BOIMIRXXXXX\n       | 0   |
#      | 6     | 94B            | 94_text_bic6      | BOIMIR\n            | 0   |
#      | 6     | 94B            | 94_text_iso2      | IR\n                | 0   |
#      | 6     | 35B            | 35_isin           | US0123456704\n      | 0   |
#      | 6     | 35B            | 35_iso2           | US\n                | 0   |
#      | 6     | 35B            | 35_text_b         | /FCIN/\n            | 0   |
#
#  @140-33
#  @SWIFT
#  @Positive
#  @MQ
#  @REFMT700#I#1
#  Scenario: Data source fields are populated correctly by AccountBICFieldTransformer
#    Given I have a real time SWIFT message named "REFMT700#I#" with IDs:
#      | 1 |
#    Then I am sending the real time SWIFT messages to MQ server
#    And I download Norkom.log file from RT to "temp/SwiftTransformedMessages.log"
#    When Transformed messages are stored in "temp/SwiftTransformedMessages.log" file
#    Then Messages are parsed into a list
#    And Following data is stored in data source fields of message:
#      | msgID | tag and option | data source field | data source value | seq |
#      | 1     | 41A            | 41_bic            | NDEADKKK\n        | 0   |
#      | 1     | 41A            | 41_bic11          | NDEADKKKXXX\n     | 0   |
#      | 1     | 41A            | 41_iso2           | DK\n              | 0   |
#      | 1     | 41A            | 41_bic6           | NDEADK\n          | 0   |
#
#  @140-34
#  @SWIFT
#  @Positive
#  @MQ
#  @REFMT708#I#1
#  Scenario: Data source fields are populated correctly by AccountBICFieldTransformer
#    Given I have a real time SWIFT message named "REFMT708#I#" with IDs:
#      | 1 |
#    Then I am sending the real time SWIFT messages to MQ server
#    And I download Norkom.log file from RT to "temp/SwiftTransformedMessages.log"
#    When Transformed messages are stored in "temp/SwiftTransformedMessages.log" file
#    Then Messages are parsed into a list
#    And Following data is stored in data source fields of message:
#      | msgID | tag and option | data source field | data source value                                                                                                     | seq |
#      | 1     | 45B            | 45_code           | [ADDNOT, TEST12]\n                                                                                                    | 0   |
#      | 1     | 45B            | 45_text           | [DRILLING EQUIPMENT ACCESSORIES\nAND SPARE PARTS,  ADDITIONAL MESSAGES NEEDED\nFOR VERIIRATION AND ACKNOWLEDGEMENT]\n | 0   |
#      | 1     | 45B            | 45_text_bic       | [DRILLING, ACCESSOR, MESSAGES, VERIIRAT]\n                                                                            | 0   |
#      | 1     | 45B            | 45_text_bic11     | [DRILLINGXXX, ACCESSORIES, MESSAGESXXX, VERIIRATION]\n                                                                | 0   |
#      | 1     | 45B            | 45_text_bic6      | [DRILLI, ACCESS, MESSAG, VERIIR]\n                                                                                    | 0   |
#      | 1     | 45B            | 45_text_iso2      | [LI, SS, AG, IR]\n                                                                                                    | 0   |
#
#  @140-35
#  @SWIFT
#  @Positive
#  @MQ
#  @REFMT760#I#1
#  Scenario: Data source fields are populated correctly by AccountBICFieldTransformer
#    Given I have a real time SWIFT message named "REFMT760#I#" with IDs:
#      | 1 |
#    Then I am sending the real time SWIFT messages to MQ server
#    And I download Norkom.log file from RT to "temp/SwiftTransformedMessages.log"
#    When Transformed messages are stored in "temp/SwiftTransformedMessages.log" file
#    Then Messages are parsed into a list
#    And Following data is stored in data source fields of message:
#      | msgID | tag and option | data source field | data source value            | seq |
#      | 1     | 41F            | 41_bic            | [NDEADKKK, SERAFIKK]\n       | 0   |
#      | 1     | 41F            | 41_bic11          | [NDEADKKKXXX, SERAFIKK111]\n | 0   |
#      | 1     | 41F            | 41_iso2           | [DK, FI]\n                   | 0   |
#      | 1     | 41F            | 41_bic6           | [NDEADK, SERAFI]\n           | 0   |
#
#  @140-36
#  @SWIFT
#  @Positive
#  @MQ
#  @REFMT5403#I370D#opt
#  Scenario: Data source fields are populated correctly by AccountBICFieldTransformer
#    Given I have a real time SWIFT message named "REFMT5403#I370D#" with IDs:
#      | opt |
#    Then I am sending the real time SWIFT messages to MQ server
#    And I download Norkom.log file from RT to "temp/SwiftTransformedMessages.log"
#    When Transformed messages are stored in "temp/SwiftTransformedMessages.log" file
#    Then Messages are parsed into a list
#    And Following data is stored in data source fields of message:
#      | msgID | tag and option | data source field | data source value          | seq |
#      | opt   | 70D            | 70_text           | SubseqE1SETPRTY RAFBEGXX\n | 0   |
#      | opt   | 70D            | 70_text           | SubseqE2CSHPRTY BNACESXX\n | 0   |
#      | opt   | 70D            | 70_text           | SeqFOTHRPRTY BOIMRXX\n     | 0   |
#      | opt   | 70D            | 70_text_bic       | TRANSFER\n                 | 0   |
#      | opt   | 70D            | 70_text_bic       | EIHBDEXX\n                 | 0   |
#      | opt   | 70D            | 70_text_bic       | KHMIIRXX\n                 | 0   |
#      | opt   | 70D            | 70_text_bic       | SeqCFIAC\n                 | 0   |
#      | opt   | 70D            | 70_text_bic       | MELIHKXX\n                 | 0   |
#      | opt   | 70D            | 70_text_bic       | SEPBITXX\n                 | 0   |
#      | opt   | 70D            | 70_text_bic       | RAFBEGXX\n                 | 0   |
#      | opt   | 70D            | 70_text_bic       | BNACESXX\n                 | 0   |
#      | opt   | 70D            | 70_text_bic       | BOIMIRXX\n                 | 0   |
#      | opt   | 70D            | 70_text_bic11     | TRANSFERXXX\n              | 0   |
#      | opt   | 70D            | 70_text_bic11     | EIHBDEXXXXX\n              | 0   |
#      | opt   | 70D            | 70_text_bic11     | KHMIIRXXXXX\n              | 0   |
#      | opt   | 70D            | 70_text_bic11     | SeqCFIACXXX\n              | 0   |
#      | opt   | 70D            | 70_text_bic11     | MELIHKXXXXX\n              | 0   |
#      | opt   | 70D            | 70_text_bic11     | SEPBITXXXXX\n              | 0   |
#      | opt   | 70D            | 70_text_bic11     | RAFBEGXXXXX\n              | 0   |
#      | opt   | 70D            | 70_text_bic11     | BNACESXXXXX\n              | 0   |
#      | opt   | 70D            | 70_text_bic11     | BOIMIRXXXXX\n              | 0   |
#      | opt   | 70D            | 70_text_bic6      | TRANSF\n                   | 0   |
#      | opt   | 70D            | 70_text_bic6      | EIHBDE\n                   | 0   |
#      | opt   | 70D            | 70_text_bic6      | KHMIIR\n                   | 0   |
#      | opt   | 70D            | 70_text_bic6      | SeqCFI\n                   | 0   |
#      | opt   | 70D            | 70_text_bic6      | MELIHK\n                   | 0   |
#      | opt   | 70D            | 70_text_bic6      | SEPBIT\n                   | 0   |
#      | opt   | 70D            | 70_text_bic6      | RAFBEG\n                   | 0   |
#      | opt   | 70D            | 70_text_bic6      | BNACES\n                   | 0   |
#      | opt   | 70D            | 70_text_bic6      | BOIMIR\n                   | 0   |
#      | opt   | 70D            | 70_text_iso2      | IR\n                       | 0   |
#      | opt   | 70D            | 70_text_iso2      | ES\n                       | 0   |
#      | opt   | 70D            | 70_text_iso2      | EG\n                       | 0   |
#      | opt   | 70D            | 70_text_iso2      | IT\n                       | 0   |
#      | opt   | 70D            | 70_text_iso2      | HK\n                       | 0   |
#      | opt   | 70D            | 70_text_iso2      | FI\n                       | 0   |
#      | opt   | 70D            | 70_text_iso2      | IR\n                       | 0   |
#      | opt   | 70D            | 70_text_iso2      | DE\n                       | 0   |
#      | opt   | 70D            | 70_text_iso2      | SF\n                       | 0   |
#
#  @140-37
#  @SWIFT
#  @Positive
#  @MQ
#  @REFMT5403#I370D
#  Scenario: Data source fields are populated correctly by AccountBICFieldTransformer
#    Given I have a real time SWIFT message named "REFMT5403#" with IDs:
#      | I370D |
#    Then I am sending the real time SWIFT messages to MQ server
#    And I download Norkom.log file from RT to "temp/SwiftTransformedMessages.log"
#    When Transformed messages are stored in "temp/SwiftTransformedMessages.log" file
#    Then Messages are parsed into a list
#    And Following data is stored in data source fields of message:
#      | msgID | tag and option | data source field | data source value                        | seq |
#      | I370D | 70D            | 70_text           | abc/SDF-96//KHMIIRXXXXX///ROC/98I\nU87\n | 0   |
#      | I370D | 70D            | 70_text           | ACCOUNT TRANSFER\n                       | 0   |
#      | I370D | 70D            | 70_text           | SECOND LEG NARRATIVE\n                   | 0   |
#      | I370D | 70D            | 70_text_bic       | KHMIIRXX\n                               | 0   |
#      | I370D | 70D            | 70_text_bic       | TRANSFER\n                               | 0   |
#      | I370D | 70D            | 70_text_iso2      | IR\n                                     | 0   |
#      | I370D | 70D            | 70_text_iso2      | SF\n                                     | 0   |
#      | I370D | 70D            | 70_text_bic6      | KHMIIR\n                                 | 0   |
#      | I370D | 70D            | 70_text_bic6      | TRANSF\n                                 | 0   |
#      | I370D | 70D            | 70_text_bic11     | KHMIIRXXXXX\n                            | 0   |
#      | I370D | 70D            | 70_text_bic11     | TRANSFERXXX\n                            | 0   |
#
#  @140-38
#  @SWIFT
#  @Positive
#  @MQ
#  @REFMTMT760#I#2
#  Scenario: Data source fields are populated correctly by AccountBICFieldTransformer
#    Given I have a real time SWIFT message named "REFMTMT760#I#" with IDs:
#      | 2 |
#    Then I am sending the real time SWIFT messages to MQ server
#    And I download Norkom.log file from RT to "temp/SwiftTransformedMessages.log"
#    When Transformed messages are stored in "temp/SwiftTransformedMessages.log" file
#    Then Messages are parsed into a list
#    And Following data is stored in data source fields of message:
#      | msgID | tag and option | data source field | data source value                                                   | seq |
#      | 2     | 44H            | 44_iso2           | PL, PL\n                                                            | 0   |
#      | 2     | 44H            | 44_text_h         | Narrative account89012345678901234567asdfghjk890123465xjhgfdsagfd\n | 0   |
#      | 2     | 58A            | 58_acc            | PL890123456789012345678901234\n                                     | 0   |
#      | 2     | 58A            | 58_bic            | KHMIIRXX\n                                                          | 0   |
#      | 2     | 58A            | 58_bic11          | KHMIIRXXXXX\n                                                       | 0   |
#      | 2     | 58A            | 58_iso2           | IR\n                                                                | 0   |
#      | 2     | 58A            | 58_bic6           | KHMIIR\n                                                            | 0   |
#      | 2     | 72Z            | 72_code           | TELEBEN\n                                                           | 0   |
#      | 2     | 72Z            | 72_text           | BNACESM1XXX\nTELEBEN DETAILS OF BANK INFO\nVERY IMPORTANT STUFF\n   | 0   |
#      | 2     | 72Z            | 72_text_bic       | BNACESM1\n                                                          | 0   |
#      | 2     | 72Z            | 72_text_bic11     | BNACESM1XXX\n                                                       | 0   |
#      | 2     | 72Z            | 72_text_bic6      | BNACES\n                                                            | 0   |
#      | 2     | 72Z            | 72_text_iso2      | ES\n                                                                | 0   |
#
#  @140-39
#  @SWIFT
#  @Positive
#  @MQ
#  @REFMTMT760#O#1
#  Scenario: Data source fields are populated correctly by AccountBICFieldTransformer
#    Given I have a real time SWIFT message named "REFMTMT760#O#" with IDs:
#      | 1 |
#    Then I am sending the real time SWIFT messages to MQ server
#    And I download Norkom.log file from RT to "temp/SwiftTransformedMessages.log"
#    When Transformed messages are stored in "temp/SwiftTransformedMessages.log" file
#    Then Messages are parsed into a list
#    And Following data is stored in data source fields of message:
#      | msgID | tag and option     | data source field | data source value | seq |
#      | 1     | Header Block 1 BIC | direction         | O:\n              | 0   |
#      | 1     | Header Block 1 BIC | receiverbic       | NDEADKKK\n        | 0   |
#      | 1     | Header Block 1 BIC | receiverbic_bic6  | NDEADK\n          | 0   |
#      | 1     | Header Block 1 BIC | receiverbic_iso2  | DK\n              | 0   |
#      | 1     | Header Block 2 BIC | direction         | O:\n              | 0   |
#      | 1     | Header Block 2 BIC | senderbic         | CHASUS33\n        | 0   |
#      | 1     | Header Block 2 BIC | senderbic_bic6    | CHASUS\n          | 0   |
#      | 1     | Header Block 2 BIC | senderbic_iso2    | US\n              | 0   |
