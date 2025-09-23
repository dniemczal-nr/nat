package com.netreveal.glue;

import com.google.common.base.Splitter;
import com.netreveal.pages.alert.WlmTfRtSwiftMessageParsedFields;
import com.netreveal.pages.menuItems.watchlistManager.AdHocLookupPage;
import com.netreveal.pages.menuItems.watchlistManager.SendTestMessageWlmPage;
import com.netreveal.pages.menuItems.watchlistManager.administration.ModelRepositoryPage;
import com.netreveal.support.*;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import static com.google.common.truth.Truth.assertThat;
import static com.google.common.truth.Truth.assertWithMessage;

public class WatchlistManagerStepDefs {

    private static final Logger logger = LogManager.getLogger();
    private AdHocLookupPage adHocLookupPage;
    private ModelRepositoryPage modelRepositoryPage;
    private ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();
    private Utils utils = new Utils();
    private SendTestMessageWlmPage sendTestMessageWlmPage;
    private TestDataHandler testDataHandler = new TestDataHandler();

    @When("^I change the data source on test message screen to \"([^\"]+)\"$")
    public void iChangeTheDataSourceOnTestMessageScreenTo(String dataSource) {
        sendTestMessageWlmPage = SendTestMessageWlmPage.initSendTestMessageWlmPage();
        sendTestMessageWlmPage.selectDataSourceDropdown(dataSource);
    }

    @When("^I read the swift message from file \"([^\"]+)\"$")
    public void iReadTheSwiftMessageFromFile(String filename) {
        String swiftMessage = testDataHandler.readLocalFile(filename);
        CommonDataHolder.getInstance().setMtMessage(swiftMessage);
    }

    @When("^I enter the swift message to the message text area$")
    public void iEnterTheSwiftMessageToTheMessageTextArea() {
        sendTestMessageWlmPage = SendTestMessageWlmPage.initSendTestMessageWlmPage();
        sendTestMessageWlmPage.enterSwiftMessageToTextArea(CommonDataHolder.getInstance().getMtMessage());
    }

    @When("^I submit the test message wlm$")
    public void iSubmitTheTestMessageWlm() {
        sendTestMessageWlmPage = SendTestMessageWlmPage.initSendTestMessageWlmPage();
        sendTestMessageWlmPage.clickSubmitButton();
    }

    @Then("I read and remember all of the parsed fields")
    public void iReadAndRememberAllOfTheParsedFields() {
        sendTestMessageWlmPage = SendTestMessageWlmPage.initSendTestMessageWlmPage();
        sendTestMessageWlmPage.readAndRememberAllParsedFields();
    }

    @Then("I read and remember all of the parsed fields on the alert page")
    public void iReadAndRememberAllOfTheParsedFieldsOnTheAlertPage() {
        WlmTfRtSwiftMessageParsedFields.initWlmTfRtAlDetSwiftEimIntMatchFileAuditNoteEmailSection().enterParsedFieldsSection().fetchAndStoreParsedFields();
    }

    @Then("I read and print all of the parsed fields")
    public void iReadAndPrintAllOfTheParsedFields() {
        sendTestMessageWlmPage = SendTestMessageWlmPage.initSendTestMessageWlmPage();
        sendTestMessageWlmPage.readAndPrintAllParsedFields();
    }

    @Then("I verify that the expected fields are present")
    public void iVerifyThatTheExpectedFieldsArePresent(List<String> expectedFieldTable) {
        for (String expectedField : expectedFieldTable.get(0).split(",")) {
            logger.debug("Expected field: " + expectedField);
            String key = expectedField.split(":")[0].trim();
            String value = expectedField.split(":")[1].trim();
            logger.debug("Expected key: " + key);
            logger.debug("Expected value: " + value);
            logger.debug("Actual values for that key: " + CommonDataHolder.getInstance().getParsedFields().get(key));
            // This should not be needed, because we don't expect to have the key without any value assigned.
            // However, I'll keep that commented out for now. If we need to add it, we can uncomment it.
            // assertThat(CommonDataHolder.getInstance().getParsedFields().containsKey(key)).isTrue();
            assertThat(CommonDataHolder.getInstance().getParsedFields().get(key)).contains(value);
        }
    }

