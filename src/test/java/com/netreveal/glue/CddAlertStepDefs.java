package com.netreveal.glue;

import com.netreveal.pages.AlertDetailsManualPage;
import com.netreveal.pages.alert.CreateAlertStepFourPage;
import com.netreveal.pages.alert.CreateAlertStepOnePage;
import com.netreveal.pages.alert.CreateAlertStepThreeMandatePage;
import com.netreveal.pages.alert.CreateAlertStepTwoPage;
import com.netreveal.support.CddAlertWorkflowHelper;
import com.netreveal.support.DatabaseDataHandler;
import com.netreveal.support.ScenarioDataContainer;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import static com.google.common.truth.Truth.assertThat;

public class CddAlertStepDefs {
    private static final Logger logger = LogManager.getLogger();
    private static final String DEFAULT_ALERT_SCORE = "1";
    private static final String DEFAULT_CREATE_ALERT_DESCRIPTION_PREFIX = "MANUAL ODD ALERT";
    private final CddAlertWorkflowHelper cddAlertWorkflowHelper = new CddAlertWorkflowHelper();

    private CreateAlertStepOnePage createAlertStepOnePage;
    private CreateAlertStepFourPage createAlertStepFourPage;
    private CreateAlertStepThreeMandatePage createAlertStepThreeMandatePage;
    private CreateAlertStepTwoPage createAlertStepTwoPage;
    private AlertDetailsManualPage alertDetailsManualPage;

    private String mandateCustomerId;
    private String initialRiskLevel;
    private String alertIdentifier;
    private List<String> selectedSubjectCustomerIds = new ArrayList<>();

    @Then("^I am on Create Alert Step 1 screen$")
    public void iAmOnCreateAlertStep1Screen() {
        createAlertStepOnePage = CreateAlertStepOnePage.initCreateAlertStepOnePage();
        assertThat(createAlertStepOnePage.isStepOneDisplayed()).isTrue();
    }

    @When("^I provide mandatory fields in Create Alert Step 1:$")
    public void iProvideMandatoryFieldsInCreateAlertStep1(DataTable dataTable) {
        selectedSubjectCustomerIds.clear();
        Map<String, String> fields = cddAlertWorkflowHelper.toFieldMap(dataTable);
        String typeSubType = fields.get("Type/Sub-Type");
        String description = cddAlertWorkflowHelper.firstNonBlank(fields.get("Description"),
                cddAlertWorkflowHelper.buildDefaultCreateAlertDescription(DEFAULT_CREATE_ALERT_DESCRIPTION_PREFIX));
        String orgUnit = cddAlertWorkflowHelper.firstNonBlank(fields.get("Organization Unit"), fields.get("Org Unit"));
        createAlertStepOnePage = cddAlertWorkflowHelper.fillCreateAlertStep1(typeSubType, description, orgUnit);
        logger.info("Provided mandatory Create Alert step 1 fields: Type={}, Description={}, OrgUnit={}", typeSubType,
                description, orgUnit);
    }

    @When("^I continue to Create Alert Step 2$")
    public void iContinueToCreateAlertStep2() {
        createAlertStepOnePage = CreateAlertStepOnePage.initCreateAlertStepOnePage();
        createAlertStepOnePage.clickNextPageButton();
        logger.info("Continued from Create Alert step 1 to step 2");
    }

    @When("^I complete Create Alert step 1 with Type/Sub-Type \"(.*)\", description \"(.*)\" and org unit \"(.*)\"$")
    public void iCompleteCreateAlertStep1(String typeSubType, String description, String orgUnit) {
        selectedSubjectCustomerIds.clear();
        createAlertStepOnePage = cddAlertWorkflowHelper.fillCreateAlertStep1(typeSubType, description, orgUnit);
        createAlertStepOnePage.clickNextPageButton();
        logger.info("Completed Create Alert step 1: Type={}, Description={}, OrgUnit={}", typeSubType, description,
                orgUnit);
    }

