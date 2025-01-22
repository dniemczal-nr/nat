package com.netreveal.glue;

import com.netreveal.support.*;
import com.netreveal.support.helperRecords.Orgunit;
import com.netreveal.support.pages.AlertCheckEntry;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.io.File;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

import static com.google.common.truth.Truth.assertThat;
import static com.google.common.truth.Truth.assertWithMessage;

public class DatabaseStepDefs {
    private final Logger logger = LogManager.getLogger(this);
    private ScenarioDataContainer scenarioDataContainer;
    private DatabaseDataHandler databaseDataHandler;
    private TestDataHandler testDataHandler;

    @Given("I get and store NetReveal users data from DB")
    public void iGetAndStoreNetRevealUsersDataFromDb() {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        databaseDataHandler.storeAllUsersData();
    }

    @Then("I assert that there are new detections present")
    public void iAssertThatThereAreNewDetectionsPresent() {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        int numberOfNewDetections = databaseDataHandler.getNumberOfNewDetections();
        System.out.println("Number of new detections: " + numberOfNewDetections);
        assertThat(numberOfNewDetections).isAtLeast(1);
    }

    @Given("I get and store example WLM alerts from DB")
    public void iGetAndStoreExampleWlmAlertsFromDb() {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        databaseDataHandler.storeExampleWlmAlertsData();
    }

    @When("I search in DB and store an AlertCheckEntry Id that meets the following conditions:")
    public void iSearchInDbAndStoreAlertsThatMeetsTheFollowingConditions(DataTable dataTable) {
        List<Map<String, String>> listOfConditionMaps = dataTable.asMaps(String.class, String.class);
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        databaseDataHandler.getAndStoreWlmAlertIdThatMeetsConditions(listOfConditionMaps);
    }

    @Then("I verify data in DB for generated Batch alerts and store results")
    public void iVerifyDataInDbForGeneratedBatchAlertsAndStoreResults()
            throws Exception {
        String fileName = scenarioDataContainer.getValue("rememberedFileName");
        LinkedHashMap<String, String> result = testDataHandler.verifyDbDataOfAllGeneratedBatchAlerts(fileName);
        scenarioDataContainer.putMapInMapContainer("batchAlertsVerificationResult", result);
    }

    @Then("I merge expected results from file {string} with alert entries data from DB by SubjectId and save it"
            + " in new file to analyze")
    public void iMergeExpectedResultsFromFileWithAlertEntriesFromDbBySubjectIdAndSaveItToAnalyze() {
        List<AlertCheckEntry> alertCheckEntries = scenarioDataContainer.getAlertCheckEntries();

    }

    @Then("I verify new data in DB for generated Batch alerts and store results")
    public void iVerifyNewDataInDbForGeneratedBatchAlertsAndStoreResults()
            throws Exception {
        String fileName = scenarioDataContainer.getValue("rememberedFileName");
        LinkedHashMap<String, String> result = testDataHandler.verifyDbDataOfAllGeneratedBatchAlerts(fileName);
        scenarioDataContainer.putMapInMapContainer("batchAlertsVerificationResult", result);
    }

    @When("I get from DB and store list of alerts that have just been generated from RT messages")
    public void iGetFromDbAndStoreListOfAlertsThatHaveJustBeenGeneratedFromRtMessages() {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        testDataHandler = new TestDataHandler();
        testDataHandler.getAndStoreListOfAtTransactionGroupIdsFromResponseInfo();
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        databaseDataHandler.getFromDbAndStoreAlertsFromAtTransactionGroupIdList(
                scenarioDataContainer.getList("atTransactionGroupIdList"));
    }

    @When("I get from DB and store list of alerts that have been generated on date of last QA build"
            + " from CUSTOMERS file {string}")
    public void iGetFromDbAndStoreListOfAlertsThatHaveBeenGeneratedOnFromCustomersFile() {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        testDataHandler = new TestDataHandler();
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        String dateOfLastQaBuild = scenarioDataContainer.getValue("dateOfLastQaBuild");
        databaseDataHandler.getFromDbAndStoreAlertsDataGeneratedInBatchProcessOnDateSpecified(
                testDataHandler.getListOfCustomerIdsFromCustomerFile(), dateOfLastQaBuild);
    }

