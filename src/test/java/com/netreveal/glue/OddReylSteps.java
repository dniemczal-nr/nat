package com.netreveal.glue;

import com.netreveal.support.DatabaseDataHandler;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.When;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

public class OddReylSteps {
    private final Logger logger = LogManager.getLogger(this);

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

    @When("I verify that customers with category {string}, status {string} are not scored")
    public void iVerifyThatCustomersWithCategoryStatusAreNotScored(String category, String status) {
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
        if (customerScoredCount > 0) {
            throw new AssertionError("%d customers with category %s and status %s are scored".formatted(customerNotScoredCount, category, status));
        } else {
            logger.info("%d customers with category %s and status %s are not scored as they shouldn't".formatted(customerScoredCount,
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
}
