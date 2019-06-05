package com.netreveal.pages.menuItems.GroupWork;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import ru.yandex.qatools.htmlelements.element.Select;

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

    /**
     * @param source (Generic Transaction, SWIFT, SWIFT_MX_SEPA_IN, Subject)
     */
    public void filterByDataSource(String source) {
        waits.waitForElementToBeClickable(dataSourceField);
        dataSourceField.click();
        driver.findElement(By.xpath("//li[contains(text(),'" + source + "')]")).click();
    }

    public void filterByStatus(String status) {
        waits.waitForElementToBeClickable(batchStatusDropdownList);
        batchStatusDropdownList.click();
        Select batchStatus = new Select(batchStatusDropdownList);
        batchStatus.selectByVisibleText(status);
    }

    public void filterByBatchName(String filename) {
        waits.waitForElementToBeClickable(batchNameField);
        batchNameField.sendKeys("%" + filename + "%");
    }

    public void setYesterdayDateAsStartDate(String yesterdayDate) {
        waits.waitForElementToBeClickable(startDateFrom);
        startDateFrom.click();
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
                .xpath("//table[@id='WLM_ActiveWLMBatches_EimInt_interactiveListTable']/tbody/tr/td[3]")).getText();
    }

    public void waitForNumberOfRecordsToBeGenerated(String numberOfRecords) throws InterruptedException {
        long waitTime = 7200000;
        long timeout = System.currentTimeMillis() + waitTime;
        while (System.currentTimeMillis() < timeout) {
            if (getNumberOfRecordsFromGui().matches(numberOfRecords)) {
                break;
            } else {
                Thread.sleep(20000);
                submitButton.click();
            }
        }
    }

    public void waitForNumberOfAlertsToBeGenerated(String numberOfAlert) throws InterruptedException {
        long waitTime = 3600000;
        long timeout = System.currentTimeMillis() + waitTime;
        while (System.currentTimeMillis() < timeout) {
            if (getNumberOfAlertsFromGui().matches(numberOfAlert)) {
                break;
            } else {
                Thread.sleep(20000);
                submitButton.click();
            }
        }
    }
}