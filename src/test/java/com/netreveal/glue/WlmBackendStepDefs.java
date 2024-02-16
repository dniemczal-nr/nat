package com.netreveal.glue;

import com.netreveal.support.CommonDataHolder;
import com.netreveal.support.DatabaseDataHandler;
import com.netreveal.support.Waits;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import static org.assertj.core.api.Assertions.assertThat;

public final class WlmBackendStepDefs {
    private final CommonDataHolder commonDataHolder = CommonDataHolder.getInstance();
    private final Waits waits = new Waits();
    private final Logger logger = LogManager.getLogger(this);
    private DatabaseDataHandler databaseDataHandler;

    @When("^I fetch the number of reasons for \"(.*)\" and \"(.*)\" and store it$")
    public void iFetchTheNumberOfReasonsForAndAndStoreIt(String customer, String reasonGroup) {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        String query = """
                select count(1) as reasons from alert_reasons
                where reason_entity_id = '%s'
                and UPPER(reason_group) = '%s'""".formatted(customer, reasonGroup);
        commonDataHolder.setNumberOfMatchingReasons(Integer.parseInt(
                databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, "reasons")));

    }

    @Then("^I assert that the number of reasons stored is higher or equal \"(.*)\"$")
    public void iAssertThatTheNumberOfReasonsStoredIsHigherThan(String expected) {
        assertThat(commonDataHolder.getNumberOfMatchingReasons()).isGreaterThanOrEqualTo(Integer.parseInt(expected));
    }

    @Then("^I assert that the number of reasons stored is equal zero$")
    public void iAssertThatTheNumberOfReasonsStoredIsEqualZero() {
        assertThat(commonDataHolder.getNumberOfMatchingReasons()).isEqualTo(0);
    }


    @When("^I wait to have \"(.*)\" imported within last two hours for \"(.*)\" seconds at maximum$")
    public void iWaitToHaveImportedWithinLastTwoHoursForSecondsAtMaximum(String listName, String waitFor) throws Exception {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        String query = """
                select
                case when count(1) <> '0' then 'True' else 'False' end as IS_IMPORTED
                from list_definition
                where list_definition_name = '%s'
                and import_start_timestamp > current_timestamp - 0.15
                and import_completed_timestamp > import_start_timestamp
                """.formatted(listName);
        boolean isImported = Boolean.parseBoolean(databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, "IS_IMPORTED"));
        for (int i = 0; i < Integer.parseInt(waitFor) && !isImported; i += 30) {
            waits.waitForSeconds("30");
            isImported = Boolean.parseBoolean(databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, "IS_IMPORTED"));
        }
        if (isImported) {
            logger.info("The list %s has been imported. Continuing test...".formatted(listName));
        } else {
            logger.error("The list %s has not been imported. Failing the test...");
            throw new Exception("""
                    The list has not been imported lately. Please check the content of LIST_DEFINITION table
                    Any errors raised should be visible there.
                    Also refer to batch application.log
                    The list should have been loaded through [batch]/conf/wlm/listImport subdirectories
                    """);
        }
    }

    @Then("^I assert that \"(.*)\" has correct import state$")
    public void iAssertThatHasCorrectImportState(String listName) {
        final String desiredState = "-5";
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        String query = """
                select import_state
                from list_definition
                where list_definition_name = '%s'
                """.formatted(listName);
        String actualState = databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, "IMPORT_STATE");
        assertThat(actualState).isEqualToIgnoringCase(desiredState);
    }

    @Then("^I assert that \"(.*)\" has more than one record imported$")
    public void iAssertThatHasMoreThanOneRecordImported(String listName) {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        String query = """
                select file_record_count
                from list_definition
                where list_definition_name = '%s'
                """.formatted(listName);
        int records = Integer.parseInt(
                databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, "FILE_RECORD_COUNT"));
        assertThat(records).isGreaterThan(0);
    }
}