    @Then("^I verify that the fields expected in the \"(.*)\" are present$")
    public void iVerifyThatTheFieldsExpectedInTheArePresent(String fileName) {
        String messageType = DatasourceInformationReader.getMessageTypeFromFilename(fileName);
        Map<String, List<String>> expectedFields =
                DatasourceInformationReader.getRequiredFieldsForMessageType(messageType);
        Map<String, String> parsedFields = CommonDataHolder.getInstance().getParsedFields();
        List<String> mismatches = new ArrayList<>();

        for (Map.Entry<String, List<String>> entry : expectedFields.entrySet()) {
            String key = entry.getKey();
            List<String> expectedValues = entry.getValue();

            String actualValue = parsedFields.get(key);
            logger.debug("Checking field '{}'. Expected values: {}, Actual value: {}", key, expectedValues,
                    actualValue);

            // Check if the field exists
            if (!parsedFields.containsKey(key)) {
                String error = String.format("Key '%s' not found in parsed fields", key);
                logger.warn(error);
                logger.warn("Expected value was: {}", expectedValues);
                mismatches.add(error);
                continue;
            }

            // Check if the value is not null
            if (actualValue == null) {
                String error = String.format("Value for key '%s' is null, expected values: %s", key, expectedValues);
                logger.warn(error);
                mismatches.add(error);
                continue;
            }

            // Check if all expected values are present
            for (String expectedValue : expectedValues) {
                if (!actualValue.contains(expectedValue)) {
                    String error = String.format("Missing value for key '%s'. Expected value '%s' not found in actual" +
                                                 " value: '%s'", key, expectedValue, actualValue);
                    logger.warn(error);
                    mismatches.add(error);
                }
            }
        }

        // Final assertion checking all mismatches
        if (!mismatches.isEmpty()) {
            String errorMessage = String.format("Found %d field verification failures:%n%s", mismatches.size(),
                    String.join("\n", mismatches));
            assertWithMessage(errorMessage).that(mismatches).isEmpty();
        }
    }

    @When("^I change Data Source to \"(.*)\" on Ad Hoc Lookup Page$")
    public void iChangeDataSourceToOnAdHocLookupPage(String dataSource) {
        adHocLookupPage = AdHocLookupPage.initAdHocLookupPage();
        adHocLookupPage.changeDataSourceTo(dataSource);
    }

    @When("^I change Processing Group to \"(.*)\" on Ad Hoc Lookup Page$")
    public void iChangeProcessingGroupToOnAdHocLookupPage(String processingGroup) {
        adHocLookupPage = AdHocLookupPage.initAdHocLookupPage();
        adHocLookupPage.changeProcessingGroupTo(processingGroup);
    }

    @When("^I enter following values to datasource fields on Ad Hoc Lookup Page: \"(.*)\"$")
    public void iEnterFollowingValuesToDatasourceFieldsOnAdHocLookupPage(String sMap) {
        adHocLookupPage = AdHocLookupPage.initAdHocLookupPage();
        Map<String, String> fieldsValues = Splitter.on(",").withKeyValueSeparator(":").split(sMap);
        adHocLookupPage.enterValuesToDataSourceFields(fieldsValues);
    }

    @When("I click first Alert Icon in result table on Ad Hoc Lookup Page")
    public void iClickFirstAlertIconInResultTableOnAdHocLookupPage() {
        adHocLookupPage = AdHocLookupPage.initAdHocLookupPage();
        adHocLookupPage.openFirstGeneratedAlertPopUp();
    }

    @When("I process values {string} storing alerts on Ad Hoc Lookup Page")
    public void iProcessValuesWithoutStoringAlertsOnAdHocLookupPage(String with) {
        adHocLookupPage = AdHocLookupPage.initAdHocLookupPage();
        if (with.equals("with")) {
            adHocLookupPage.selectStoreAlertOptionAndPerform("Yes");
        } else {
            adHocLookupPage.selectStoreAlertOptionAndPerform("No");
        }
    }

