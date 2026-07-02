package com.netreveal.glue;

import com.netreveal.support.CommonDataHolder;
import com.netreveal.support.DatabaseDataHandler;
import com.netreveal.support.IfsBatchHandler;
import com.netreveal.support.OddProcessingSupport;
import com.netreveal.support.Waits;
import com.netreveal.support.Utils;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.function.Function;

public class OddReylSteps {
    private final Logger logger = LogManager.getLogger(this);
    private final OddProcessingSupport oddProcessingSupport = new OddProcessingSupport();
    private final Waits waits = new Waits();
    private final Utils utils = new Utils();
    private String customer1;
    private String customer2;
    private static final Map<String, Integer> REVIEW_DAYS_BY_RISK_LEVEL = Map.of(
            "LOW",         2555,
            "MEDIUM-LOW",  1460,
            "MEDIUM-HIGH",  730,
            "HIGH",         365
    );

    private int getReviewDaysForRiskLevel(String riskLevelName) {
        String normalizedRiskLevel = riskLevelName.trim().toUpperCase(Locale.ROOT).replace('_', '-');
        Integer reviewDays = REVIEW_DAYS_BY_RISK_LEVEL.get(normalizedRiskLevel);
        if (reviewDays == null) {
            throw new AssertionError("Unsupported risk level '%s'. Supported values: %s"
                    .formatted(riskLevelName, REVIEW_DAYS_BY_RISK_LEVEL.keySet()));
        }
        return reviewDays;
    }

    @When("I verify that customers with category {string}, status {string} are scored")
    public void iVerifyThatCustomersWithCategoryStatusAreScored(String category, String status) {
        String customerScoredQuery = """
                SELECT count(1)
                FROM customers c
                JOIN customer_dynamic cd
                ON c.customer_id = cd.CUSTOMER_ID
                WHERE c.CUSTOMER_STATUS_CODE = '%s'
                AND c.CUSTOMER_CATEGORY_CODE = '%s'
                AND cd.CALCULATED_SCORE IS NOT NULL
                """.formatted(status, category);
        String customerNotScoredQuery = """
                SELECT count(1)
                FROM customers c
                JOIN customer_dynamic cd
                ON c.customer_id = cd.CUSTOMER_ID
                WHERE c.CUSTOMER_STATUS_CODE = '%s'
                AND c.CUSTOMER_CATEGORY_CODE = '%s'
                AND cd.CALCULATED_SCORE IS NULL
                """.formatted(status, category);
        int customerScoredCount =
                Integer.parseInt(DatabaseDataHandler.initDatabaseDataHandler().executeSelectStatementAndGetSpecificColumn(customerScoredQuery, "count(1)"));
        int customerNotScoredCount =
                Integer.parseInt(DatabaseDataHandler.initDatabaseDataHandler().executeSelectStatementAndGetSpecificColumn(customerNotScoredQuery, "count(1)"));
        int totalCustomerCount = customerScoredCount + customerNotScoredCount;
        if (totalCustomerCount == 0) {
            throw new AssertionError("No customers found with category %s and status %s".formatted(category, status));
        }
        if (customerNotScoredCount > 0) {
            throw new AssertionError("%d customers with category %s and status %s are not scored".formatted(customerNotScoredCount, category, status));
        } else {
            logger.info("%d customers with category %s and status %s are scored".formatted(customerScoredCount,
                    category, status));
        }
    }

    @When("I verify that application that the following parameter is set as expected")
    public void iVerifyThatApplicationThatTheFollowingParameterIsSetAsExpected(DataTable dataTable) {
        dataTable.asMaps().forEach(row -> {
            String parameterName = row.get("name");
            String expectedValue = row.get("value_string");
            String deleted = row.get("deleted");
            String parameterValueQuery = """
                    SELECT value_string
                    FROM CONFIGURATION_PARAMETER_VALUES
                    WHERE name = '%s'
                    AND deleted = '%s'
                    """.formatted(parameterName, deleted);
            String actualValue =
                    DatabaseDataHandler.initDatabaseDataHandler().executeSelectStatementAndGetSpecificColumn(parameterValueQuery, "value_string");
            if (!expectedValue.equals(actualValue)) {
                throw new AssertionError("Parameter %s is expected to be %s but was %s".formatted(parameterName,
                        expectedValue, actualValue));
            } else {
                logger.info("Parameter %s is set as expected with value %s".formatted(parameterName, expectedValue));
            }
        });
    }

     @When("I verify that the customer {string} has category {string}")
     public void iVerifyThatTheCustomerHasCategory(String customer_id, String category) {
         String customerCategoryQuery = """
                 SELECT CUSTOMER_CATEGORY_CODE
                 FROM customers
                 WHERE customer_id = '%s'
                 """.formatted(customer_id);
         String actualCategory =
                 DatabaseDataHandler.initDatabaseDataHandler().executeSelectStatementAndGetSpecificColumn(customerCategoryQuery, "CUSTOMER_CATEGORY_CODE");
         if (!category.equals(actualCategory)) {
             throw new AssertionError("Customer %s is expected to have category %s but has category %s".formatted(customer_id,
                     category, actualCategory));
         } else {
             logger.info("Customer %s has the expected category %s".formatted(customer_id, category));
         }
     }

