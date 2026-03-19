#mvn clean verify -Dcucumber.filter.tags="@IspOdd" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true

@NetReveal
@NetRevealSanity
@AbSanity
@AbOddCheck

Feature: 04 Check if the customer marked for scoring is getting ODD rescore

  Scenario Outline: Mark the customer for rescore and check if the rescore happens
    Given The "<customer>" is present in Customers table
    Given The "<customer>" is present in Customers table like
    And The "<customer>"'s is not marked for rescore
    When I mark the "<customer>" for rescore by changing the flag
    And I check for "<customer>"'s presence in the view V_CDD_CUSTOMER_INSCOPE
    Then I wait for the "<customer>" to be out of the view V_CDD_CUSTOMER_INSCOPE
    And I assert that the "<customer>"'s risk value is equal to the "<score>"

    Examples:
      | customer | score |
      | ODDPB%   | 58000 |


