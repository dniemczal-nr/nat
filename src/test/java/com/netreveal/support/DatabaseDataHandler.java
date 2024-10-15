package com.netreveal.support;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.helperRecords.Group;
import com.netreveal.support.helperRecords.Orgunit;
import com.netreveal.support.pages.AlertCheckEntry;
import com.netreveal.support.pages.User;

import java.io.File;
import java.io.FileWriter;
import java.io.IOException;
import java.sql.ResultSet;
import java.sql.ResultSetMetaData;
import java.sql.SQLException;
import java.util.*;


@SuppressWarnings("StringBufferReplaceableByString")
public class DatabaseDataHandler extends CommonNetRevealPage<DatabaseDataHandler> {

    private static final NetRevealDatabase netRevealDatabase = NetRevealDatabase.initNetRevealDatabase();

    public static DatabaseDataHandler initDatabaseDataHandler() {
        return new DatabaseDataHandler().get();
    }

    public void closeDatabaseConnection() {
        netRevealDatabase.closeConnection();
    }

    public void storeAllUsersData() {
        netRevealDatabase.loadQueryResultSet("select * from USERS");

        ArrayList<String> loginList = netRevealDatabase.getSingleColumnValuesFromResultSet("login");
        ArrayList<String> userDbIdList = netRevealDatabase.getSingleColumnValuesFromResultSet("id");
        ArrayList<String> userFirstNameList = netRevealDatabase.getSingleColumnValuesFromResultSet("first_name");
        ArrayList<String> userLastNameList = netRevealDatabase.getSingleColumnValuesFromResultSet("last_name");
        List<User> usersList = new ArrayList<>();
        for (int i = 0; i < userDbIdList.size(); i++) {
            usersList.add(new User(loginList.get(i), userFirstNameList.get(i), userLastNameList.get(i),
                    userDbIdList.get(i)));
        }
        scenarioDataContainer.putUsers(usersList);
    }

    public String getUserTimeZone(String userLogin) {
        netRevealDatabase.loadQueryResultSet("select TIME_ZONE from USERS where login = '" + userLogin + "' ");
        ArrayList<String> timeZoneList = netRevealDatabase.getSingleColumnValuesFromResultSet("TIME_ZONE");
        return timeZoneList.get(0);
    }

    public void storeExampleWlmAlertsData() {
        netRevealDatabase.loadQueryResultSet("""
                with mrcte as(
                select * from (
                select count(distinct ar.REASON_RAISED_ON_REF_ID) as wl_counts
                ,ar.ALERT_KEY
                from alert_reasons ar
                group by ar.alert_key)arcte
                where arcte.wl_counts > 0
                )
                select mrcte.*
                ,ah.alert_identifier
                ,ws.name as alert_status
                from mrcte
                join alert_header ah on mrcte.alert_key = ah.alerT_key
                join workflow_statuses ws on ws.id = ah.ww_status_id
                where ww_domain_code = 'WLM_PEP' limit 5000""");

        ArrayList<String> numberOfMatchesList = netRevealDatabase.getSingleColumnValuesFromResultSet("wl_counts");
        ArrayList<String> statusesList = netRevealDatabase.getSingleColumnValuesFromResultSet("alert_status");
        ArrayList<String> alertIdList = netRevealDatabase.getSingleColumnValuesFromResultSet("alert_identifier");
        List<AlertCheckEntry> alertCheckEntryList = new ArrayList<>();
        for (int i = 0; i < alertIdList.size(); i++) {
            alertCheckEntryList.add(new AlertCheckEntry(alertIdList.get(i), statusesList.get(i), numberOfMatchesList.get(i)));
        }
        scenarioDataContainer.putAlertCheckEntries(alertCheckEntryList);
    }