     @When("I verify that customer {string} is not scored")
     public void iVerifyThatCustomerIsNotScored(String customerId) {
         // Check score is 0
         String scoreQuery = """
                 SELECT CALCULATED_SCORE
                 FROM CUSTOMER_DYNAMIC
                 WHERE CUSTOMER_ID = '%s'
                 """.formatted(customerId);

         String score = DatabaseDataHandler.initDatabaseDataHandler()
                 .executeSelectStatementAndGetSpecificColumn(scoreQuery, "CALCULATED_SCORE");

         if (score == null) {
             throw new AssertionError("Customer " + customerId + " should have score 0 but has no score");
         }
         if (!"0".equals(score)) {
             throw new AssertionError("Customer " + customerId + " should have score 0 but has score: " + score);
         }

         // Check there are no risk contributions
         String contribCountQuery = """
                 SELECT COUNT(1) AS contribCount
                 FROM CDD_CUSTOMER_SCORE_CONTRIB CONTRIB
                 LEFT JOIN CDD_CUSTOMER_SCORE SCORE ON CONTRIB.SCORE_ID = SCORE.ID
                 WHERE CUSTOMER_ID = '%s'
                 """.formatted(customerId);

         String contribCountStr = DatabaseDataHandler.initDatabaseDataHandler()
                 .executeSelectStatementAndGetSpecificColumn(contribCountQuery, "contribCount");

         int contribCount = Integer.parseInt(contribCountStr);
         if (contribCount != 0) {
             throw new AssertionError("Customer " + customerId + " should have no CDD_CUSTOMER_SCORE_CONTRIB rows but has: " + contribCount);
         }
     }

     @When("I verify that customer {string} has risk factor {string} contribution of {string} or is not present")
     public void iVerifyCustomerHasRiskFactorContributionOrAbsent(String customerId,
                                                                  String riskFactorName,
                                                                  String expectedContribution) {
         DatabaseDataHandler db = DatabaseDataHandler.initDatabaseDataHandler();
         String query = """
                 SELECT CONTRIB.CONTRIBUTION AS CONTRIBUTION
                 FROM CDD_CUSTOMER_SCORE_CONTRIB CONTRIB
                 LEFT JOIN CDD_CUSTOMER_SCORE SCORE ON CONTRIB.SCORE_ID = SCORE.ID
                 WHERE CUSTOMER_ID = '%s'
                 AND UPPER(CHECK_NAME) = UPPER('%s')
                 """.formatted(customerId, riskFactorName);

         String actualContribution = db.executeSelectStatementAndGetSpecificColumn(query, "CONTRIBUTION");

         if (actualContribution == null || actualContribution.isBlank()) {
             return;
         }

         if (!actualContribution.contains(expectedContribution)) {
             throw new AssertionError("Customer " + customerId
                     + " has unexpected contribution for risk factor '" + riskFactorName + "'. "
                     + "Expected to contain: " + expectedContribution + ", actual: " + actualContribution);
         }
     }

     @When("I verify that customer {string} has risk factor {string} contribution of {string}")
     public void iVerifyCustomerHasRiskFactorContribution(String customerId,
                                                         String riskFactorName,
                                                         String expectedContribution) {
         DatabaseDataHandler db = DatabaseDataHandler.initDatabaseDataHandler();
         String query = """
                 SELECT CONTRIB.CONTRIBUTION AS CONTRIBUTION
                 FROM CDD_CUSTOMER_SCORE_CONTRIB CONTRIB
                 LEFT JOIN CDD_CUSTOMER_SCORE SCORE ON CONTRIB.SCORE_ID = SCORE.ID
                 WHERE CUSTOMER_ID = '%s'
                 AND UPPER(CHECK_NAME) = UPPER('%s')
                 """.formatted(customerId, riskFactorName);

         String actualContribution = db.executeSelectStatementAndGetSpecificColumn(query, "CONTRIBUTION");

         if (actualContribution == null || actualContribution.isBlank()) {
             throw new AssertionError("Customer " + customerId
                     + " has no contribution for risk factor '" + riskFactorName + "' but expected: "
                     + expectedContribution);
         }

         if (!actualContribution.contains(expectedContribution)) {
             throw new AssertionError("Customer " + customerId
                     + " has unexpected contribution for risk factor '" + riskFactorName + "'. "
                     + "Expected to contain: " + expectedContribution + ", actual: " + actualContribution);
         }
     }


    @When("I verify that the following customer link types are present in lookup table")
    public void iVerifyThatTheFollowingCustomerLinkTypesArePresentInLookupTable(DataTable dataTable) {
        DatabaseDataHandler db = DatabaseDataHandler.initDatabaseDataHandler();
        List<String> expected = new ArrayList<>();
        dataTable.asMaps().forEach(row -> expected.add(
                "%s|%s|%s".formatted(row.get("name"), row.get("range_min"), row.get("range_max"))));

        List<String> actual = new ArrayList<>();
        ResultSet resultSet = db.executeQueryAndGetResultSet("""
                SELECT range_name || '|' || TO_CHAR(range_min) || '|' || TO_CHAR(range_max) AS RANGE_KEY
                FROM LOOKUP_RANGE
                WHERE range_type = 'BO_ROLE_TYPE_PERCENT_OWNERSHIP'
                """);

        try {
            if (resultSet == null) {
                throw new AssertionError("Unable to fetch LOOKUP_RANGE rows for BO_ROLE_TYPE_PERCENT_OWNERSHIP");
            }

            while (resultSet.next()) {
                actual.add(resultSet.getString("RANGE_KEY"));
            }
        } catch (Exception e) {
            throw new AssertionError("Failed while reading LOOKUP_RANGE rows", e);
        } finally {
            db.closeConnectionResources();
        }

        Collections.sort(expected);
        Collections.sort(actual);

        if (!expected.equals(actual)) {
            throw new AssertionError("LOOKUP_RANGE 1:1 check failed for range_type='BO_ROLE_TYPE_PERCENT_OWNERSHIP'"
                                     + " | expected=" + expected
                                     + " | actual=" + actual);
        }

        logger.info("LOOKUP_RANGE 1:1 verification passed for BO_ROLE_TYPE_PERCENT_OWNERSHIP. Checked {} rows.",
                expected.size());
    }