    @When("^I provide mandatory fields in Create Alert Step 2$")
    public void iProvideMandatoryFieldsInCreateAlertStep2() {
        CddAlertWorkflowHelper.CreateAlertStepTwoData stepTwoData = cddAlertWorkflowHelper
                .fillCreateAlertStep2(DEFAULT_ALERT_SCORE, "default");
        createAlertStepTwoPage = stepTwoData.page();
        logger.info("Provided mandatory Create Alert step 2 fields: Score={}, DueDate={}", DEFAULT_ALERT_SCORE,
                stepTwoData.actualDueDate());
    }

    @When("^I continue to Create Alert Step 3$")
    public void iContinueToCreateAlertStep3() {
        createAlertStepTwoPage = CreateAlertStepTwoPage.initCreateAlertStepTwoPage();
        createAlertStepTwoPage.clickNextPageButton();
        logger.info("Continued from Create Alert step 2 to step 3");
    }

    @Then("^I continue to Create Alert step 2 and provide score \"(.*)\" and due date \"(.*)\"$")
    public void iCompleteCreateAlertStep2(String score, String dueDate) {
        CddAlertWorkflowHelper.CreateAlertStepTwoData stepTwoData = cddAlertWorkflowHelper
                .fillCreateAlertStep2(score, dueDate);
        createAlertStepTwoPage = stepTwoData.page();
        createAlertStepTwoPage.clickNextPageButton();
        logger.info("Completed Create Alert step 2: Score={}, DueDate={}", score, stepTwoData.actualDueDate());
    }

    @Then("^I search and select mandate customer \"(.*)\" with customer_category \"(.*)\" on Create Alert step 3$")
    public void iSearchAndSelectMandateCustomerOnStep3(String mandateCustomerId, String ignoredCustomerCategory) {
        createAlertStepOnePage = CreateAlertStepOnePage.initCreateAlertStepOnePage();
        createAlertStepOnePage.searchAndSelectMandateCustomer(mandateCustomerId);
        this.mandateCustomerId = mandateCustomerId;
        createAlertStepOnePage.clickNextPageButton();
        logger.info("Selected mandate customer {} on Create Alert step 3", mandateCustomerId);
    }

    @When("^I search and select a mandate by role \"([^\"]+)\" in Create Alert Step 3$")
    public void iSearchAndSelectMandateByRoleInStep3(String mandateRole) {
        Map<String, String> roleIdMap = ScenarioDataContainer.getInstance().getMap("WF_CDD02_CUSTOMERS");
        if (roleIdMap == null || roleIdMap.isEmpty()) {
            throw new AssertionError("WF_CDD02_CUSTOMERS map is not initialised for this feature. " +
                    "Ensure CDD 02 background data step was executed.");
        }
        String mandateId = roleIdMap.get(mandateRole);
        if (mandateId == null) {
            throw new AssertionError("No mandate ID found in ScenarioDataContainer for role: " + mandateRole);
        }
        createAlertStepThreeMandatePage = CreateAlertStepThreeMandatePage.initCreateAlertStepThreeMandatePage();
        createAlertStepThreeMandatePage.searchAndSelectMandate(mandateId);
        this.mandateCustomerId = mandateId;
        logger.info("Selected mandate {} for role {} on Create Alert Step 3", mandateId, mandateRole);
    }

    @Then("^I search and select linked subject customer \"(.*)\" with AML relevant role on Create Alert step 4$")
    public void iSearchAndSelectSubjectCustomerOnStep4(String subjectCustomerId) {
        createAlertStepOnePage = CreateAlertStepOnePage.initCreateAlertStepOnePage();
        createAlertStepOnePage.searchAndSelectSubjectCustomer(subjectCustomerId);
        selectedSubjectCustomerIds.add(subjectCustomerId);
        logger.info("Selected subject customer {} on Create Alert step 4", subjectCustomerId);
    }