    @When("I create Snapshot with name {string} and remember model name on Model Repository Page")
    public void iCreateSnapshotWithNameAndRememberModelNameOnModelRepositoryPage(String snapshotName) {
        modelRepositoryPage = ModelRepositoryPage.initModelRepositoryPage();
        modelRepositoryPage.clickCreateSnapshotButton();
        String testText = utils.getTextWithUniqueTimestamp(snapshotName);
        scenarioDataContainer.putValue("modelName", testText);
        modelRepositoryPage.fillModelNameTextFieldInCreateSnapshotPopup(testText);
        modelRepositoryPage.fillDescriptionTextFieldInCreateSnapshotPopup("Description: " + testText);
        modelRepositoryPage.clickSaveButtonInCreationPopup();
    }

    @When("I create Processing Group with name {string} on Model Repository Page")
    public void iCreateProcessingGroupWithNameOnModelRepositoryPage(String processingGroupName) {
        modelRepositoryPage = ModelRepositoryPage.initModelRepositoryPage();
        modelRepositoryPage.clickCreateProcessingGroupButton();
        String testText = utils.getTextWithUniqueTimestamp("Test");
        modelRepositoryPage.fillProcessingGroupNameField(processingGroupName);
        modelRepositoryPage.fillProcessingGroupDescriptionTextField("Processing group for 2nd node (created by " + testText + ")");
        modelRepositoryPage.clickSaveButtonInCreationPopup();
    }

    @Then("I publish first Processing Group choosing remembered model on Model Repository Page")
    public void iPublishFirstProcessingGroupWithRememberedModelOnModelRepositoryPage() {
        modelRepositoryPage = ModelRepositoryPage.initModelRepositoryPage();
        boolean isPublished = false;
        int attempts = 300;
        while (!isPublished && attempts > 0) {
            modelRepositoryPage.waitFor("1");
            isPublished = modelRepositoryPage.publishModelToFirstProcessingGroup(scenarioDataContainer.getValue(
                    "modelName"));
            if (!isPublished) {
                modelRepositoryPage.logThatPublicationIsNotDone(--attempts, scenarioDataContainer.getValue("modelName"
                ));
            }
        }
    }

    @Then("I publish {string} Processing Group with remembered model on Model Repository Page")
    public void iPublishProcessingGroupWithRememberedModelOnModelRepositoryPage(String processingGroupName) {
        modelRepositoryPage = ModelRepositoryPage.initModelRepositoryPage();
        boolean isPublished = false;
        int attempts = 300;
        while (!isPublished && attempts > 0) {
            modelRepositoryPage.waitFor("1");
            isPublished = modelRepositoryPage.publishModelToProcessingGroup(scenarioDataContainer.getValue("modelName"
            ), processingGroupName);
            if (!isPublished) {
                modelRepositoryPage.logThatPublicationIsNotDone(--attempts, scenarioDataContainer.getValue("modelName"
                ));
            }
        }
    }

    @Then("^I assert that at least one alert was created on Ad Hoc Lookup Page$")
    public void iAssertThatAtLeastOneAlertWasCreatedOnAdHocLookupPage() {
        adHocLookupPage = AdHocLookupPage.initAdHocLookupPage();
        assertThat(adHocLookupPage.getNumberOfCreatedAlerts()).isGreaterThan(0);
    }

    @Then("I assert that I see the Alert link on List Of Alerts on Ad Hoc Lookup Page")
    public void iAssertThatISeeTheAlertLinkOnListOfAlertsOnAdHocLookupPage() {
        adHocLookupPage = AdHocLookupPage.initAdHocLookupPage();
        assertThat(adHocLookupPage.isAlertLinkVisibleOnListOfAlertsPopup()).isTrue();
    }

    @Then("I assert that value {string} is contained in Matches column on Ad Hoc Lookup Page")
    public void iAssertThatValueIsContainedInMatchesColumnOnAdHocLookupPage(String expectedHighlightedValue) {
        adHocLookupPage = AdHocLookupPage.initAdHocLookupPage();
        assertThat(adHocLookupPage.isValueVisibleInMatchesColumn(expectedHighlightedValue, "subject_name")).isTrue();
    }

    @Then("I assert that Workflow completion success message is visible on Model Repository Page")
    public void iAssertThatWorkflowCompletionSuccessMessageIsVisibleOnModelRepositoryPage() {
        modelRepositoryPage = ModelRepositoryPage.initModelRepositoryPage();
        assertThat(modelRepositoryPage.isActionCompletedMessageVisible()).isTrue();
    }
}
