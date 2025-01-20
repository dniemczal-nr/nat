#mvn clean verify -Dtags="@182" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true -Dapplication.hostname=10.222.21.64 -Dapplication.port=9090 -DisCurrentIterationDelta=true -DcurrentIterationNumber=44

@182
@SmbdRegression

Feature: 182 Smbd Zeppelin regression

  @182-1
  @EBE000320-7231
  @EBE000320-8247
  Scenario: 182 Smbd regression Zeppelin tests
    Given I open Zeppelin Environment
    When I open Zeppelin auto test section
    And I run all Zeppelin paragraphs
      | Profile Key                                                                        | Profile Key Short                        |
      | FIM2ZhMmE5MzY1YzViYzEyNTVlZjdhZGEyN2FiYj@@Customer_Account@@FI_SUSPICIOUS_ACTIVITY | FIM2ZhMmE5MzY1YzViYzEyNTVlZjdhZGEyN2FiYj |
      | FIMDNhMzY0ODIzYTU5ZGU3YjJmMzcxZDZmOGYwNm@@Customer_Account@@FI_SUSPICIOUS_ACTIVITY | FIMDNhMzY0ODIzYTU5ZGU3YjJmMzcxZDZmOGYwNm |
      | FIMDg2ODZlMTk4OGM2OGEzOWIwNDhlMzE5ZDQzZj@@Customer_Account@@FI_SUSPICIOUS_ACTIVITY | FIMDg2ODZlMTk4OGM2OGEzOWIwNDhlMzE5ZDQzZj |
      | FIOGE2MWZiMDVjNWI5ODUwYzYzZmVhZDczM@@Customer_Client@@FI_SUSPICIOUS_ACTIVITY       | FIOGE2MWZiMDVjNWI5ODUwYzYzZmVhZDczM      |
      | FIOTkzMTQ4ZDIxMzQzYWY4ZWE5MmQ5ZDlkN@@Customer_Client@@FI_SUSPICIOUS_ACTIVITY       | FIOTkzMTQ4ZDIxMzQzYWY4ZWE5MmQ5ZDlkN      |
    Then I assert that Zeppelin table row is correct:
      | Profile Key                                                                        | col1 | col2 |
      | FIMDNhMzY0ODIzYTU5ZGU3YjJmMzcxZDZmOGYwNm@@Customer_Account@@FI_SUSPICIOUS_ACTIVITY | 8    | 268.0  |
      | FIMDg2ODZlMTk4OGM2OGEzOWIwNDhlMzE5ZDQzZj@@Customer_Account@@FI_SUSPICIOUS_ACTIVITY | 4    | 75.0   |
      | FIOGE2MWZiMDVjNWI5ODUwYzYzZmVhZDczM@@Customer_Client@@FI_SUSPICIOUS_ACTIVITY       | 4    | 75.0   |
      | FIOTkzMTQ4ZDIxMzQzYWY4ZWE5MmQ5ZDlkN@@Customer_Client@@FI_SUSPICIOUS_ACTIVITY       | 8    | 268.0  |
    And I assert that Zeppelin table row is correct:
      | Profile Key                                                                        | col1 | col2 |
      | FIM2ZhMmE5MzY1YzViYzEyNTVlZjdhZGEyN2FiYj@@Customer_Account@@FI_SUSPICIOUS_ACTIVITY | SA   |      |
      | FIM2ZhMmE5MzY1YzViYzEyNTVlZjdhZGEyN2FiYj@@Customer_Account@@FI_SUSPICIOUS_ACTIVITY | FI   |      |
      | FIM2ZhMmE5MzY1YzViYzEyNTVlZjdhZGEyN2FiYj@@Customer_Account@@FI_SUSPICIOUS_ACTIVITY | ID   |      |
      | FIM2ZhMmE5MzY1YzViYzEyNTVlZjdhZGEyN2FiYj@@Customer_Account@@FI_SUSPICIOUS_ACTIVITY |      | SA   |
      | FIM2ZhMmE5MzY1YzViYzEyNTVlZjdhZGEyN2FiYj@@Customer_Account@@FI_SUSPICIOUS_ACTIVITY |      | FI   |
      | FIM2ZhMmE5MzY1YzViYzEyNTVlZjdhZGEyN2FiYj@@Customer_Account@@FI_SUSPICIOUS_ACTIVITY |      | BE   |
      | FIM2ZhMmE5MzY1YzViYzEyNTVlZjdhZGEyN2FiYj@@Customer_Account@@FI_SUSPICIOUS_ACTIVITY |      | TR   |
      | FIM2ZhMmE5MzY1YzViYzEyNTVlZjdhZGEyN2FiYj@@Customer_Account@@FI_SUSPICIOUS_ACTIVITY |      | CZ   |
      | FIM2ZhMmE5MzY1YzViYzEyNTVlZjdhZGEyN2FiYj@@Customer_Account@@FI_SUSPICIOUS_ACTIVITY |      | TW   |
      | FIM2ZhMmE5MzY1YzViYzEyNTVlZjdhZGEyN2FiYj@@Customer_Account@@FI_SUSPICIOUS_ACTIVITY |      | ID   |
      | FIM2ZhMmE5MzY1YzViYzEyNTVlZjdhZGEyN2FiYj@@Customer_Account@@FI_SUSPICIOUS_ACTIVITY |      | FR   |