    @Then("I verify that the customers are visible in the inScope view")
    public void iVerifyThatTheCustomersAreVisibleInTheInScopeView(DataTable customers) {
        if (customer1 == null || customer2 == null) {
            throw new AssertionError("customer1/customer2 are not set. Run the insert customer link step first.");
        }

        if (customers.height() < 2) {
            throw new AssertionError("Expected two rows with in-scope flags for customer1 and customer2.");
        }

        Function<String, Boolean> isCustomerPresentInInScopeView = customerId -> {
            String query = """
                    SELECT count(1) as customerCount
                    FROM V_CDD_CUSTOMER_INSCOPE
                    WHERE customer_id = '%s'
                    """.formatted(customerId);
            String result = DatabaseDataHandler.initDatabaseDataHandler()
                    .executeSelectStatementAndGetSpecificColumn(query, "customerCount");
            return Integer.parseInt(result) > 0;
        };

        boolean customer1ExpectedInScope = Boolean.parseBoolean(customers.cell(0, 0));
        boolean customer2ExpectedInScope = Boolean.parseBoolean(customers.cell(1, 0));

        boolean customer1ActualInScope = isCustomerPresentInInScopeView.apply(customer1);
        boolean customer2ActualInScope = isCustomerPresentInInScopeView.apply(customer2);

        if (customer1ExpectedInScope != customer1ActualInScope) {
            throw new AssertionError("Unexpected inScope visibility for customer1 %s. expected=%s, actual=%s"
                    .formatted(customer1, customer1ExpectedInScope, customer1ActualInScope));
        }

        if (customer2ExpectedInScope != customer2ActualInScope) {
            throw new AssertionError("Unexpected inScope visibility for customer2 %s. expected=%s, actual=%s"
                    .formatted(customer2, customer2ExpectedInScope, customer2ActualInScope));
        }

        logger.info("inScope verification passed for customer1={} (expected={}, actual={}), customer2={} " +
                    "(expected={}, actual={})",
                customer1, customer1ExpectedInScope, customer1ActualInScope,
                customer2, customer2ExpectedInScope, customer2ActualInScope);
    }

    @When("I insert a customer customer link with given type and percentage ownership")
    public void iInsertACustomerCustomerLinkWithGivenTypeAndPercentageOwnership(DataTable dataTable) {
        //      | customer1   | customer2   | linkType   | percentageOwnership   | toTimestamp   |
        List<String> cclRows = new ArrayList<>();
        List<String> customersToRescore = new ArrayList<>();

        dataTable.asMaps().forEach(row -> {
            customer1 = row.get("customer1");
            customer2 = row.get("customer2");
            String linkType = row.get("linkType");
            String percentageOwnership = row.get("percentageOwnership");
            String toTimestamp = row.get("toTimestamp");

            String fromTimestamp = "19000101000000";
            String ultimateBoFlag = "";
            String parentSourceUniqueId = "-1";
            String parentLinkType = "";
            String parentPercentageOwnership = "";

            String normalizedToTimestamp = (toTimestamp == null || toTimestamp.isBlank())
                    ? "99991231000000"
                    : toTimestamp;

            String cclRow = String.join("|",
                    customer1,
                    customer2,
                    linkType,
                    percentageOwnership,
                    ultimateBoFlag,
                    fromTimestamp,
                    normalizedToTimestamp,
                    parentSourceUniqueId,
                    parentLinkType,
                    parentPercentageOwnership
            );

            cclRows.add(cclRow);
            customersToRescore.add(customer2);

            logger.info("Prepared CCL IFS row for customer1={}, customer2={}, link_type={}, " +
                            "percentage_ownership={}, to_timestamp={}",
                    customer1, customer2, linkType, percentageOwnership, normalizedToTimestamp);
        });

        IfsBatchHandler ifsBatchHandler = new IfsBatchHandler();
        String cclFileName = "CUSTOMER_CUSTOMER_LINK_YYYYMMDD.txt";

        ifsBatchHandler
                .clean()
                .putArray(cclRows)
                .nameFile(cclFileName)
                .save();

        utils.batchIngest(ifsBatchHandler.getPath(cclFileName));

        customersToRescore.stream()
                .distinct()
                .forEach(customerId -> logger.info("Prepared customer2={} for rescore through batch ingestion", customerId));
    }