    public void getAndStoreWlmAlertIdThatMeetsConditions(List<Map<String, String>> listOfFieldMaps) {
        SimpleSupport simpleSupport = new SimpleSupport();
        simpleSupport.setPhantomAlert(listOfFieldMaps);
        AlertCheckEntry phantomAlertCheckEntry = simpleSupport.getPhantomAlert();

        String withs = "";
        withs = phantomAlertCheckEntry.getActionNotInAuditLog() != null ? new StringBuilder().append(withs).append(", ").append("alerts_with_action_in_audit_log as(\n").append("        select ah.alert_key from alert_header "
                + "ah\n").append("        join workflow_action_log wal on wal").append(".entity_key = ah.alert_key\n").append("        join workflow_actions wa on wa.id = wal").append(".workflow_action_id\n").append("        where ww_domain_code = 'WLM_PEP'\n").append("        and wal.entity_name").append(" = 'WL AlertCheckEntry'\n").append("        and wa.name like '%ZIC%").append(phantomAlertCheckEntry.getActionNotInAuditLog()).append("%'\n").append("        )\n").toString() : withs;

        String joins = "";
        joins = phantomAlertCheckEntry.getActionInAuditLog() != null ? joins + "join workflow_action_log wal on wal.entity_key "
                + "= ah.alert_key\n" + "join workflow_actions wa on wa.id = wal.workflow_action_id\n" : joins;

        String conditions = "";
        if (phantomAlertCheckEntry.getAlertId() != null) {
            conditions = conditions + " and alert_identifier = '" + phantomAlertCheckEntry.getAlertId() + "'\n";
        }
        conditions = phantomAlertCheckEntry.getStatus() != null ? new StringBuilder().append(conditions).append(" and ws.name =").append(" '").append(phantomAlertCheckEntry.getStatus()).append("'\n").toString() : conditions;
        if (phantomAlertCheckEntry.getNumberOfMatches() != null) {
            conditions = conditions + " and wl_counts = " + phantomAlertCheckEntry.getNumberOfMatches() + "\n";
        }
        if (phantomAlertCheckEntry.getActionInAuditLog() != null) {
            conditions =
                    conditions + "and wal.entity_name = 'WL AlertCheckEntry'\n" + "and wa.name like '%ZIC%" + phantomAlertCheckEntry.getActionInAuditLog() + "%'\n";
        }
        conditions = phantomAlertCheckEntry.getActionNotInAuditLog() != null ? new StringBuilder().append(conditions).append(
                "and ah.alert_key not in ").append("(select alert_key from alerts_with_action_in_audit_log)\n").toString() : conditions;


        String query = "with mrcte as(\n" + "select * from (\n" + "select count(distinct ar.REASON_RAISED_ON_REF_ID) "
                + "as wl_counts\n" + ",ar.ALERT_KEY\n" + "from alert_reasons ar\n" + "group by ar.alert_key)arcte\n" + "where arcte.wl_counts > 0\n" + ")\n" + withs + "select " + "mrcte.*\n" + ",ah.alert_identifier\n" + ",ws.name as alert_status\n" + "from mrcte\n" + "join alert_header ah on mrcte.alert_key = ah" + ".alert_key\n" + "join workflow_statuses ws on ws.id = ah.ww_status_id\n" + joins + "where " + "ww_domain_code = 'WLM_PEP'\n" + conditions + "limit 1\n";
        netRevealDatabase.loadQueryResultSet(query);

        ArrayList<String> numberOfMatchesList = netRevealDatabase.getSingleColumnValuesFromResultSet("wl_counts");
        ArrayList<String> statusesList = netRevealDatabase.getSingleColumnValuesFromResultSet("alert_status");
        ArrayList<String> alertIdList = netRevealDatabase.getSingleColumnValuesFromResultSet("alert_identifier");
        List<AlertCheckEntry> alertCheckEntryList = new ArrayList<>();
        for (int i = 0; i < alertIdList.size(); i++) {
            alertCheckEntryList.add(new AlertCheckEntry(alertIdList.get(i), statusesList.get(i), numberOfMatchesList.get(i)));
        }

        String alertId = alertCheckEntryList.size() > 0 ? alertCheckEntryList.get(0).getAlertId() : "ALERT NOT FOUND";
        logger.info("--- ALERT ID THAT WAS FOUND: " + alertId + " ----");
        scenarioDataContainer.putValue("alertId", alertId);
    }

