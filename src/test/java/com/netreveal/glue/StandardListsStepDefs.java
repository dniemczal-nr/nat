package com.netreveal.glue;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.support.TestDataHandler;
import com.netreveal.support.Utils;
import io.cucumber.java.en.When;
import java.util.List;
import java.util.Map;
import static com.google.common.truth.Truth.assertThat;

public class StandardListsStepDefs extends BasePage<StandardListsStepDefs> {
    DatabaseStepDefs dbStepDefs;
    TestDataHandler testDataHandler;
    public Utils utils;

    public StandardListsStepDefs(Utils utils, DatabaseStepDefs dbStepDefs) {
        this.utils = utils;
        this.dbStepDefs = dbStepDefs;
    }

    /**
     * This method uses map as parameter. It compares to lists divided by column - from file and from database.
     * See exemplary usage under feature file for DNBPLATMIG-5397
     *
     * Column names for a map:
     * FILENAME - place your file in TestFiles/Watchlist (check location under variable listDir in
     * environment.properties)
     * DB COLUMN NAME - column name from db. We do not use *, because we want to receive one column e.g. EFRAUD_ID
     * DB TABLE NAME - table name from db, used after FROM keyword
     * DB CONDITION - condition for records, after WHERE keyword
     * DELIMITER - delimiter, which is used in the file e.g. for eFraud files it will be 'tab', so we use value \t
     * COLUMN NAMES - if we have column names provided in our file, we put value '{}'. Otherwise, we enter column names
     * with respect of the given delimiter
     * FILE COLUMN NAME - column name from file, which we want to use for comparing
     * @throws Throwable exception
     */
    @When("^I assert that watchlist file was loaded correctly using following parameters$")
    public void iAssertThatWatchlistFileWasLoadedCorrectlyUsingFollowingParameters(List<Map<String, String>> valueList)
            throws Throwable {
        testDataHandler = TestDataHandler.getInstance();
        for (Map<String, String> valueRow : valueList) {
            final Map<String, List<String>> standardListMap = testDataHandler
                    .readStandardListFileAndNormalizeItToMap(valueRow.get("FILENAME"), valueRow.get("DELIMITER"),
                    valueRow.get("COLUMN NAMES"));
            List<String> dbRecords = dbStepDefs.iSelectValueFromWhere(valueRow.get("DB COLUMN NAME"),
                    valueRow.get("DB TABLE NAME"), valueRow.get("DB CONDITION"));
            assertThat(dbRecords.equals(standardListMap.get(valueRow.get("FILE COLUMN NAME")))).isTrue();
        }
    }
}