    @Then("I verify that the worst connected party risk contribution is propagated")
    public void iVerifyThatTheWorstConnectedPartyRiskContributionIsPropagated(DataTable dataTable) {
        if (customer1 == null || customer2 == null) {
            throw new AssertionError("customer1/customer2 are not set. Run the insert customer link step first.");
        }

        List<Map<String, String>> rows = dataTable.asMaps(String.class, String.class);
        if (rows.size() != 1) {
            throw new AssertionError("Expected exactly one propagation expectation row, but got " + rows.size());
        }

        Map<String, String> expected = rows.get(0);
        String expectedCheckName = expected.get("checkName");
        String expectedContribution = expected.get("expectedContribution");
        String expectedInfo = expected.get("expectedInfo");
        String propagationRequired = expected.get("propagationRequired");

        if (expectedCheckName == null || expectedCheckName.isBlank()) {
            throw new AssertionError("Missing required value: checkName");
        }
        if (expectedContribution == null || expectedContribution.isBlank()) {
            throw new AssertionError("Missing required value: expectedContribution");
        }
        if (expectedInfo == null || expectedInfo.isBlank()) {
            throw new AssertionError("Missing required value: expectedInfo");
        }
        String contributionQuery = """
                SELECT CONTRIB.CHECK_NAME AS CHECK_NAME,
                       CONTRIB.CONTRIBUTION AS CONTRIBUTION,
                       CONTRIB.INFO AS INFO
                FROM CDD_CUSTOMER_SCORE_CONTRIB CONTRIB
                LEFT JOIN CDD_CUSTOMER_SCORE SCORE ON CONTRIB.SCORE_ID = SCORE.ID
                WHERE CUSTOMER_ID = '%s'
                AND UPPER(CHECK_NAME) = UPPER('%s')
                """.formatted(customer2, expectedCheckName);

        boolean isPropagationRequired = propagationRequired == null || Boolean.parseBoolean(propagationRequired);
        String resolvedExpectedInfo = expectedInfo
                .replace("<customer1>", customer1)
                .replace("{customer1}", customer1);

        if (!isPropagationRequired) {
            logger.info("Starting negative propagation verification: customer1={}, customer2={}, checkName={}, forbiddenInfo={}",
                    customer1, customer2, expectedCheckName, resolvedExpectedInfo);
            logger.info("Negative propagation verification query: {}", contributionQuery);

            DatabaseDataHandler db = DatabaseDataHandler.initDatabaseDataHandler();
            String actualContribution = db.executeSelectStatementAndGetSpecificColumn(contributionQuery, "CONTRIBUTION");
            String actualCheckName = db.executeSelectStatementAndGetSpecificColumn(contributionQuery, "CHECK_NAME");
            String actualInfo = db.executeSelectStatementAndGetSpecificColumn(contributionQuery, "INFO");

            logger.info("Negative propagation read: checkName={}, contribution={}, info={}",
                    actualCheckName, actualContribution, actualInfo);

            if (actualContribution == null || actualContribution.isBlank()) {
                logger.info("Negative propagation condition satisfied: contributor is not present for customer2={}", customer2);
                return;
            }

            if (actualCheckName != null
                    && actualCheckName.equalsIgnoreCase(expectedCheckName)
                    && actualInfo != null
                    && actualInfo.contains(resolvedExpectedInfo)) {
                throw new AssertionError("Unexpected propagation detected for customer2=%s from customer1=%s. actualInfo=%s"
                        .formatted(customer2, customer1, actualInfo));
            }

            logger.info("Negative propagation condition satisfied: contributor present but without propagation from customer1 for customer2={}",
                    customer2);
            return;
        }

        long timeoutMillis = 60_000L;
        long intervalMillis = 5_000L;
        long start = System.currentTimeMillis();
        int attempt = 0;

        logger.info("Starting propagation verification: customer1={}, customer2={}, checkName={}, expectedContribution={}, expectedInfo={}",
                customer1, customer2, expectedCheckName, expectedContribution, resolvedExpectedInfo);
        logger.info("Propagation verification query: {}", contributionQuery);

        while (true) {
            attempt++;
            DatabaseDataHandler db = DatabaseDataHandler.initDatabaseDataHandler();
            String actualContribution = db.executeSelectStatementAndGetSpecificColumn(contributionQuery, "CONTRIBUTION");
            String actualCheckName = db.executeSelectStatementAndGetSpecificColumn(contributionQuery, "CHECK_NAME");
            String actualInfo = db.executeSelectStatementAndGetSpecificColumn(contributionQuery, "INFO");
            logger.info("Propagation poll #{}: checkName={}, contribution={}, info={}",
                    attempt, actualCheckName, actualContribution, actualInfo);

            if (actualContribution != null && !actualContribution.isBlank()) {
                if (actualCheckName == null || !actualCheckName.equalsIgnoreCase(expectedCheckName)) {
                    throw new AssertionError("Contribution for %s has unexpected check name. expected=%s, actual=%s"
                            .formatted(customer2, expectedCheckName, actualCheckName));
                }
                if (!actualContribution.contains(expectedContribution)) {
                    throw new AssertionError("Contribution for %s has unexpected value. expectedContains=%s, actual=%s"
                            .formatted(customer2, expectedContribution, actualContribution));
                }
                if (actualInfo == null || !actualInfo.trim().equals(resolvedExpectedInfo)) {
                    throw new AssertionError("Contribution info for %s has unexpected value. expected=%s, actual=%s"
                            .formatted(customer2, resolvedExpectedInfo, actualInfo));
                }

                logger.info("Contribution propagation verified for customer2={} with customer1={} and checkName={}",
                        customer2, customer1, expectedCheckName);
                return;
            }

            if (System.currentTimeMillis() - start > timeoutMillis) {
                logger.error("Propagation verification timed out after {} attempts for customer2={} and checkName={}",
                        attempt, customer2, expectedCheckName);
                throw new AssertionError("No contribution found for customer2=%s and checkName=%s within timeout. Last query=\"%s\""
                        .formatted(customer2, expectedCheckName, contributionQuery));
            }

            waits.waitForMilliseconds((int) intervalMillis);
        }
    }

    @Given("I stop odd processing")
    public void iStopOddProcessing() {
        oddProcessingSupport.updateCustomerProcessingIsRunningParam("false");
    }

    @Then("I start odd processing")
    public void iStartOddProcessing() {
        oddProcessingSupport.updateCustomerProcessingIsRunningParam("true");
    }