    public void getFromDbAndStoreAlertsFromAtTransactionGroupIdList(List<String> aTTransactionGroupIdList) {

        String inCondition = null;

        for (String atTransactionGroupId : aTTransactionGroupIdList) {
            inCondition = inCondition == null ? "'" + atTransactionGroupId + "'" :
                    inCondition + ",'" + atTransactionGroupId + "'";
        }

        String query =
                "SELECT \n" + "  AH.alert_identifier as alert_id,\n" + "  AR.reason_score as match_score,\n" + "  AH" + ".subject_name as subject_name,\n" + "  AH.subject_id as subject_id,\n" + "  AR" + ".reason_raised_on_list_name as list_name,\n" + "  AR.reason_group AS check_name,\n" + "  ARC" + ".context as all_match_data,\n" + "  ARC.source_system as source_system\n" + "FROM " + "alert_reasons AR\n" + "JOIN alert_reason_context ARC ON AR.alert_reason_key = ARC" + ".alert_reason_key\n" + "JOIN alert_header AH on AR.alert_key=AH.alert_key\n" + "where AH" + ".at_transaction_group_id in (" + inCondition + ")";
        netRevealDatabase.loadQueryResultSet(query);

        ArrayList<String> alertIdList = netRevealDatabase.getSingleColumnValuesFromResultSet("alert_id");
        ArrayList<String> matchScoreList = netRevealDatabase.getSingleColumnValuesFromResultSet("match_score");
        ArrayList<String> subjectNameList = netRevealDatabase.getSingleColumnValuesFromResultSet("subject_name");
        ArrayList<String> subjectIdList = netRevealDatabase.getSingleColumnValuesFromResultSet("subject_id");
        ArrayList<String> listNameList = netRevealDatabase.getSingleColumnValuesFromResultSet("list_name");
        ArrayList<String> checkNameList = netRevealDatabase.getSingleColumnValuesFromResultSet("check_name");
        ArrayList<String> allMatchDataList = netRevealDatabase.getSingleColumnValuesFromResultSet("all_match_data");
        ArrayList<String> sourceSystemDataList = netRevealDatabase.getSingleColumnValuesFromResultSet("source_system");

        List<AlertCheckEntry> alertCheckEntryList = new ArrayList<>();
        for (int i = 0; i < alertIdList.size(); i++) {
            alertCheckEntryList.add(new AlertCheckEntry(alertIdList.get(i), matchScoreList.get(i), subjectNameList.get(i),
                    subjectIdList.get(i), listNameList.get(i), checkNameList.get(i), allMatchDataList.get(i),
                    sourceSystemDataList.get(i), ""));
        }
        scenarioDataContainer.putAlertCheckEntries(alertCheckEntryList);
    }

    public void getFromDbAndStoreAlertsDataGeneratedInBatchProcessOnDateSpecified(List<String> subjectIdSourceList,
                                                                                  String alertsGenerationDate) {
        String inCondition = null;

        for (String subjectId : subjectIdSourceList) {
            inCondition = inCondition == null ? "'" + subjectId + "'" : inCondition + ",'" + subjectId + "'";
        }

        String query =
                "SELECT \n" + "  AH.alert_identifier as alert_id,\n" + "  AR.reason_score as match_score,\n" + "  AH" + ".subject_name as subject_name,\n" + "  AH.subject_id as subject_id,\n" + "  AR" + ".reason_raised_on_list_name as list_name,\n" + "  AR.reason_group AS check_name,\n" + "  ARC" + ".context as all_match_data,\n" + "  AH.source_system as source_system\n" + "FROM " + "alert_reasons AR\n" + "JOIN alert_reason_context ARC ON AR.alert_reason_key = ARC" + ".alert_reason_key\n" + "JOIN alert_header AH on AR.alert_key=AH.alert_key\n" + "where AH" + ".subject_id in (" + inCondition + ")\n" + "and source_system = 'WLM BATCH'\n" + "and date" + "(ww_creation_timestamp) = '" + alertsGenerationDate + "'";
        netRevealDatabase.loadQueryResultSet(query);

        ArrayList<String> alertIdList = netRevealDatabase.getSingleColumnValuesFromResultSet("alert_id");
        ArrayList<String> matchScoreList = netRevealDatabase.getSingleColumnValuesFromResultSet("match_score");
        ArrayList<String> subjectNameList = netRevealDatabase.getSingleColumnValuesFromResultSet("subject_name");
        ArrayList<String> subjectIdList = netRevealDatabase.getSingleColumnValuesFromResultSet("subject_id");
        ArrayList<String> listNameList = netRevealDatabase.getSingleColumnValuesFromResultSet("list_name");
        ArrayList<String> checkNameList = netRevealDatabase.getSingleColumnValuesFromResultSet("check_name");
        ArrayList<String> allMatchDataList = netRevealDatabase.getSingleColumnValuesFromResultSet("all_match_data");
        ArrayList<String> sourceSystemDataList = netRevealDatabase.getSingleColumnValuesFromResultSet("source_system");

        List<AlertCheckEntry> alertCheckEntryList = new ArrayList<>();
        for (int i = 0; i < alertIdList.size(); i++) {
            alertCheckEntryList.add(new AlertCheckEntry(alertIdList.get(i), matchScoreList.get(i), subjectNameList.get(i),
                    subjectIdList.get(i), listNameList.get(i), checkNameList.get(i), allMatchDataList.get(i),
                    sourceSystemDataList.get(i), ""));
        }
        scenarioDataContainer.putAlertCheckEntries(alertCheckEntryList);
    }