    @When("I get and store the date of the last QA build from the DB")
    public void iGetFromDbAndStoreTheDateOfTheLastQaBuildFromDb() {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        String date = databaseDataHandler.getDateOfLastQaBuild().substring(0, 10);
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        scenarioDataContainer.putValue("dateOfLastQaBuild", date);
    }

    @Then("I assert that data for generated Batch alertCheckEntry in DB is consistent with values below:")
    public void iAssertThatDataForGeneratedBatchAlertInDbIsConsistentWithValuesBelow(DataTable dataTable) {
        List<Map<String, String>> listOfValuesMaps = dataTable.asMaps(String.class, String.class);
        testDataHandler = new TestDataHandler();
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        assertThat(testDataHandler.isExpectedAlertDataAndDataFromDbConsistent(listOfValuesMaps)).isTrue();
    }

    @Given("I check the number of full screening signals today and store it")
    public void iCheckTheNumberOfFullScreeningSignalsTodayAndStoreIt() {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        String signals = databaseDataHandler.executeSelectStatementAndGetSpecificColumnFirstValue("""
                select count(1) as SIGNALS from calendar_signal
                where signal_group_name = 'WLM Full'
                and orgunit_code = 'SHARED'
                and business_day = (
                    select to_char(current_timestamp,'yyyymmdd') from dual
                )""", "SIGNALS");
        CommonDataHolder.getInstance().setNumberOfSignals(Integer.parseInt(signals));
        System.out.println("SIGNALS_INITIALLY: " + signals);
    }

    @Given("I check the number of delta screening signals from last 12 hours and store it")
    public void iCheckTheNumberOfDeltaScreeningSignalsFromLast12HoursAndStoreIt() {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        String signals = databaseDataHandler.executeSelectStatementAndGetSpecificColumnFirstValue(
                """
                        select count(1) as SIGNALS from calendar_signal
                        where signal_group_name = 'WLM Delta'
                        and update_timestamp > current_timestamp - 0.5""", "SIGNALS");
        CommonDataHolder.getInstance().setNumberOfSignals(Integer.parseInt(signals));
        System.out.println("SIGNALS_INITIALLY: " + signals);
    }

    @Then("^I wait to have increased number of deleted full screening signals than stored for \"([^\"]*)\" seconds$")
    public void iWaitToHaveIncreasedNumberOfDeletedFullScreeningSignalsThanStoredForSeconds(String sSeconds) throws Exception {
        Waits waits = new Waits();
        int seconds = Integer.parseInt(sSeconds);
        String query = """
                select count(1) as SIGNALS from calendar_signal
                where signal_group_name = 'WLM Full'
                and orgunit_code = 'SHARED'
                and business_day = (
                    select to_char(current_timestamp,'yyyymmdd') from dual
                )
                and deleted = 'Y'""";
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        final int previousSignals = CommonDataHolder.getInstance().getNumberOfSignals();
        int signals = Integer.parseInt(databaseDataHandler.executeSelectStatementAndGetSpecificColumnFirstValue(query, "SIGNALS"));
        boolean isFinished = signals > previousSignals;
        for (int i = 0; i < seconds && !isFinished; i += 30) {
            waits.waitForSeconds("30");
            signals = Integer.parseInt(databaseDataHandler.executeSelectStatementAndGetSpecificColumnFirstValue(query, "SIGNALS"));
            isFinished = signals > previousSignals;
        }
        if (isFinished) {
            logger.info("The WLM full signal has been deleted.");
        } else {
            logger.warn("The WLM full signal has not been deleted, or something went wrong. Marking the feature as failed");
            throw new Exception("Number of delted WLM calendar signals has not increased.");
        }
    }

    @Then("^I wait to have number of deleted delta signals increased by \"([^\"]*)\" than stored for \"([^\"]*)\" seconds$")
    public void iWaitToHaveIncreasedNumberOfDeletedDeltaScreeningSignalsThanStoredForSeconds(String numberOfSignals, String sSeconds) throws Exception {
        Waits waits = new Waits();
        int seconds = Integer.parseInt(sSeconds);
        String query = """
                select count(1) as SIGNALS from calendar_signal
                where signal_group_name = 'WLM Delta'
                and update_timestamp > current_timestamp - 0.5
                and deleted = 'Y'""";
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        final int previousSignals = CommonDataHolder.getInstance().getNumberOfSignals();
        final int signalsIncrement = Integer.parseInt(numberOfSignals);
        int signals = Integer.parseInt(databaseDataHandler.executeSelectStatementAndGetSpecificColumnFirstValue(query, "SIGNALS"));
        boolean isFinished = signals == previousSignals + signalsIncrement;
        for (int i = 0; i < seconds && !isFinished; i += 30) {
            waits.waitForSeconds("30");
            signals = Integer.parseInt(databaseDataHandler.executeSelectStatementAndGetSpecificColumnFirstValue(query, "SIGNALS"));
            isFinished = signals == previousSignals + signalsIncrement;
        }
        if (isFinished) {
            logger.info("The WLM delta signals have been deleted.");
            logger.info("Number of signals: " + signalsIncrement);
        } else {
            logger.warn("The WLM delta signals have not been deleted, or something went wrong. Marking the feature as failed");
            throw new Exception("Number of deleted WLM calendar signals has not increased.");
        }
    }