    @When("I verify the customers have expected risk level and score")
    public void iVerifyTheCustomersHaveExpectedRiskLevelAndScore(DataTable dataTable) {
        //      | customerId          | expectedRiskLevel | expectedRiskScore |
        //      | CUSTOMERPLACEHOLDER | Low               | 0                 |
        String queryTemplate = """
                SELECT cd.CALCULATED_RISK_LEVEL, cd.CALCULATED_SCORE
                FROM customer_dynamic cd
                WHERE cd.CUSTOMER_ID = '%s'
                """;
        dataTable.asMaps().forEach(row -> {
            String customerId = row.get("customerId");
            String expectedRiskLevel = row.get("expectedRiskLevel");
            String expectedRiskScore = row.get("expectedRiskScore");

            try (ResultSet resultSet =
                         DatabaseDataHandler.initDatabaseDataHandler().executeQueryAndGetResultSet(queryTemplate.formatted(customerId))) {

                if (resultSet == null || !resultSet.next()) {
                    throw new AssertionError("No data found for customer_id=%s".formatted(customerId));
                }
                String actualRiskLevel = resultSet.getString("CALCULATED_RISK_LEVEL");
                String actualRiskScore = resultSet.getString("CALCULATED_SCORE");

                if (!expectedRiskLevel.equals(actualRiskLevel) || !expectedRiskScore.equals(actualRiskScore)) {
                    throw new AssertionError(("For customer_id=%s, expected (risk_level=%s, risk_score=%s) but got " +
                                              "(risk_level=%s, risk_score=%s)")
                            .formatted(customerId, expectedRiskLevel, expectedRiskScore, actualRiskLevel,
                                    actualRiskScore));
                } else {
                    logger.info("Customer {} has expected risk level {} and risk score {}",
                            customerId, expectedRiskLevel, expectedRiskScore);
                }
            } catch (Exception e) {
                throw new AssertionError("Failed while verifying risk level and score for customer_id=%s".formatted(customerId), e);
            }
        });
    }

    @When("I wait for the scoring to finish")
    public void iWaitForTheScoringToFinish() {
        String query = """
                SELECT COUNT(1) AS PENDING_CUSTOMERS
                FROM V_CDD_CUSTOMER_INSCOPE
                """;
        int result = Integer.parseInt(DatabaseDataHandler.initDatabaseDataHandler()
                .executeSelectStatementAndGetSpecificColumn(query, "PENDING_CUSTOMERS"));
        for (int i = 0; i < 100; i++) { // wait up to 10 minutes, checking every 6 seconds
            if (result == 0) {
                logger.info("No pending customers in V_CDD_CUSTOMER_INSCOPE. Assuming scoring is finished.");
                break;
            }
            logger.info("{} pending customers in V_CDD_CUSTOMER_INSCOPE. Waiting for scoring to finish... ({} / 60)",
                    result, i + 1);
            try {
                Thread.sleep(6000); // wait for 6 seconds before checking again
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
                throw new AssertionError("Thread was interrupted while waiting for scoring to finish", e);
            }
            result = Integer.parseInt(DatabaseDataHandler.initDatabaseDataHandler()
                    .executeSelectStatementAndGetSpecificColumn(query, "PENDING_CUSTOMERS"));
        }
    }

    @When("I update next review date to past for customer {string}")
    public void iUpdateNextReviewDateToPastForCustomer(String customerId) {
        String query = """
                UPDATE CUSTOMER_DYNAMIC
                SET REVIEW_DUE_TIMESTAMP = CURRENT_TIMESTAMP - INTERVAL '1' DAY
                WHERE CUSTOMER_ID = '%s'
                """.formatted(customerId);
        DatabaseDataHandler.initDatabaseDataHandler().executeUpdateStatementAndCommit(query);
        logger.info("Updated REVIEW_DUE_TIMESTAMP to yesterday for customer {}", customerId);
    }

    @Then("customer {string} has NRD based on risk level {string}")
    public void customerHasNrdBasedOnRiskLevel(String customerId, String riskLevelName) {
        iVerifyCustomerHasNrdDaysFromNow(customerId, getReviewDaysForRiskLevel(riskLevelName));
    }

    @Then("customer {string} has NRD {int} days from now")
    public void iVerifyCustomerHasNrdDaysFromNow(String customerId, int expectedDays) {
        String query = """
                SELECT TRUNC(REVIEW_DUE_TIMESTAMP) - TRUNC(CURRENT_TIMESTAMP) AS DAYS_TO_REVIEW
                FROM CUSTOMER_DYNAMIC
                WHERE CUSTOMER_ID = '%s'
                """.formatted(customerId);

        String rawDays = DatabaseDataHandler.initDatabaseDataHandler()
                .executeSelectStatementAndGetSpecificColumn(query, "DAYS_TO_REVIEW");

        int actualDays = (int) Math.round(Double.parseDouble(rawDays));
        if (actualDays != expectedDays) {
            throw new AssertionError("Unexpected NRD for customer %s: expected %d days from now, but got %d days"
                    .formatted(customerId, expectedDays, actualDays));
        }

        logger.info("Customer {} has REVIEW_DUE_TIMESTAMP at {} days from now as expected", customerId, expectedDays);
    }

    @Then("I verify the to be reviewed flag column is present in customer_dynamic")
    public void iVerifyTheToBeReviewedFlagColumnIsPresentInCustomerDynamic() {
        String query = """
                SELECT COUNT(1) AS COLUMN_COUNT
                FROM ALL_TAB_COLUMNS
                WHERE TABLE_NAME = 'CUSTOMER_DYNAMIC'
                AND COLUMN_NAME = 'TO_BE_REVIEWED_FLAG'
                """;
        int count = Integer.parseInt(DatabaseDataHandler.initDatabaseDataHandler()
                .executeSelectStatementAndGetSpecificColumn(query, "COLUMN_COUNT"));
        if (count == 0) {
            throw new AssertionError("Column TO_BE_REVIEWED_FLAG was not found in CUSTOMER_DYNAMIC table");
        }
        logger.info("Column TO_BE_REVIEWED_FLAG is present in CUSTOMER_DYNAMIC table");
    }