    public void getAndStoreAllDeltaCheckDefinitionIds() {
        String query =
                "SELECT dsc.CHECK_DEFINITION_ID FROM DATA_SOURCE_CHECK DSC"
                        + "\nWHERE 1=1"
                        + "\nAND DSC.VALUE = 'Y'"
                        + "\nAND dsc.DATA_SOURCE_FIELD_ID = '3063' --delta_record_flag";
        netRevealDatabase.loadQueryResultSet(query);
        ArrayList<String> deltaCheckDefinitionIdsList = netRevealDatabase.getSingleColumnValuesFromResultSet("CHECK_DEFINITION_ID");
        scenarioDataContainer.putList("deltaCheckDefinitionIds", deltaCheckDefinitionIdsList);
    }

    public String prepareValuesFromListForInCondition(List<String> list) {
        List<String> updatedList = new ArrayList<>();
        for (String item : list) {
            updatedList.add("'" + item + "',");
        }
        updatedList.set(0, "('" + updatedList.get(0).substring(1));
        updatedList.set(updatedList.size() - 1, updatedList.get(updatedList.size() - 1).replace(",", ")"));
        return utils.getListAsSingleMultilineValue(updatedList);
    }

    public static void resultSetToPipeSeparatedFile(ResultSet resultSet, String localPath, String fileName) {
        try (FileWriter writer = new FileWriter(localPath + File.separator + fileName)) {
            ResultSetMetaData metaData = resultSet.getMetaData();
            int columnCount = metaData.getColumnCount();

            for (int i = 1; i <= columnCount; i++) {
                writer.append(metaData.getColumnName(i));
                if (i < columnCount) {
                    writer.append("|");
                }
            }
            writer.append("\n");

            while (resultSet.next()) {
                for (int i = 1; i <= columnCount; i++) {
                    String value = resultSet.getString(i);
                    writer.append(value != null ? value : "");
                    if (i < columnCount) {
                        writer.append("|");
                    }
                }
                writer.append("\n");
            }
        } catch (IOException | SQLException e) {
            throw new RuntimeException(e);
        }
    }