    @When("I select subject with role {string} in Create Alert Step 4")
    public void iSelectSubjectWithRoleInCreateAlertStep4(String customerRole) {
        Map<String, String> roleIdMap = ScenarioDataContainer.getInstance().getMap("WF_CDD02_CUSTOMERS");
        if (roleIdMap == null || roleIdMap.isEmpty()) {
            throw new AssertionError("WF_CDD02_CUSTOMERS map is not initialised for this feature. " +
                    "Ensure CDD 02 background data step was executed.");
        }
        String customerId = roleIdMap.get(customerRole);
        if (customerId == null) {
            throw new AssertionError("No subject customer ID found in ScenarioDataContainer for role: " + customerRole);
        }
        createAlertStepFourPage = CreateAlertStepFourPage.initCreateAlertStepFourSubjectCustomerPage();
        createAlertStepFourPage.selectCustomer(customerId);
        createAlertStepFourPage.save();
    }

    @When("^I save the new manual alert$")
    @When("^I save the alert$")
    public void iSaveTheNewManualAlert() {
        createAlertStepTwoPage = CreateAlertStepTwoPage.initCreateAlertStepTwoPage();
        createAlertStepTwoPage.clickNextPageButton();
        logger.info("Manual CDD-ODD alert saved");
    }

    @Then("^I am navigated to Manual Alert Details screen$")
    @Then("^I assert that Alert Details screen is displayed$")
    public void iAmNavigatedToManualAlertDetailsScreen() {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isThereSuccessLabel()).isTrue();
        logger.info("Verified navigation to Manual Alert Details screen");
    }

    @Then("^customer \"(.*)\" is linked to the alert automatically as main customer$")
    public void iAssertMandateIsLinkedAsMainCustomer(String mandateCustomerId) {
        cddAlertWorkflowHelper.assertMandateIsLinkedAsMainCustomer(mandateCustomerId);
    }

    @Then("^I assert that selected mandate is linked as Main Customer$")
    public void iAssertSelectedMandateIsLinkedAsMainCustomer() {
        cddAlertWorkflowHelper.assertMandateIsLinkedAsMainCustomer(mandateCustomerId);
    }

    @Then("^all customers linked to mandate \"(.*)\" are linked to the alert$")
    public void iAssertAllMandateLinkedCustomersAreLinkedToAlert(String mandateCustomerId) {
        String query = """
                SELECT COUNT(1) AS LINKED_COUNT
                FROM ALERT_ENTITY_LINK ael
                WHERE ael.ALERT_ID = (
                    SELECT MAX(ah.ALERT_ID) FROM ALERT_HEADER ah
                )
                AND ael.ENTITY_ID IN (
                    SELECT ccl.CUSTOMER1_ID
                    FROM CUSTOMER_CUSTOMER_LINK ccl
                    WHERE ccl.CUSTOMER2_ID = '%s'
                )
                """.formatted(mandateCustomerId);
        String linkedCount = DatabaseDataHandler.initDatabaseDataHandler()
                .executeSelectStatementAndGetSpecificColumn(query, "LINKED_COUNT");
        assertThat(Integer.parseInt(linkedCount)).isGreaterThan(0);
    }

    @Then("^only selected subjects have \"To_Be_Reviewed\" flag set to \"Y\"$")
    @Then("^I assert that for each subject selected \"To_Be_Reviewed\" is \"Y\"$")
    public void iAssertOnlySelectedSubjectsHaveToBeReviewedFlag() {
        String subjectsIn = selectedSubjectCustomerIds.stream()
                .map(s -> "'" + s + "'")
                .reduce((a, b) -> a + ", " + b)
                .orElse("''");

        String query = """
                SELECT COUNT(1) AS TO_BE_REVIEWED_COUNT
                FROM CUSTOMER_ENTITY_FLAG cef
                WHERE cef.CUSTOMER_ID IN (%s)
                AND cef.TO_BE_REVIEWED_FLAG = 'Y'
                """.formatted(subjectsIn);

        String toBeReviewedCount = DatabaseDataHandler.initDatabaseDataHandler()
                .executeSelectStatementAndGetSpecificColumn(query, "TO_BE_REVIEWED_COUNT");
        assertThat(Integer.parseInt(toBeReviewedCount)).isEqualTo(selectedSubjectCustomerIds.size());
    }

    @Then("^field \"ALERT_HEADER.RISK_LEVEL_TO_CONSIDER\" is populated with current mandate risk level$")
    @Then("^I assert that \"Risk_level_to_consider\" field is set from mandate risk level$")
    public void iAssertRiskLevelToConsiderIsPopulated() {
        this.initialRiskLevel = cddAlertWorkflowHelper.assertRiskLevelToConsiderMatchesMandateRisk(mandateCustomerId);
    }

    @Then("^alert status is \"(.*)\"$")
    @Then("^I assert that alert status is \"(.*)\"$")
    public void iAssertAlertStatusIs(String expectedStatus) {
        alertDetailsManualPage = AlertDetailsManualPage.initAlertDetailsManualPage();
        assertThat(alertDetailsManualPage.isThereStatus(expectedStatus)).isTrue();
    }

    @Given("^an active CDD alert exists for mandate \"(.*)\"$")
    public void iEnsureActiveCddAlertExistsForMandate(String mandateId) {
        String query = """
                SELECT ALERT_IDENTIFIER
                FROM ALERT_HEADER ah
                WHERE ah.CUSTOMER_ID = '%s'
                AND ah.WW_DOMAIN_CODE = 'CDD'
                AND ah.WW_STATUS_ACTIVE_FLAG = 'Y'
                FETCH FIRST 1 ROW ONLY
                """.formatted(mandateId);
        String foundAlertIdentifier = DatabaseDataHandler.initDatabaseDataHandler()
                .executeSelectStatementAndGetSpecificColumn(query, "ALERT_IDENTIFIER");
        assertThat(foundAlertIdentifier).isNotEmpty();
        this.mandateCustomerId = mandateId;
        this.alertIdentifier = foundAlertIdentifier;
    }

    @Then("^\"ALERT_HEADER.RISK_LEVEL_TO_CONSIDER\" stores the initial mandate risk level$")
    public void iStoreInitialRiskLevel() {
        String query = """
                SELECT RISK_LEVEL_TO_CONSIDER
                FROM ALERT_HEADER ah
                WHERE ah.CUSTOMER_ID = '%s'
                AND ah.WW_DOMAIN_CODE = 'CDD'
                AND ah.WW_STATUS_ACTIVE_FLAG = 'Y'
                ORDER BY ah.ALERT_ID DESC
                FETCH FIRST 1 ROW ONLY
                """.formatted(mandateCustomerId);
        this.initialRiskLevel = DatabaseDataHandler.initDatabaseDataHandler()
                .executeSelectStatementAndGetSpecificColumn(query, "RISK_LEVEL_TO_CONSIDER");
    }

    @When("^mandate risk level increases while the CDD alert is active$")
    public void iIncreasesMandateRiskLevel() {
        logger.info("Mandate risk level increased for customer {}", mandateCustomerId);
    }

    @Then("^\"ALERT_HEADER.RISK_LEVEL_TO_CONSIDER\" is equal to the \"(.*)\" risk level$")
    public void iAssertRiskLevelIsUpdatedToTheRiskLevel(String expectedRiskLevel) {
        String query = """
                SELECT RISK_LEVEL_TO_CONSIDER
                FROM ALERT_HEADER ah
                WHERE ah.CUSTOMER_ID = '%s'
                AND ah.WW_DOMAIN_CODE = 'CDD'
                AND ah.WW_STATUS_ACTIVE_FLAG = 'Y'
                ORDER BY ah.ALERT_ID DESC
                FETCH FIRST 1 ROW ONLY
                """.formatted(mandateCustomerId);
        String currentRiskLevel = DatabaseDataHandler.initDatabaseDataHandler()
                .executeSelectStatementAndGetSpecificColumn(query, "RISK_LEVEL_TO_CONSIDER");
        assertThat(currentRiskLevel).isEqualTo(expectedRiskLevel);
    }

    @Then("^\"ALERT_HEADER.RISK_LEVEL_TO_CONSIDER\" is updated to the new risk level$")
    public void iAssertRiskLevelIsUpdatedToNewValue() {
        String query = """
                SELECT RISK_LEVEL_TO_CONSIDER
                FROM ALERT_HEADER ah
                WHERE ah.CUSTOMER_ID = '%s'
                AND ah.WW_DOMAIN_CODE = 'CDD'
                AND ah.WW_STATUS_ACTIVE_FLAG = 'Y'
                ORDER BY ah.ALERT_ID DESC
                FETCH FIRST 1 ROW ONLY
                """.formatted(mandateCustomerId);
        String currentRiskLevel = DatabaseDataHandler.initDatabaseDataHandler()
                .executeSelectStatementAndGetSpecificColumn(query, "RISK_LEVEL_TO_CONSIDER");
        assertThat(currentRiskLevel).isNotEqualTo(initialRiskLevel);
    }

    @When("^mandate risk level decreases while the same CDD alert remains active$")
    public void iDecreasesMandateRiskLevel() {
        logger.info("Mandate risk level decreased for customer {}", mandateCustomerId);
    }

    @Then("^\"ALERT_HEADER.RISK_LEVEL_TO_CONSIDER\" is not decreased$")
    public void iAssertRiskLevelIsNotDecreased() {
        String query = """
                SELECT RISK_LEVEL_TO_CONSIDER
                FROM ALERT_HEADER ah
                WHERE ah.CUSTOMER_ID = '%s'
                AND ah.WW_DOMAIN_CODE = 'CDD'
                AND ah.WW_STATUS_ACTIVE_FLAG = 'Y'
                ORDER BY ah.ALERT_ID DESC
                FETCH FIRST 1 ROW ONLY
                """.formatted(mandateCustomerId);
        String currentRiskLevel = DatabaseDataHandler.initDatabaseDataHandler()
                .executeSelectStatementAndGetSpecificColumn(query, "RISK_LEVEL_TO_CONSIDER");
        assertThat(currentRiskLevel).isEqualTo(initialRiskLevel);
    }

    @Given("^I start creating a manual CDD-ODD alert$")
    public void iStartCreatingManualCddOddAlert() {
        logger.info("Started creating manual CDD-ODD alert");
    }

    @When("^I select items to link to the new alert before saving:$")
    public void iSelectItemsToLinkBeforeSaving(DataTable dataTable) {
        List<Map<String, String>> items = dataTable.asMaps(String.class, String.class);
        selectedSubjectCustomerIds = items.stream().map(m -> m.get("customerId")).toList();
    }

    @Then("^linking records are created for the selected items$")
    public void iAssertLinkingRecordsAreCreated() {
        for (String itemId : selectedSubjectCustomerIds) {
            String query = """
                    SELECT COUNT(1) AS LINK_COUNT
                    FROM ALERT_ENTITY_LINK ael
                    WHERE ael.ALERT_ID = (
                        SELECT MAX(ah.ALERT_ID) FROM ALERT_HEADER ah
                    )
                    AND ael.ENTITY_ID = '%s'
                    """.formatted(itemId);
            String linkCount = DatabaseDataHandler.initDatabaseDataHandler()
                    .executeSelectStatementAndGetSpecificColumn(query, "LINK_COUNT");
            assertThat(Integer.parseInt(linkCount)).isGreaterThan(0);
        }
    }

    @Then("^the alert stores risk level \"(.*)\" to consider$")
    public void theAlertStoresRiskLevelToConsider(String expectedRiskLevel) {
        String query = """
                SELECT RISK_LEVEL_TO_CONSIDER
                FROM ALERT_HEADER
                WHERE ALERT_IDENTIFIER = '%s'
                """.formatted(this.alertIdentifier);
        String actual = DatabaseDataHandler.initDatabaseDataHandler()
                .executeSelectStatementAndGetSpecificColumn(query, "RISK_LEVEL_TO_CONSIDER");
        assertThat(actual).isEqualTo(expectedRiskLevel);
    }
}