    @Then("I verify the column {string} exists as a timestamp in table {string}")
    public void iVerifyTheColumnExistsAsATimestampInTable(String columnName, String tableName) {
        String normalizedColumnName = columnName.trim().toUpperCase(Locale.ROOT);
        String normalizedTableName = tableName.trim().toUpperCase(Locale.ROOT);

        if (!normalizedColumnName.matches("[A-Z0-9_]+") || !normalizedTableName.matches("[A-Z0-9_]+")) {
            throw new AssertionError("Only simple Oracle identifiers are supported for table/column verification. "
                                     + "Received table='%s', column='%s'"
                    .formatted(tableName, columnName));
        }

        String query = """
                SELECT COUNT(1) AS COLUMN_COUNT
                FROM ALL_TAB_COLUMNS
                WHERE TABLE_NAME = '%s'
                AND COLUMN_NAME = '%s'
                AND DATA_TYPE = 'TIMESTAMP'
                """.formatted(normalizedTableName, normalizedColumnName);

        int count = Integer.parseInt(DatabaseDataHandler.initDatabaseDataHandler()
                .executeSelectStatementAndGetSpecificColumn(query, "COLUMN_COUNT"));

        if (count == 0) {
            throw new AssertionError("Column %s was not found as TIMESTAMP in table %s"
                    .formatted(normalizedColumnName, normalizedTableName));
        }

        logger.info("Column {} exists as TIMESTAMP in table {}", normalizedColumnName, normalizedTableName);
    }

    @Then("I verify the column {string} does not exist in table {string}")
    public void iVerifyTheColumnDoesNotExistInTable(String columnName, String tableName) {
        String normalizedColumnName = columnName.trim().toUpperCase(Locale.ROOT);
        String normalizedTableName = tableName.trim().toUpperCase(Locale.ROOT);

        if (!normalizedColumnName.matches("[A-Z0-9_]+") || !normalizedTableName.matches("[A-Z0-9_]+")) {
            throw new AssertionError("Only simple Oracle identifiers are supported for table/column verification. "
                                     + "Received table='%s', column='%s'"
                    .formatted(tableName, columnName));
        }

        String query = """
                SELECT COUNT(1) AS COLUMN_COUNT
                FROM ALL_TAB_COLUMNS
                WHERE TABLE_NAME = '%s'
                AND COLUMN_NAME = '%s'
                """.formatted(normalizedTableName, normalizedColumnName);

        int count = Integer.parseInt(DatabaseDataHandler.initDatabaseDataHandler()
                .executeSelectStatementAndGetSpecificColumn(query, "COLUMN_COUNT"));

        if (count > 0) {
            throw new AssertionError("Column %s unexpectedly exists in table %s"
                    .formatted(normalizedColumnName, normalizedTableName));
        }

        logger.info("Column {} does not exist in table {} as expected", normalizedColumnName, normalizedTableName);
    }

    @Then("I verify the column {string} exists in table {string}")
    public void iVerifyTheColumnExistsInTable(String columnName, String tableName) {
        String normalizedColumnName = columnName.trim().toUpperCase(Locale.ROOT);
        String normalizedTableName = tableName.trim().toUpperCase(Locale.ROOT);

        if (!normalizedColumnName.matches("[A-Z0-9_]+") || !normalizedTableName.matches("[A-Z0-9_]+")) {
            throw new AssertionError("Only simple Oracle identifiers are supported for table/column verification. "
                                     + "Received table='%s', column='%s'"
                    .formatted(tableName, columnName));
        }

        String query = """
                SELECT COUNT(1) AS COLUMN_COUNT
                FROM ALL_TAB_COLUMNS
                WHERE TABLE_NAME = '%s'
                AND COLUMN_NAME = '%s'
                """.formatted(normalizedTableName, normalizedColumnName);

        int count = Integer.parseInt(DatabaseDataHandler.initDatabaseDataHandler()
                .executeSelectStatementAndGetSpecificColumn(query, "COLUMN_COUNT"));

        if (count == 0) {
            throw new AssertionError("Column %s was not found in table %s"
                    .formatted(normalizedColumnName, normalizedTableName));
        }

        logger.info("Column {} exists in table {}", normalizedColumnName, normalizedTableName);
    }

    @Then("I verify the to be reviewed flag is {string} for customer {string}")
    public void iVerifyTheToBeReviewedFlagIsForCustomer(String expectedFlag, String customerId) {
        String query = """
                SELECT TO_BE_REVIEWED_FLAG
                FROM CUSTOMER_DYNAMIC
                WHERE CUSTOMER_ID = '%s'
                """.formatted(customerId);
        String actualFlag = DatabaseDataHandler.initDatabaseDataHandler()
                .executeSelectStatementAndGetSpecificColumn(query, "TO_BE_REVIEWED_FLAG");
        if (!expectedFlag.equals(actualFlag)) {
            throw new AssertionError(
                    "TO_BE_REVIEWED_FLAG for customer %s: expected '%s' but was '%s'"
                            .formatted(customerId, expectedFlag, actualFlag));
        }
        logger.info("Customer {} has TO_BE_REVIEWED_FLAG = '{}' as expected", customerId, actualFlag);
    }