    @When("I update workflow statuses to {string} for customers of {string} orgunit")
    public void iUpdateWorkflowStatusesToForCustomersOfOrgunit(String statusCode, String ignored) {
        String statusPrefix;

        if (statusCode.length() >= 3) {
            statusPrefix = statusCode.substring(statusCode.length() - 3);
            System.out.println(statusPrefix);
        } else {
            throw new IllegalArgumentException("Status code is too short");
        }
        String query1 = """
                UPDATE
                    alert_header
                SET
                    ww_status_id = (
                        select
                            ID
                        from
                            WORKFLOW_STATUSES
                        where
                            code = '%1$s'
                            and deleted = 'N'
                    ),
                    ww_status_code = '%1$s',
                    ww_latest_action_reason_id = (
                        select
                            ID
                        from
                            WORKFLOW_ACTION_REASONS
                        where
                            CODE = 'SRV001'
                    ),
                    WW_STATUS_ACTIVE_FLAG = 'Y'
                where
                    alert_key in (
                        select
                            alert_key
                        from
                            alert_header
                        where
                            SUBJECT_ID like '%%NAT_W%%%2$s'
                    )""".formatted(statusCode, statusPrefix);
        databaseDataHandler.executeUpdateStatementAndCommit(query1);
        String query2 = """
                UPDATE
                    WORKFLOW_WORKITEM
                SET
                    status_id = (
                        select
                            ID
                        from
                            WORKFLOW_STATUSES
                        where
                            code = '%1$s'
                            and deleted = 'N'
                    ),
                    status_code = '%1$s',
                    latest_action_reason_id = (
                        select
                            ID
                        from
                            WORKFLOW_ACTION_REASONS
                        where
                            CODE = 'SRV001'
                    )
                where
                    entity_key_num in (
                        select
                            w.entity_key_num
                        from
                            workflow_workitem w
                            join alert_header ah on w.entity_key_num = ah.alert_key
                        where
                            ah.alert_key in (
                                select
                                    alert_key
                                from
                                    alert_header
                                where
                                    SUBJECT_ID like '%%NAT_W%%%2$s'
                            )
                    )
                    and entity_name = 'WL AlertCheckEntry'""".formatted(statusCode, statusPrefix);
        databaseDataHandler.executeUpdateStatementAndCommit(query2);
        String query3 = """
                update
                    alert_reasons
                SET
                    reason_outcome_id = 'R_WLM_WL_089'
                where
                    alert_key in (
                        select
                            ar.alert_key
                        from
                            alert_reasons ar
                            join alert_header ah on ar.alert_key = ah.alert_key
                        where
                            ah.alert_key in (
                                select
                                    alert_key
                                from
                                    alert_header
                                where
                                    SUBJECT_ID like '%%NAT_W%%%2$s'
                            )
                    )""".formatted(statusCode, statusPrefix);
        databaseDataHandler.executeUpdateStatementAndCommit(query3);
        databaseDataHandler.closeDatabaseConnection();
    }