    public void getAndSaveInFileAllDeltaListCheckConditions(String fileLocalPathDestination, String fileName) {
        List<String> deltaCheckDefinitionIdsList = scenarioDataContainer.getList("deltaCheckDefinitionIds");
        String inCondition = prepareValuesFromListForInCondition(deltaCheckDefinitionIdsList);
        String query =
                """
                        SELECT CDID, CHECK_NAME, CHECK_DESCRIPTION, substr (LISTAGG(CHECKS_GROUPS) WITHIN GROUP (ORDER BY CDID,CHECK_NAME, CHECK_DESCRIPTION,LCID),4) CHECKS
                        FROM (
                            SELECT CDID, LCID,CHECK_NAME, CHECK_DESCRIPTION, LISTAGG(L1_Checks) WITHIN GROUP (ORDER BY CDID,CHECK_NAME, CHECK_DESCRIPTION,LCID,ordSeq) AS CHECKS_GROUPS
                            FROM
                                (
                                SELECT  cd.id AS CDID,cd.CHECK_NAME AS CHECK_NAME, cd.DESCRIPTION AS CHECK_DESCRIPTION, lc.id AS LCID, 1 AS ordSeq, 
                                ' or Generate an alertCheckEntry when there is an entry in the '||ld.LIST_DEFINITION_NAME||' list where ' as L1_Checks
                                FROM CHECK_DEFINITION cd
                                  JOIN LIST_CHECK lc ON  cd.id =lc.CHECK_DEFINITION_ID
                                  JOIN LIST_DEFINITION ld ON lc.list_id = ld.id
                                  WHERE  cd.is_deleted=0
                                    AND  cd.CHECK_TYPE='alertCheckEntry'
                                UNION
                                SELECT
                                  cd.id, cd.CHECK_NAME AS CHECK_NAME, cd.DESCRIPTION AS CHECK_DESCRIPTION,   lc.id AS LCID,2 AS ordSeq,
                                  ' and the index '||ind.index_name ||  ' has a(n) ' || REPLACE(mt.description_key,'configuration.detection.check.match.type.','')||' with the data source field '||dsf.field_name
                                  from  LIST_WITH_DATA_SOURCE_CHECK lwdc
                                  left outer JOIN  LIST_WDSC_PARAM lwp on lwp.LIST_WDSC_ID=lwdc.id and lwp.PARAM_NAME='list.with.datasource.check.weight'
                                  JOIN LIST_CHECK lc ON  lwdc.list_check_id =lc.id
                                  JOIN LIST_DEFINITION ld ON lc.list_id = ld.id
                                  JOIN CHECK_DEFINITION cd ON lc.check_definition_id=cd.id
                                  JOIN DATA_SOURCE_FIELD dsf ON lwdc.data_source_field_id = dsf.id
                                  JOIN MATCH_TYPE mt ON lwdc.match_type_id=mt.id
                                  JOIN LIST_INDEX ind ON lwdc.list_index_id = ind.id
                                where
                                  dsf.is_deleted=0 and
                                  cd.is_deleted=0 and
                                  cd.CHECK_TYPE='alertCheckEntry' and
                                  ld.is_deleted=0
                                UNION
                                 SELECT CD.ID, cd.CHECK_NAME AS CHECK_NAME, cd.DESCRIPTION AS CHECK_DESCRIPTION, LWLC.LIST_CHECK_ID, 3 AS ordSeq,
                                 'and the index '||li1.index_name||' is listed in the '||ld.list_definition_name||' list in the index '||li2.index_name
                                   FROM CHECK_DEFINITION cd
                                JOIN LIST_CHECK lc ON  lc.CHECK_DEFINITION_ID =cd.id
                                JOIN  LIST_WITH_LIST_CHECK lwlc ON LWLC.LIST_CHECK_ID =LC.ID
                                   JOIN LIST_DEFINITION ld ON lwlc.OTHER_LIST_ID = ld.id
                                  JOIN LIST_INDEX li1 ON LI1.ID=LWLC.LIST_INDEX_ID
                                  JOIN LIST_INDEX li2 ON LI2.ID=LWLC.OTHER_LIST_INDEX_ID
                                  JOIN LIST_DEFINITION ld1 ON LD1.ID=LI1.LIST_DEFINITION_ID
                                  JOIN LIST_DEFINITION ld2 ON LD2.ID=LI2.LIST_DEFINITION_ID
                                WHERE
                                    cd.IS_DELETED =0 AND
                                    cd.CHECK_TYPE='alertCheckEntry' AND
                                    ld.IS_DELETED =0 AND
                                    ld1.IS_DELETED =0 AND
                                    ld2.IS_DELETED =0 AND
                                    li1.IS_DELETED =0 AND
                                    li2.IS_DELETED =0
                                ) GROUP BY CDID,CHECK_NAME, CHECK_DESCRIPTION,LCID
                            ) WHERE 1=1
                            AND CDID IN %1s
                            GROUP BY CDID, CHECK_NAME, CHECK_DESCRIPTION
                            """.formatted(inCondition);
        netRevealDatabase.loadQueryResultSet(query);
        resultSetToPipeSeparatedFile(netRevealDatabase.getQueryResultSet(), fileLocalPathDestination, fileName);
    }