    @Given("I set the to be reviewed flag to {string} for customer {string}")
    public void iSetTheToBeReviewedFlagToForCustomer(String flag, String customerId) {
        String query = """
                UPDATE CUSTOMER_DYNAMIC
                SET TO_BE_REVIEWED_FLAG = '%s'
                WHERE CUSTOMER_ID = '%s'
                """.formatted(flag, customerId);
        DatabaseDataHandler.initDatabaseDataHandler().executeUpdateStatementAndCommit(query);
        logger.info("Set TO_BE_REVIEWED_FLAG = '{}' for customer {}", flag, customerId);
    }

    @When("I close the active CDD alert for customer {string}")
    public void iCloseTheActiveCDDAlertForCustomer(String customerId) {
        String query = """
                UPDATE ALERT_HEADER
                SET WW_STATUS_ACTIVE_FLAG = 'N',
                    WW_STATUS_CODE = (
                        SELECT CODE FROM WORKFLOW_STATUSES
                        WHERE CODE LIKE 'S_CDD%%CLOSE%%'
                        AND DELETED = 'N'
                        AND ROWNUM = 1
                    ),
                    WW_STATUS_ID = (
                        SELECT ID FROM WORKFLOW_STATUSES
                        WHERE CODE LIKE 'S_CDD%%CLOSE%%'
                        AND DELETED = 'N'
                        AND ROWNUM = 1
                    )
                WHERE CUSTOMER_ID = '%s'
                AND WW_DOMAIN_CODE = 'CDD'
                AND WW_STATUS_ACTIVE_FLAG = 'Y'
                """.formatted(customerId);
        DatabaseDataHandler.initDatabaseDataHandler().executeUpdateStatementAndCommit(query);
        logger.info("Closed active CDD alert(s) for customer {}", customerId);
    }

    @When("I link customer {string} to mandate {string} with CCS role {string}")
    public void iLinkCustomerToMandateWithCCSRole(String customerId, String mandateId, String roleType) {
        String insertQuery = """
                INSERT INTO CUSTOMER_CUSTOMER_LINK (CUSTOMER1_ID, CUSTOMER2_ID, LINK_TYPE)
                VALUES ('%s', '%s', '%s')
                """.formatted(customerId, mandateId, roleType);
        DatabaseDataHandler.initDatabaseDataHandler().executeUpdateStatementAndCommit(insertQuery);
        logger.info("Linked customer {} to mandate {} with role {}", customerId, mandateId, roleType);
    }

    @Then("I verify the CDD workflow is blocked for customer {string} linked to mandate {string}")
    public void iVerifyTheCDDWorkflowIsBlockedForCustomerLinkedToMandate(String realCustomerId, String mandateId) {
        String query = """
                SELECT COUNT(1) AS BLOCKED_COUNT
                FROM CUSTOMER_CUSTOMER_LINK ccl
                JOIN CUSTOMER_DYNAMIC cd ON ccl.CUSTOMER2_ID = cd.CUSTOMER_ID
                WHERE ccl.CUSTOMER1_ID = '%s'
                AND ccl.CUSTOMER2_ID = '%s'
                AND cd.TO_BE_REVIEWED_FLAG = 'Y'
                """.formatted(realCustomerId, mandateId);
        int blockedCount = Integer.parseInt(DatabaseDataHandler.initDatabaseDataHandler()
                .executeSelectStatementAndGetSpecificColumn(query, "BLOCKED_COUNT"));
        if (blockedCount == 0) {
            throw new AssertionError(
                    "CDD workflow block condition not met: customer '%s' has no links to mandate '%s' with TO_BE_REVIEWED_FLAG = 'Y'"
                            .formatted(realCustomerId, mandateId));
        }
        logger.info("CDD workflow is correctly blocked for customer {} linked to mandate {} with TO_BE_REVIEWED_FLAG = 'Y'",
                realCustomerId, mandateId);
    }

    @When("I wait for the batch job {string} to run")
    public void iWaitForTheBatchJobToRun(String batchJobName) {
        String timestamp = CommonDataHolder.getInstance().getCurrentTimestmap();
        String query = """
                SELECT COUNT(1) AS COMPLETED_BATCHES
                FROM ACQ_BATCH_PROCESS abp
                WHERE abp.created_timestamp > TIMESTAMP '%s'
                AND abp.name = '%s'
                AND abp.completed_timestamp IS NOT NULL
                """.formatted(timestamp, batchJobName);
        int result = Integer.parseInt(DatabaseDataHandler.initDatabaseDataHandler()
                .executeSelectStatementAndGetSpecificColumn(query, "COMPLETED_BATCHES"));
        for (int i = 0; i < 100; i++) { // wait up to 10 minutes, checking every 6 seconds
            if (result > 0) {
                logger.info("Batch job '{}' completed successfully.", batchJobName);
                return;
            }
            logger.info("Batch job '{}' not yet completed. Waiting... ({} / 100)", batchJobName, i + 1);
            try {
                Thread.sleep(6000);
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
                throw new AssertionError("Thread was interrupted while waiting for batch job '%s' to run".formatted(batchJobName), e);
            }
            result = Integer.parseInt(DatabaseDataHandler.initDatabaseDataHandler()
                    .executeSelectStatementAndGetSpecificColumn(query, "COMPLETED_BATCHES"));
        }
        throw new AssertionError("Batch job '%s' did not complete within the expected time.".formatted(batchJobName));
    }