    @When("I get from DB and remember random Id of Case with status {string} by query from the step definition")
    public void iGetFromDbAndRememberRandomIdByOfCaseWithStatusByQueryFromTheStepDefinition(String statusName) {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        testDataHandler = TestDataHandler.getInstance();
        String randomCaseKeyReturnedByQuery = databaseDataHandler.executeSelectStatementAndGetSpecificColumnFirstValue(
                "SELECT c.CASE_KEY FROM V_CASES c \n"
                        + "INNER JOIN WORKFLOW_STATUSES ws ON ws.CODE = c.STATUS_CODE \n"
                        + "INNER JOIN V_CASE_DETAILS vcd ON vcd.CASE_KEY = c.CASE_KEY \n"
                        + "INNER JOIN WORKFLOW_WORKITEM ww ON ww.ENTITY_KEY = TO_NCHAR(c.CASE_KEY) \n"
                        + "LEFT JOIN WORKFLOW_WORKITEM_FLAG wwf ON wwf.WORKFLOW_WORKITEM_ID = ww.ID \n"
                        + "WHERE ws.NAME = '" + statusName
                        + "'\n AND vcd.ORGUNIT_ID = '1019'"
                        + "\n AND ww.ENTITY_NAME = 'Case'"
                        + "\n AND WWF.WORKFLOW_WORKITEM_ID IS NULL "
                        + "\n AND vcd.RISK  = 'Low'\n FETCH FIRST 1 ROW ONLY ",
                "CASE_KEY");
        logger.info("Key of random CASE to be REMEMBERED: " + randomCaseKeyReturnedByQuery);
        scenarioDataContainer.putValue("caseId", randomCaseKeyReturnedByQuery);
    }