    public String getDateOfLastQaBuild() {
        String query = "select max(last_updated_timestamp) from applications";
        netRevealDatabase.loadQueryResultSet(query);
        return netRevealDatabase.getSingleColumnValuesFromResultSet("max").get(0);
    }

    public String executeSelectStatementAndGetSpecificColumnFirstValue(String query, String col) {
        netRevealDatabase.loadQueryResultSet(query);
        return netRevealDatabase.getSingleColumnValuesFromResultSet(col).get(0);
    }

    public void executeUpdateStatementAndCommit(String query) {
        String[] queries = new String[1];
        queries[0] = query;
        netRevealDatabase.executeSqlUpdateQuery(queries);
    }

    public int getNumberOfNewDetections() {
        String query = new StringBuilder().append("SELECT COUNT(1) AS NEW_DETECTIONS FROM SMBD_DETECTION\n").append(
                "WHERE DETECTION_TIMESTAMP > ").append("CURRENT_TIMESTAMP - 0.4").toString();
        String result = executeSelectStatementAndGetSpecificColumnFirstValue(query, "NEW_DETECTIONS");
        return Integer.parseInt(result);
    }

    public boolean isListImportedWithErrors(String listName) {
        String queryForError = """
                select
                case when count(1) <> '0' then 'True' else 'False' end as ERROR
                from list_definition
                where list_definition_name = '%s'
                and import_state <> '-5'
                """.formatted(listName);
        return Boolean.parseBoolean(executeSelectStatementAndGetSpecificColumnFirstValue(queryForError, "ERROR"));
    }

    public boolean isListImportedLately(String listName) {
        String queryImported = """
                select
                case when count(1) <> '0' then 'True' else 'False' end as IS_IMPORTED
                from list_definition
                where list_definition_name = '%s'
                and import_start_timestamp > current_timestamp - 0.15
                and import_completed_timestamp > import_start_timestamp
                """.formatted(listName);
        return Boolean.parseBoolean(executeSelectStatementAndGetSpecificColumnFirstValue(queryImported, "IS_IMPORTED"));
    }

    public HashSet<Group> getRolesFromResults(String orgunit) throws SQLException {
        String query = """
                select gr.name groupname, d.name domainname, org.orgunit_code orgname, rl.name rolename
                                from grp_org_dom_role_relations rela,
                                groups gr,
                                roles rl,
                                domains d,
                                organization_units org
                                where gr.id = rela.group_id
                                and rl.id = rela.role_id
                                and org.id = rela.organization_id
                                and gr.deleted = 'N'
                                and rl.deleted = 'N'
                                and org.orgunit_code = '%s'
                                and ldap_sync = 'Y'
                                and d.id = rela.domain_id
                """.formatted(orgunit);
        HashSet<Group> configuredGroups = new HashSet<>();
        netRevealDatabase.loadQueryResultSet(query);
        ResultSet resultSet = netRevealDatabase.getQueryResultSet();
        resultSet.beforeFirst();
        while (resultSet.next()) {
            configuredGroups.add(new Group(resultSet.getString(1), resultSet.getString(2), resultSet.getString(3),
                    resultSet.getString(4)));
        }
        return configuredGroups;
    }