    @Then("I verify the customers have expected risk levels")
    public void iVerifyTheCustomersHaveExpectedRiskLevels(DataTable dataTable) {
        //      | customerId          | expectedRiskLevel |
        //      | CUSTOMERPLACEHOLDER | Low               |
        String queryTemplate = """
                SELECT cd.CALCULATED_RISK_LEVEL
                FROM customer_dynamic cd
                WHERE cd.CUSTOMER_ID = '%s'
                """;
        dataTable.asMaps().forEach(row -> {
            String customerId = row.get("customerId");
            String expectedRiskLevel = row.get("expectedRiskLevel");
            try (ResultSet resultSet =
                         DatabaseDataHandler.initDatabaseDataHandler().executeQueryAndGetResultSet(queryTemplate.formatted(customerId))) {
                if (resultSet == null || !resultSet.next()) {
                    throw new AssertionError("No data found for customer_id=%s".formatted(customerId));
                }
                String actualRiskLevel = resultSet.getString("CALCULATED_RISK_LEVEL");

                if (!expectedRiskLevel.equals(actualRiskLevel)) {
                    throw new AssertionError(("For customer_id=%s, expected risk_level=%s but got risk_level=%s")
                            .formatted(customerId, expectedRiskLevel, actualRiskLevel));
                } else {
                    logger.info("Customer {} has expected risk level {}",
                            customerId, expectedRiskLevel);
                }
            } catch (Exception e) {
                throw new AssertionError("Failed while verifying risk level for customer_id=%s".formatted(customerId)
                        , e);
            }
        });
    }

    @When("I that the customer {string} has NRD set to {string} days from today based on their risk level")
    public void iThatTheCustomerHasNRDSetToDaysFromTodayBasedOnTheirRiskLevel(String customerId, String expectedDays) {
        iVerifyCustomerHasNrdDaysFromNow(customerId, Integer.parseInt(expectedDays));
    }

    @Given("I update the customer with ID {string} to have NRD set to {string} days from today")
    public void iUpdateTheCustomerWithIdToHaveNrdSetToDaysFromToday(String customerId, String daysFromToday) {
        int days = Integer.parseInt(daysFromToday);
        String query = """
                UPDATE CUSTOMER_DYNAMIC
                SET REVIEW_DUE_TIMESTAMP = CURRENT_TIMESTAMP + INTERVAL '%d' DAY
                WHERE CUSTOMER_ID = '%s'
                """.formatted(days, customerId);
        DatabaseDataHandler.initDatabaseDataHandler().executeUpdateStatementAndCommit(query);
        logger.info("Updated REVIEW_DUE_TIMESTAMP to {} days from today for customer {}", days, customerId);
    }

    @Given("I fetch and store active alert identifier for the customer {string}")
    public void iFetchAndStoreActiveAlertIdentifierForTheCustomer(String customerId) {
        String query = """
                SELECT ALERT_IDENTIFIER
                FROM ALERT_HEADER
                WHERE CUSTOMER_ID = '%s'
                AND WW_DOMAIN_CODE = 'CDD'
                AND WW_STATUS_ACTIVE_FLAG = 'Y'
                ORDER BY ALERT_ID DESC
                FETCH FIRST 1 ROW ONLY
                """.formatted(customerId);
        String alertIdentifier = DatabaseDataHandler.initDatabaseDataHandler()
                .executeSelectStatementAndGetSpecificColumn(query, "ALERT_IDENTIFIER");
        if (alertIdentifier == null || alertIdentifier.equals("0")) {
            throw new AssertionError("No active CDD alert found for customer '%s'".formatted(customerId));
        }
        CommonDataHolder.getInstance().setCurrentAlertId(alertIdentifier);
        logger.info("Fetched and stored active CDD alert identifier '{}' for customer {}", alertIdentifier, customerId);
    }

    @When("The customer {string} has open alert in {word}")
    public void theCustomerHasOpenAlertInDomain(String customerId, String domainCode) {
        String normalizedDomainCode = normalizeAndValidateDomainCode(domainCode);
        int openAlertCount = getOpenAlertCountByDomain(customerId, normalizedDomainCode);
        if (openAlertCount == 0) {
            throw new AssertionError("Expected at least one open %s alert for customer '%s', but found none."
                    .formatted(normalizedDomainCode, customerId));
        }
        logger.info("Customer {} has {} open {} alert(s) as expected.", customerId, openAlertCount, normalizedDomainCode);
    }

    @When("The customer {string} has no alerts in {word}")
    @When("The customer {string} has no open alert in {word}")
    public void theCustomerHasNoAlertsInDomain(String customerId, String domainCode) {
        String normalizedDomainCode = normalizeAndValidateDomainCode(domainCode);
        int openAlertCount = getOpenAlertCountByDomain(customerId, normalizedDomainCode);
        if (openAlertCount > 0) {
            throw new AssertionError("Expected no open %s alerts for customer '%s', but found %d."
                    .formatted(normalizedDomainCode, customerId, openAlertCount));
        }
        logger.info("Customer {} has no open {} alerts as expected.", customerId, normalizedDomainCode);
    }

    private int getOpenAlertCountByDomain(String customerId, String domainCode) {
        String query = """
                SELECT COUNT(1) AS OPEN_ALERT_COUNT
                FROM ALERT_HEADER
                WHERE CUSTOMER_ID = '%s'
                AND WW_DOMAIN_CODE = '%s'
                AND WW_STATUS_ACTIVE_FLAG = 'Y'
                """.formatted(customerId, domainCode);
        return Integer.parseInt(DatabaseDataHandler.initDatabaseDataHandler()
                .executeSelectStatementAndGetSpecificColumn(query, "OPEN_ALERT_COUNT"));
    }

    private String normalizeAndValidateDomainCode(String domainCode) {
        String normalizedDomainCode = domainCode == null ? "" : domainCode.trim().toUpperCase();
        if (!normalizedDomainCode.matches("[A-Z_]{2,20}")) {
            throw new AssertionError("Invalid domain code '%s'. Expected an uppercase code like CDD, ODD, or CDD_TL."
                    .formatted(domainCode));
        }
        return normalizedDomainCode;
    }
}
