package com.netreveal.pages.menuItems.groupWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.Queries;
import com.netreveal.support.SimpleSupport;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.sql.SQLException;
import java.util.List;
import java.util.stream.Collectors;

public class AllScreeningBatchesPage extends CommonNetRevealPage<AllScreeningBatchesPage> {

    public static AllScreeningBatchesPage initAllScreeningBatchesPage() {
        return new AllScreeningBatchesPage().get();
    }

    @FindBy(id = "WLM_batch_DataSource_EimInt_tokenised_dropdown_WLM_Active"
            + "WLMBatchesFilter_EimInt_select_tokenised_chosen")
    private WebElement dataSourceField;

    @FindBy(id = "WLM_ActiveWLMBatchesFilter_EimInt__WLM_batchName_EimInt")
    private WebElement batchNameField;

    @FindBy(id = "WLM_ActiveWLMBatchesFilter_EimInt__BATCH_STATE")
    private WebElement batchStatusDropdownList;

    @FindBy(id = "Submit_spanicon")
    private WebElement submitButton;

    @FindBy(id = "WLM_ActiveWLMBatchesFilter_EimInt__WLM_batch_StartDate_EimInt__FROM")
    private WebElement startDateFrom;

    @FindBy(id = "WLM_ActiveWLMBatches_EimInt_interactiveListTable")
    private WebElement directBatchesResultTable;

    @FindBy(id = "WLM_ActiveWLMBatches_EimInt_interactiveListTable_processing")
    private WebElement directBatchesResultTableProcessing;

    @FindBy(id = "WLM_batch_DataSource_EimInt_tokenised_dropdown_WLM_ActiveWLMBatchesFilter_EimInt_select"
            + "_tokenised_chosen")
    private WebElement dataSourceDropdownList;

    @FindBy(xpath = "//a[contains(@id, \"interactiveListTable_next\")]")
    private WebElement nextPageButton;

    @FindBy(xpath = "//a[contains(@class, \"next ui-state-disabled\")]")
    private WebElement nextPageButtonDisabled;

    @FindBy(xpath = "//input[contains(@class, \"ui-widget\") and contains(@title, \"Organization Unit\")]")
    private WebElement orgUnitTextField;

    @FindBy(xpath = "//a[contains(@id, \"interactiveListTable\")]/span[text()=\"+/- Columns\"]")
    private WebElement showHideColumnsButton;

    @FindBy(xpath = "//a[contains(@id, \"interactiveListTable\")]/span[text()=\"Organization Unit\"]")
    private WebElement orgUnitButtonOnShowHideColumnsList;

    @FindBy(xpath = "//tr[1]/td[contains(@class,'BATCH_NAME')]/a")
    private WebElement firstBatchNameInBatchesTable;

    /**
     * @param source (Generic Transaction, SWIFT, SWIFT_MX_SEPA_IN, Subject)
     */
    public void filterByDataSource(String source) {
        waits.waitForElementToBeClickableAndClick(dataSourceField);
        driver.findElement(By.xpath("//li[contains(text(),'" + source + "')]")).click();
    }

    public void filterByStatus(String status) {
        waits.waitForElementToBeClickableAndClick(batchStatusDropdownList);
        Select batchStatus = new Select(batchStatusDropdownList);
        batchStatus.selectByVisibleText(status);
    }

    public void filterByBatchName(String filename) throws SQLException {
        Queries queries = new Queries();
        String batchName = queries.getSepaBatchNameFromDb(filename);
        waits.waitForElementToBeClickable(batchNameField);
        batchNameField.sendKeys(batchName);
    }

    public void setYesterdayDateAsStartDate(String yesterdayDate) {
        waits.waitForElementToBeClickableAndClick(startDateFrom);
        startDateFrom.clear();
        startDateFrom.sendKeys(yesterdayDate);
    }

    public void clickSubmitButton() {
        submitButton.click();
    }

    public String getNumberOfAlertsFromGui() {
        waits.waitForElementVisibility(directBatchesResultTable);
        waits.waitForElementInvisibility(directBatchesResultTableProcessing);
        return directBatchesResultTable.findElement(By
                .xpath("//table[@id='WLM_ActiveWLMBatches_EimInt_interactiveListTable']/tbody/tr[1]/td[4]")).getText();
    }

    public String getNumberOfRecordsFromGui() {
        waits.waitForElementVisibility(directBatchesResultTable);
        waits.waitForElementInvisibility(directBatchesResultTableProcessing);
        return directBatchesResultTable.findElement(By
                .xpath("//table[@id='WLM_ActiveWLMBatches_EimInt_interactiveListTable']/tbody/tr[1]/td[3]")).getText();
    }

    public String getBatchStatusFromGui() {
        waits.waitForElementVisibility(directBatchesResultTable);
        waits.waitForElementInvisibility(directBatchesResultTableProcessing);
        return directBatchesResultTable.findElement(By
                .xpath("//table[@id='WLM_ActiveWLMBatches_EimInt_interactiveListTable']"
                        + "//tr[1]/td[@class=' BATCH_STATE']")).getText();
    }

    public void waitForBatchStatusToChangeFromRunning() {
        SimpleSupport simpleSupport = new SimpleSupport();
        long sleepTime = 20000;
        long waitTime = 3600000;
        long timeout = System.currentTimeMillis() + waitTime;
        String status = "Running";
        while (System.currentTimeMillis() < timeout) {
            if (!getBatchStatusFromGui().matches(status)) {
                break;
            } else {
                simpleSupport.sleep(sleepTime);
                submitButton.click();
            }
        }
    }

    public void chooseAllDataSources() {
        filterByDataSource("SWIFT");
        filterByDataSource("Subject");
        filterByDataSource("GenericTransaction");
    }

    public void showOrgUnitColumn() {
        if (!utils.isElementPresent(orgUnitTextField)) {
            waits.waitForElementToBeClickableAndClick(showHideColumnsButton);
            waits.waitForElementToBeClickableAndClick(orgUnitButtonOnShowHideColumnsList);
            utils.waitForTableProcessingToFinish();
        }
    }

    public void filterBatchesByOrgUnit(String orgUnit) {
        utils.filterSearchResults(orgUnitTextField, orgUnit);
    }

    private boolean doBatchesOnCurrentPageContainGivenOrgUnit(String orgUnit) {
        List<String> orgUnitsList = directBatchesResultTable.findElements(By.xpath("//td[contains(@class,'ORG_UNIT')]"))
                .stream().map(WebElement::getText).collect(Collectors.toList());
        for (String element : orgUnitsList) {
            if (!element.contains(orgUnit)) {
                return false;
            }
        }
        return true;
    }

    public boolean doAllBatchesContainGivenOrgUnit(String orgUnit) {
        boolean orgUnitsMatch = false;
        waits.waitForElementVisibility(directBatchesResultTable);
        utils.waitForTableProcessingToFinish();
        while (utils.isElementPresent(firstBatchNameInBatchesTable)) {
            if (!doBatchesOnCurrentPageContainGivenOrgUnit(orgUnit)) {
                break;
            }
            if (!utils.isElementPresent(nextPageButtonDisabled)) {
                nextPageButton.click();
                utils.waitForTableProcessingToFinish();
            } else {
                orgUnitsMatch = true;
                break;
            }
        }
        return orgUnitsMatch;
    }
}