    @When("I update random Case with status {string} to status {string} with reason id {string} and orgUnitId {string}")
    public void iUpdateRandomCaseWithStatusToStatusWithReasonIdAndOrgUnitId(
            String fromStatusName, String toStatusName, String reasonId, String orgUnitId) {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        testDataHandler = TestDataHandler.getInstance();
        String randomKeyOfCaseWithFromStatus = databaseDataHandler.executeSelectStatementAndGetSpecificColumnFirstValue(
                "SELECT c.CASE_KEY FROM V_CASES c \n"
                        + "INNER JOIN WORKFLOW_STATUSES ws ON ws.CODE = c.STATUS_CODE \n"
                        + "INNER JOIN V_CASE_DETAILS vcd ON vcd.CASE_KEY = c.CASE_KEY \n"
                        + "INNER JOIN WORKFLOW_WORKITEM ww ON ww.ENTITY_KEY = TO_NCHAR(c.CASE_KEY) \n"
                        + "LEFT JOIN WORKFLOW_WORKITEM_FLAG wwf ON wwf.WORKFLOW_WORKITEM_ID = ww.ID \n"
                        + "WHERE ws.NAME = '" + fromStatusName
                        + "'\n AND vcd.ORGUNIT_ID = '" + orgUnitId
                        + "'\n AND ww.ENTITY_NAME = 'Case'"
                        + "\n AND (WWF.WORKFLOW_WORKITEM_ID IS NULL OR WWF.WORKFLOW_WORKITEM_ID = '0')"
                        + "\n AND  vcd.RISK  = 'Low'\n FETCH FIRST 1 ROW ONLY ",
                "CASE_KEY");
        logger.info("Key of random CASE to be UPDATED: " + randomKeyOfCaseWithFromStatus);

        boolean allowStatusToBeTakenByAutoQaReviewAction = toStatusName.contains(":forAutoAction");
        toStatusName = toStatusName.replace(":forAutoAction", "");

        String toStatusCode = testDataHandler.getCaseStatusCode(toStatusName);
        String fromStatusCode = testDataHandler.getCaseStatusCode(fromStatusName);
        boolean isToStatusClosing = databaseDataHandler.executeSelectStatementAndGetSpecificColumnFirstValue(
                "SELECT ACTIVE_FLAG FROM WORKFLOW_STATUSES ws WHERE CODE ='" + toStatusCode + "'",
                "ACTIVE_FLAG").equals("N");
        String updateCasesTableQuery;
        if (isToStatusClosing) {
            updateCasesTableQuery = """
                    UPDATE CASES
                    SET
                        CLOSED_TIMESTAMP = SYSDATE,
                        CLOSING_REASON_ID = '%1$s'
                    WHERE CASE_KEY = '%2$s'
                    """.formatted(reasonId, randomKeyOfCaseWithFromStatus);
        } else {
            updateCasesTableQuery = """
                    UPDATE CASES
                    SET
                        CLOSED_TIMESTAMP = NULL,
                        CLOSING_REASON_ID = NULL
                    WHERE CASE_KEY = '%1$s'
                    """.formatted(randomKeyOfCaseWithFromStatus);
        }
        if (!allowStatusToBeTakenByAutoQaReviewAction
                && (toStatusName.equalsIgnoreCase("Released L2")
                || toStatusName.equalsIgnoreCase("Released L3"))) {
            String workflowWorkitemIdForTheRandomCaseKey;
            if (randomKeyOfCaseWithFromStatus != null && !randomKeyOfCaseWithFromStatus.equals("")) {

                workflowWorkitemIdForTheRandomCaseKey = databaseDataHandler.executeSelectStatementAndGetSpecificColumnFirstValue(
                        """
                                SELECT ww.ID FROM V_CASES c
                                INNER JOIN WORKFLOW_WORKITEM ww ON ww.ENTITY_KEY = TO_NCHAR(c.CASE_KEY)
                                WHERE 1=1
                                AND ww.ENTITY_NAME = 'Case'
                                AND ww.ENTITY_KEY = '%1$s'
                                FETCH FIRST 1 ROW ONLY 
                                """.formatted(randomKeyOfCaseWithFromStatus),
                        "ID");
            } else {
                throw new RuntimeException("randomKeyOfCaseWithFromStatus CANNOT BE EMPTY");
            }

            String insertWorkflowWorkitemFlagTableQuery = """
                    INSERT INTO WORKFLOW_WORKITEM_FLAG (WORKFLOW_WORKITEM_ID, FLAG_NAME, FLAG_VALUE)
                    VALUES (%1$s, 'qaed', 0);
                    """.formatted(workflowWorkitemIdForTheRandomCaseKey);
            databaseDataHandler.executeUpdateStatementAndCommit(insertWorkflowWorkitemFlagTableQuery);
        }
        String updateWorkflowWorkitemTableQuery = """
                UPDATE WORKFLOW_WORKITEM ww
                   SET
                       ww.STATUS_ID = (SELECT ID FROM WORKFLOW_STATUSES WHERE CODE = '%2$s' FETCH FIRST 1 ROW ONLY),
                       ww.STATUS_CODE = '%2$s',
                       ww.STATUS_TIMESTAMP = SYSDATE,
                       ww.LATEST_ACTION_TIMESTAMP = SYSDATE,
                       ww.LATEST_ACTION_USERID = '1175',
                       ww.ASSIGNED_BY = '1175',
                       ww.ASSIGNED_TO = '1175',
                       ww.ASSIGNED_TIMESTAMP = SYSDATE,
                       ww.LATEST_ACTION_REASON_ID = '%3$s'
                   WHERE
                       ww.ENTITY_KEY = '%1$s'
                       AND ww.ENTITY_NAME = 'Case'"""
                .formatted(randomKeyOfCaseWithFromStatus, toStatusCode, reasonId);

        String insertWorkflowActionLogTableQuery = """
                INSERT INTO WORKFLOW_ACTION_LOG (
                     WORKFLOW_WORKITEM_ID,
                     ENTITY_NAME,
                     ENTITY_KEY,
                     ENTITY_KEY_NUM,
                     AUDIT_SEQUENCE,
                     WORKFLOW_ACTION_ID,
                     WORKFLOW_REASON_ID,
                     FROMSTATUS_ID,
                     TOSTATUS_ID,
                     USERID,
                     LOGTIMESTAMP,
                     COMMENT_TEXT,
                     ASSIGNED_TO_ID,
                     ASSIGNED_TO_GROUPID,
                     ASSIGNED_BY_ID,
                     FROM_STATUS_TIMESTAMP
                 )
                 VALUES (
                     (SELECT C.WORKFLOW_WORKITEM_ID FROM V_CASES c WHERE C.CASE_KEY = '%1$s' FETCH FIRST 1 ROW ONLY),
                     'Case',          -- ENTITY_NAME
                     '%1$s',          -- ENTITY_KEY
                     '%1$s',          -- ENTITY_KEY_NUM
                     (SELECT NEXT_ID FROM UNIQUE_KEYS
                        WHERE UPPER(TABLE_NAME) = 'WORKFLOW_ACTION_LOG'),      -- AUDIT_SEQUENCE
                     NULL,            -- WORKFLOW_ACTION_ID
                     '%3$s',          -- WORKFLOW_REASON_ID
                     (SELECT ID FROM WORKFLOW_STATUSES ws WHERE ws.CODE = '%2$s' FETCH FIRST 1 ROW ONLY),--FROMSTATUS_ID
                     (SELECT ID FROM WORKFLOW_STATUSES ws WHERE ws.CODE = '%4$s' FETCH FIRST 1 ROW ONLY),--IOSTATUS_ID
                     '1175',              -- USERID
                     SYSDATE,             -- LOGTIMESTAMP
                     'Case status changed in DB by AUTOTEST FRAMEWORK (BGalazka)',   -- COMMENT_TEXT
                     '1175',           -- ASSIGNED_TO_ID
                     NULL,             -- ASSIGNED_TO_GROUPID
                     '1175',           -- ASSIGNED_BY_ID
                     SYSDATE           -- FROM_STATUS_TIMESTAMP
                     )
                 """.formatted(randomKeyOfCaseWithFromStatus, fromStatusCode, reasonId, toStatusCode);

        String updateUniqueKeysTableQuery = """
                UPDATE UNIQUE_KEYS
                   SET NEXT_ID = COALESCE(NEXT_ID, (SELECT MAX(AUDIT_SEQUENCE) FROM WORKFLOW_ACTION_LOG)) + 1
                WHERE UPPER(TABLE_NAME) = 'WORKFLOW_ACTION_LOG'
                   """;
        databaseDataHandler.executeUpdateStatementAndCommit(updateCasesTableQuery);
        databaseDataHandler.executeUpdateStatementAndCommit(updateWorkflowWorkitemTableQuery);
        databaseDataHandler.executeUpdateStatementAndCommit(insertWorkflowActionLogTableQuery);
        databaseDataHandler.executeUpdateStatementAndCommit(updateUniqueKeysTableQuery);
        databaseDataHandler.closeDatabaseConnection();
    }

