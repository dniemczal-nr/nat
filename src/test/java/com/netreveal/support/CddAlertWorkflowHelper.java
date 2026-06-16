package com.netreveal.support;

import com.netreveal.pages.alert.CreateAlertStepOnePage;
import com.netreveal.pages.alert.CreateAlertStepTwoPage;
import io.cucumber.datatable.DataTable;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import static com.google.common.truth.Truth.assertThat;


public class CddAlertWorkflowHelper {
    private final Utils utils = new Utils();

    public CreateAlertStepOnePage fillCreateAlertStep1(String typeSubType, String description, String orgUnit) {
        CreateAlertStepOnePage stepOnePage = CreateAlertStepOnePage.initCreateAlertStepOnePage();
        stepOnePage.fillAlertDescription(description);
        stepOnePage.selectType(typeSubType);
        stepOnePage.selectOrgUnit(orgUnit);
        return stepOnePage;
    }

    public CreateAlertStepTwoData fillCreateAlertStep2(String score, String dueDate) {
        CreateAlertStepTwoPage stepTwoPage = CreateAlertStepTwoPage.initCreateAlertStepTwoPage();
        stepTwoPage.fillScore(score);
        String actualDueDate = isBlank(dueDate) || dueDate.equals("default") ? utils.getSampleDueDate() : dueDate;
        stepTwoPage.fillDueDate(actualDueDate);
        return new CreateAlertStepTwoData(stepTwoPage, actualDueDate);
    }

    public Map<String, String> toFieldMap(DataTable dataTable) {
        Map<String, String> fields = new HashMap<>();
        List<Map<String, String>> rows = dataTable.asMaps(String.class, String.class);
        for (Map<String, String> row : rows) {
            fields.put(row.get("field"), row.get("value"));
        }
        return fields;
    }

    public String buildDefaultCreateAlertDescription(String prefix) {
        return prefix + " " + System.currentTimeMillis();
    }

    public String firstNonBlank(String... values) {
        for (String value : values) {
            if (!isBlank(value)) {
                return value;
            }
        }
        return null;
    }

    public void assertMandateIsLinkedAsMainCustomer(String mandateCustomerId) {
        assertThat(mandateCustomerId).isNotNull();
        String query = """
                SELECT COUNT(1) AS MAIN_COUNT
                FROM ALERT_ENTITY_LINK ael
                WHERE ael.ALERT_ID = (
                    SELECT MAX(ah.ALERT_ID) FROM ALERT_HEADER ah
                )
                AND ael.ENTITY_ID = '%s'
                AND ael.IS_MAIN_FLAG = 'Y'
                """.formatted(mandateCustomerId);
        String mainCount = DatabaseDataHandler.initDatabaseDataHandler()
                .executeSelectStatementAndGetSpecificColumn(query, "MAIN_COUNT");
        assertThat(Integer.parseInt(mainCount)).isGreaterThan(0);
    }

    public String assertRiskLevelToConsiderMatchesMandateRisk(String mandateCustomerId) {
        assertThat(mandateCustomerId).isNotNull();

        String riskToConsiderQuery = """
                SELECT RISK_LEVEL_TO_CONSIDER
                FROM ALERT_HEADER ah
                WHERE ah.CUSTOMER_ID = '%s'
                AND ah.ALERT_ID = (
                    SELECT MAX(alert_id) FROM ALERT_HEADER WHERE CUSTOMER_ID = '%s'
                )
                """.formatted(mandateCustomerId, mandateCustomerId);
        String mandateRiskQuery = """
                SELECT CUSTOMER_CDD_RISK
                FROM ALERT_HEADER ah
                WHERE ah.CUSTOMER_ID = '%s'
                AND ah.ALERT_ID = (
                    SELECT MAX(alert_id) FROM ALERT_HEADER WHERE CUSTOMER_ID = '%s'
                )
                """.formatted(mandateCustomerId, mandateCustomerId);

        String riskToConsider = DatabaseDataHandler.initDatabaseDataHandler()
                .executeSelectStatementAndGetSpecificColumn(riskToConsiderQuery, "RISK_LEVEL_TO_CONSIDER");
        String mandateRisk = DatabaseDataHandler.initDatabaseDataHandler()
                .executeSelectStatementAndGetSpecificColumn(mandateRiskQuery, "CUSTOMER_CDD_RISK");

        assertThat(riskToConsider).isNotNull();
        assertThat(mandateRisk).isNotNull();
        assertThat(riskToConsider).isEqualTo(mandateRisk);
        return riskToConsider;
    }

    private boolean isBlank(String value) {
        return value == null || value.trim().isEmpty();
    }

    public record CreateAlertStepTwoData(CreateAlertStepTwoPage page, String actualDueDate) {
    }
}


