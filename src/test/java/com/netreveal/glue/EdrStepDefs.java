package com.netreveal.glue;

import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.When;

import java.util.List;
import java.util.stream.Collectors;

public class EdrStepDefs extends BaseStepDefs {

    @When("^I build massive closure feed for mandates and save it to \"([^\"]*)\":$")
    public void iBuildMassiveClosureFeedForMandatesAndSaveItTo(String outputPathPattern, DataTable mandatesTable) {
        List<String> candidateMandates = mandatesTable.asLists(String.class).stream()
                .map(row -> row.isEmpty() ? "" : String.valueOf(row.get(0)).trim())
                .filter(value -> !(value.isBlank() || "mandateCustomerId".equalsIgnoreCase(value)))
                .collect(Collectors.toList());

        String content = buildClosureFeedContent(candidateMandates);
        int alertCount = content.isBlank() ? 0 : (int) content.lines().filter(line -> !line.isBlank()).count();

        String endofday = utils.getVariable("endofday");
        String resolvedPath = endofday == null ? outputPathPattern : outputPathPattern.replace("YYYYMMDD", endofday);
        int lastSlash = resolvedPath.lastIndexOf('/');
        String dir = lastSlash >= 0 ? resolvedPath.substring(0, lastSlash) : ".";
        String fileName = lastSlash >= 0 ? resolvedPath.substring(lastSlash + 1) : resolvedPath;
        testDataHandler.createNewFile(dir, fileName, content);
        if (candidateMandates.isEmpty()) {
            logger.info("No mandates provided. Created empty closure feed at {}", resolvedPath);
        } else if (alertCount == 0) {
            logger.info("No active CDD alerts found for mandates={}. Created empty closure feed at {}",
                    candidateMandates, resolvedPath);
        } else {
            logger.info("Built UPDATE_ALERT closure feed for mandates={} alertCount={} at {}",
                    candidateMandates, alertCount, resolvedPath);
        }
    }


    private String buildClosureFeedContent(List<String> candidateMandates) {
        if (candidateMandates.isEmpty()) {
            return "";
        }

        String inClause = candidateMandates.stream()
                .map(this::escapeSql)
                .map(value -> "'" + value + "'")
                .collect(Collectors.joining(","));

        String query = """
                SELECT COALESCE(
                    LISTAGG(
                        ah.ALERT_IDENTIFIER || '|' || c.ORGUNIT_CODE || '||Y',
                        CHR(10)
                    ) WITHIN GROUP (ORDER BY ah.CUSTOMER_ID, ah.ALERT_ID),
                    ''
                ) AS FEED_CONTENT
                FROM ALERT_HEADER ah
                JOIN CUSTOMERS c ON c.CUSTOMER_ID = ah.CUSTOMER_ID
                WHERE ah.CUSTOMER_ID IN (%s)
                AND ah.WW_DOMAIN_CODE = 'CDD'
                AND ah.WW_STATUS_ACTIVE_FLAG = 'Y'
                """.formatted(inClause);

        String result = db().executeSelectStatementAndGetSpecificColumn(query, "FEED_CONTENT");
        return "0".equals(result) ? "" : result + (result.endsWith("\n") || result.isBlank() ? "" : "\n");
    }

    private String escapeSql(String value) {
        return value == null ? "" : value.replace("'", "''");
    }
}