    @When("I get and store all {string} WLM AlertCheckEntry Check Definition Ids from DB")
    public void iGetAndStoreAllCheckDefinitionIdsFromDb(String deltaOrFull) {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        if (deltaOrFull.equalsIgnoreCase("delta")) {
            databaseDataHandler.getAndStoreAllDeltaCheckDefinitionIds();
        } else if (deltaOrFull.equalsIgnoreCase("full")) {
            logger.error("NOT IMPLEMENTED CASE");
        }
    }

    @When("I get and store in {string} local folder with name {string} "
            + "all {string} WLM AlertCheckEntry Conditions from DB")
    public void iGetAndStoreAllCheckDefinitionIdsFromDb(String destination, String fileName, String deltaOrFull) {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        testDataHandler = TestDataHandler.getInstance();
        if (deltaOrFull.equalsIgnoreCase("delta")) {
            databaseDataHandler.getAndSaveInFileAllDeltaListCheckConditions(
                    testDataHandler.getSpecifiedTestFilesLocalPath(destination), fileName);
        } else if (deltaOrFull.equalsIgnoreCase("full")) {
            logger.error("NOT IMPLEMENTED CASE");
        }
    }

    @When("I fetch orgunits from the database")
    public void iFetchOrgunitsFromTheDatabase() {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        HashSet<Orgunit> orgunitHashSet = databaseDataHandler.getOrgunits();
        CommonDataHolder.getInstance().setOrgunits(orgunitHashSet);
    }

    @When("I get from DB and store {string} alerts generated from remembered CUSTOMERS file after date from {string} "
            + "file located in {string} test files directory")
    public void iGetFromDbAndStoreAlertsGeneratedFromRememberedCustomerFileAfterDateFromFileLocatedInTestFilesDirectory(
            String fullOrDelta,
            String saveDateFileName,
            String savedDateFileSource) {
        String savedDateFileSourcePath = testDataHandler.getSpecifiedTestFilesLocalPath(savedDateFileSource);
        String savedDate = testDataHandler.readLocalFile(savedDateFileSourcePath + File.separator + saveDateFileName);
        String fileName = scenarioDataContainer.getValue("rememberedFileName");
        databaseDataHandler.getFromDbAndStoreAlertsDataGeneratedInBatchProcessAfterDate(
                testDataHandler.getListOfCustomersIdsFromCustomersFile(fileName), savedDate, fullOrDelta);
    }

    @Then("I assert that data for generated Batch alerts in DB is correct")
    public void iAssertThatDataForGeneratedBatchAlertInDbIsCorrect() {
        Map<String, String> result =
                scenarioDataContainer.getMapFromOneLevelMapsContainer("batchAlertsVerificationResult");
        assertWithMessage(result.get("finalMessage")).that(Boolean.parseBoolean(result.get("verificationResult")))
                .isTrue();
    }
}