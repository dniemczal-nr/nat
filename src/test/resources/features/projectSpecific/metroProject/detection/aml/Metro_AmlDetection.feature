#mvn clean verify -Dcucumber.filter.tags="@Metro_Detection_AML" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@Metro_Detection_AML
@Metro_AML
@MBV9-1640

Feature: Test for AML detection

  Scenario Outline: Checking AML detections in database - positive cases (Alert generated)
    Then I assert that there are at least one transaction for scenario name "<scenarioName>" with variant "<scenarioVariant>"
    And I assert that there are at least one detection for scenario name "<scenarioName>" with variant "<scenarioVariant>"
    And I assert that alert is generated for scenario name "<scenarioName>" with variant "<scenarioVariant>" and customer
    #And I assert that alert text for scenario name "<scenarioName>" with variant "<scenarioVariant>" is "<alertText>"

    Examples:
      | scenarioName | scenarioVariant | alertText                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |
    #MBV9-322 MBV9-1063 overriden by MBV9-1541
     # | SS004        | P1              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
    #MBV9-322 MBV9-1064 overriden by MBV9-1541
     # | SS004        | P2              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
    #MBV9-322 MBV9-1065 overriden by MBV9-1541
     # | SS004        | P3              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
    #MBV9-330 MBV9-1107
      | SS057        | P1              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
    #MBV9-330 MBV9-1108
      | SS057        | P2              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
    #MBV9-330 MBV9-1109
      | SS057        | P3              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
    #MBV9-323 MBV9-1085
      | DS09a        | P1              | DS09a: Total cash deposit in current week = <b>6000.00 sterling</b><br/>One week threshold = <b>5000.00 sterling</b><br/>Number of cash deposits in current week = <b>3</b><br/><br/>Total cash deposit in past two weeks = <b>6000.00 sterling</b><br/>Two weeks threshold = <b>9000.00 sterling</b><br/>Number of cash deposits in past two weeks = <b>3</b> <br/><br/>Total cash deposit in past three weeks = <b>6000.00 sterling</b><br/>Three weeks threshold = <b>13000.00 sterling</b><br/>Number of cash deposits in past three weeks = <b>3</b><br/><br/>Number of accounts involved = <b>3</b><br/><br/>Cash deposit weekly average over previous 12 weeks = <b>0.00</b> sterling    |
    #MBV9-323 MBV9-1086
      | DS09a        | P2              | DS09a: Total cash deposit in current week = <b>3000.00 sterling</b><br/>One week threshold = <b>5000.00 sterling</b><br/>Number of cash deposits in current week = <b>3</b><br/><br/>Total cash deposit in past two weeks = <b>4000.00 sterling</b><br/>Two weeks threshold = <b>9000.00 sterling</b><br/>Number of cash deposits in past two weeks = <b>4</b> <br/><br/>Total cash deposit in past three weeks = <b>14000.00 sterling</b><br/>Three weeks threshold = <b>13000.00 sterling</b><br/>Number of cash deposits in past three weeks = <b>5</b><br/><br/>Number of accounts involved = <b>3</b><br/><br/>Cash deposit weekly average over previous 12 weeks = <b>916.67</b> sterling |
    #MBV9-326 MBV9-1079
      | SS061        | P1              | SS061: This customer has received 54000.00 cash deposits the past 12 months.<br/> The customer has had a credit turnover in the same period of 75000.00.<br/> This customer met the definition of a cash intensive business last month. The definition of a cash intensive business used is any non personal customer with cash turnover over 190000.00 in a 12 month period.<br/>The customer can also meet the definition by having a turnover of 50.00% or more in cash in a 12 month period.<br/>                                                                                                                                                                                           |
    #MBV9-326 MBV9-1080 overriden by MBV9-1541
      #| SS061        | P2              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
    #MBV9-329 MBV9-1098
      | SS060        | P1              | SS060: This customer has a link to a prohibited country and requires review due to the increased sanctions risk.<br/>The customer has breached the monthly International threshold for a PCN. They had a total of 1750.00 GBP in international credits in the last month and 2000.00 in international debits in the last month.<br/>                                                                                                                                                                                                                                                                                                                                                            |
    #MBV9-329 MBV9-1099 overriden by MBV9-1541
      #| SS060        | P2              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
    #MBV9-329 MBV9-1100
      | SS060        | P3              | SS060: This customer has a link to a prohibited country and requires review due to the increased sanctions risk.<br/>  The customer has breached the monthly cash credit threshold for a PCN. They had a total of 4000.00 GBP in Cash Credits in the last month.<br/>                                                                                                                                                                                                                                                                                                                                                                                                                           |
    #MBV9-329 MBV9-1101 overriden by MBV9-1541
      #| SS060        | P4              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
    #MBV9-307 MBV9-998
      | DS04a        | P1              | DS04a: Weekly cash deposit amount of 15000.00 Sterling exceeds the threshold 10000.00 Sterling. <br/>The account or client is known in the system for 1 full calendar months.<br/>The average cash deposit weekly amount is 0.00 Sterling having a deviation of 0.00 Sterling (both figures only meaningful after 4 full calendar months).                                                                                                                                                                                                                                                                                                                                                      |
    #MBV9-307 MBV9-1007
      | DS04a        | P2              | DS04a: Weekly cash deposit amount of 11000.0 Sterling exceeds the threshold 10000.0 Sterling. <br/>The account or client is known in the system for 1 full calendar months.<br/>The average cash deposit weekly amount is 0.0 Sterling having a deviation of 0.0 Sterling (both figures only meaningful after 4 full calendar months).                                                                                                                                                                                                                                                                                                                                                          |
    #MBV9-319 MBV9-1000
      | DS26a        | P1              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
    #MBV9-319 MBV9-1001
      | DS26a        | P2              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
    #MBV9-319 MBV9-1002
      | DS26a        | P3              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
    #MBV9-319 MBV9-1004
      | DS26a        | P5              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
    #MBV9-320 MBV9-990
      | DS25a        | P1              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
    #MBV9-320 MBV9-991
      | DS25a        | P2              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
    #MBV9-320 MBV9-992
      | DS25a        | P3              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
    #MBV9-320 MBV9-993
      | DS25a        | P4              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
    #MBV9-320 MBV9-994
      | DS25a        | P5              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
    #MBV9-321 MBV9-1017
      | SS042        | P1              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
    #MBV9-321 MBV9-1018
      | SS042        | P2              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
    #MBV9-324 MBV9-1072
      | DS11a        | P1              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
    #MBV9-324 MBV9-1073
      | DS11a        | P2              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
    #MBV9-325 MBV9-1025
      | DS13a        | P1              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
    #MBV9-325 MBV9-1027
      | DS13a        | P2              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
    #MBV9-327 MBV9-1038
      | SS054        | P1              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
    #MBV9-327 MBV9-1039
      | SS054        | P2              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
    #MBV9-328 MBV9-1043
      | SS058        | P1              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
    #MBV9-328 MBV9-1044
      | SS058        | P2              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
    #MBV9-328 MBV9-1050
      | SS058        | P3              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
    #MBV9-328 MBV9-1051
      | SS058        | P4              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
    #MBV9-331 MBV9-1059 overriden by MBV9-1541
      #| SS031        | P1              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
    #MBV9-305 MBV9-901
      | DS02a        | P1              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
    #MBV9-306 MBV9-881
      | DS06a        | P1              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
    #MBV9-306 MBV9-882
      | DS06a        | P2              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
    #MBV9-273 MBV9-454
      | SS001        | P1              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
    #MBV9-273 MBV9-456
      | SS001        | P2              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
    #MBV9-273 MBV9-458
      | SS001        | P3              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
    #MBV9-273 MBV9-459
      | SS001        | P4              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
    #MBV9-273 MBV9-461
      | SS001        | P5              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
    #MBV9-273 MBV9-463
      | SS001        | P6              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
    #MBV9-273 MBV9-566
      | SS001        | P7              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
    #MBV9-272 MBV9-1011
      | SS052        | P1              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
    #MBV9-272 MBV9-1012
      | SS052        | P2              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
    #MBV9-272 MBV9-1013
      | SS052        | P3              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
    #MBV9-272 MBV9-1014
      | SS052        | P4              | to check                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |


    #SS042: This customer has had a rapid movement in funds from Cash Credits to Wire International Debits.<br/>
    # The value of Cash Credits over the last month is GBP 1900.0.<br/>The value of Wire International Debits over
    # the last month is GBP 1750.0.<br/>These values are close to each other, the deviation is
    # just 7.894736842105263%. |

  #MBV9-1160 DS13a missing space
  Scenario Outline: Checking AML detections in database - negative cases (Alert not generated)
    Then I assert that there are at least one transaction for scenario name "<scenarioName>" with variant "<scenarioVariant>"
    And I assert that there are no detection for scenario name "<scenarioName>" with variant "<scenarioVariant>"
    And I assert that alert is not generated for scenario name "<scenarioName>" with variant "<scenarioVariant>" and customer

    Examples:
      | scenarioName | scenarioVariant |
    #MBV9-322 MBV9-1067
      | SS004        | N2              |
    #MBV9-322 MBV9-1068
      | SS004        | N3              |
    #MBV9-322 MBV9-1069
      | SS004        | N4              |
    #MBV9-322 MBV9-1070
      | SS004        | N5              |
    #MBV9-330 MBV9-1111
      | SS057        | N2              |
    #MBV9-330 MBV9-1112
      | SS057        | N3              |
    #MBV9-323 MBV9-1088
      | DS09a        | N1              |
    #MBV9-323 MBV9-1089
      | DS09a        | N2              |
    #MBV9-326 MBV9-1081
      | SS061        | N1              |
    #MBV9-326 MBV9-1082
      | SS061        | N2              |
    #MBV9-326 MBV9-1083
      | SS061        | N3              |
    #MBV9-326 MBV9-1084
      | SS061        | N4              |
    #MBV9-329 MBV9-1104
      | SS060        | N1              |
    #MBV9-329 MBV9-1105
      | SS060        | N2              |
    #MBV9-307 MBV9-1008
      | DS04a        | N1              |
    #MBV9-307 MBV9-1009
      | DS04a        | N2              |
    #MBV9-319 MBV9-1005
      | DS26a        | N1              |
    #MBV9-319 MBV9-1006
      | DS26a        | N2              |
    #MBV9-320 MBV9-995
      | DS25a        | N1              |
    #MBV9-320 MBV9-997
      | DS25a        | N2              |
    #MBV9-321 MBV9-1019 #last
      | SS042        | N1              |
    #MBV9-321 MBV9-1020
      | SS042        | N2              |
    #MBV9-324 MBV9-1074
      | DS11a        | N1              |
    #MBV9-324 MBV9-1075
      | DS11a        | N2              |
    #MBV9-325 MBV9-1026
      | DS13a        | N2              |
    #MBV9-325 MBV9-1029
      | DS13a        | N1              |
    #MBV9-327 MBV9-1040
      | SS054        | N1              |
    #MBV9-327 MBV9-1041
      | SS054        | N2              |
    #MBV9-328 MBV9-1045
      | SS058        | N1              |
    #MBV9-328 MBV9-1046
      | SS058        | N2              |
    #MBV9-328 MBV9-1047
      | SS058        | N3              |
    #MBV9-328 MBV9-1048
      | SS058        | N4              |
    #MBV9-328 MBV9-1049
      | SS058        | N5              |
    #MBV9-328 MBV9-1052
      | SS058        | N6              |
    #MBV9-328 MBV9-1053
      | SS058        | N7              |
    #MBV9-328 MBV9-1054
      | SS058        | N8              |
    #MBV9-328 MBV9-1055
      | SS058        | N9              |
    #MBV9-328 MBV9-1056
      | SS058        | N0              |
    #MBV9-331 MBV9-1060
      | SS031        | N1              |
    #MBV9-331 MBV9-1061
      | SS031        | N2              |
    #MBV9-331 MBV9-1062
      | SS031        | N3              |
    #MBV9-305 MBV9-902
      | DS02a        | N1              |
    #MBV9-306 MBV9-883
      | DS06a        | N1              |
    #MBV9-306 MBV9-884
      | DS06a        | N2              |
    #MBV9-306 MBV9-885
      | DS06a        | N3              |
    #MBV9-273 MBV9-455
      | SS001        | N1              |
    #MBV9-273 MBV9-457
      | SS001        | N2              |
    #MBV9-273 MBV9-460
      | SS001        | N3              |
    #MBV9-273 MBV9-462
      | SS001        | N4              |
    #MBV9-273 MBV9-568
      | SS001        | N5              |
    #MBV9-273 MBV9-569
      | SS001        | N6              |
    #MBV9-273 MBV9-570
      | SS001        | N7              |
    #MBV9-273 MBV9-571
      | SS001        | N8              |
    #MBV9-272 MBV9-1015
      | SS052        | N1              |
    #MBV9-272 MBV9-1016
      | SS052        | N2              |