    public HashSet<Orgunit> getOrgunits() {
        String query = """
                select orgunit_code, name, description
                from organization_units""";
        HashSet<Orgunit> orgunits = new HashSet<>();
        netRevealDatabase.loadQueryResultSet(query);
        ResultSet resultSet = netRevealDatabase.getQueryResultSet();
        try {
            resultSet.beforeFirst();
            while (resultSet.next()) {
                orgunits.add(new Orgunit(resultSet.getString(1), resultSet.getString(2), resultSet.getString(3)));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return orgunits;
    }

    public void getFromDbAndStoreAlertsDataGeneratedInBatchProcessAfterDate(List<String> subjectIdSourceList,
                                                                            String alertsGenerationDate,
                                                                            String fullOrDelta) {
        logger.info("I assume that alerts were generated after: " + alertsGenerationDate);
        String inCondition = null;
        fullOrDelta = fullOrDelta.equals("full") ? "fullsubject" : "deltasubject";
        for (String subjectId : subjectIdSourceList) {
            inCondition = inCondition == null ? "'" + subjectId + "'" : inCondition + ",'"
                    + subjectId + "'";
        }
        String query = "SELECT \n"
                + "  AH.alert_identifier as alert_id,\n"
                + "  AR.reason_score as match_score,\n"
                + "  AH.subject_name as subject_name,\n"
                + "  AH.subject_id as subject_id,\n"
                + "  AR.reason_raised_on_list_name as list_name,\n"
                + "  AR.reason_group AS check_name,\n"
                + "  ARC.context as all_match_data,\n"
                + "  AH.source_system as source_system,\n"
                + "  AR.reason_raised_on_ref_id as watchlist_index,\n"
                + "  AR.reason_check_reason as match_reason\n"
                + "FROM alert_reasons AR\n"
                + "JOIN alert_reason_context ARC ON AR.alert_reason_key = ARC.alert_reason_key\n"
                + "JOIN alert_header AH on AR.alert_key=AH.alert_key\n"
                + "where AH.subject_id in (" + inCondition + ")\n"
                + "and source_system = 'WLM BATCH'\n"
                + "and lower(ah.batch_name) not like '%batchwatch%'\n"
                + "and lower(ah.batch_name) like '%" + fullOrDelta + "%'\n"
                + "and to_char(ww_creation_timestamp, 'YYYY-MM-DD HH24:MI:SS') >= '" + alertsGenerationDate + "'";
        netRevealDatabase.loadQueryResultSet(query);
        scenarioDataContainer.putValue("justUsedSqlQuery", query);

        ArrayList<String> alertIdList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "alert_id");
        ArrayList<String> autoTestId = utils.generateNumberList(1, alertIdList.size());
        ArrayList<String> matchScoreList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "match_score");
        ArrayList<String> subjectNameList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "subject_name");
        ArrayList<String> subjectIdList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "subject_id");
        ArrayList<String> listNameList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "list_name");
        ArrayList<String> checkNameList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "check_name");
        ArrayList<String> allMatchDataList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "all_match_data");
        ArrayList<String> sourceSystemDataList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "source_system");
        ArrayList<String> watchlistIndexList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "watchlist_index");
        ArrayList<String> matchReasonList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "match_reason");

        List<AlertCheckEntry> alertCheckEntryList = new ArrayList<>();
        for (int i = 0; i < alertIdList.size(); i++) {
            alertCheckEntryList.add(new AlertCheckEntry(alertIdList.get(i),
                    autoTestId.get(i),
                    matchScoreList.get(i),
                    subjectNameList.get(i),
                    subjectIdList.get(i),
                    listNameList.get(i),
                    checkNameList.get(i),
                    allMatchDataList.get(i),
                    sourceSystemDataList.get(i),
                    watchlistIndexList.get(i),
                    matchReasonList.get(i)
            ));
        }
        scenarioDataContainer.putAlertCheckEntries(alertCheckEntryList);
    }

    public LinkedHashMap<String, String> getMapOfCountryCodesAndNamesFromDb() {
        String query = "SELECT \n"
                + "  c.country_code as country_code,\n"
                + "  c.country_name as country_name\n"
                + " FROM country c\n";
        netRevealDatabase.loadQueryResultSet(query);

        ArrayList<String> countryCodeList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "country_code");
        ArrayList<String> countryNameList = netRevealDatabase.getSingleColumnValuesFromResultSet(
                "country_name");

        LinkedHashMap<String, String> countryCodesAndNamesMap = new LinkedHashMap<>();
        for (int i = 0; i < countryCodeList.size(); i++) {
            countryCodesAndNamesMap.put(countryCodeList.get(i), countryNameList.get(i));
        }
        return countryCodesAndNamesMap;
    }

}