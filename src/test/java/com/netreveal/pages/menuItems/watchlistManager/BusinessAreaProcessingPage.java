package com.netreveal.pages.menuItems.watchlistManager;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class BusinessAreaProcessingPage extends CommonNetRevealPage<BusinessAreaProcessingPage> {
    public static BusinessAreaProcessingPage initBusinessAreaProcessingPage() {
        return new BusinessAreaProcessingPage().get();
    }

    @FindBy(xpath = "//select[contains(@id, 'BUSINESS_AREA_ID')]")
    private WebElement businessAreaDropdown;

    @FindBy(xpath = "//input[contains(@id, 'fieldBatchName')]")
    private WebElement batchName;

    @FindBy(xpath = "//span[contains(@id, 'Next')]")
    private WebElement nextButton;

    @FindBy(xpath = "//span[contains(@id, 'Process!')]")
    private WebElement processButton;

    @FindBy(xpath = "//div[contains(@class, 'success')]")
    private WebElement successLabel;

    @FindBy(xpath = "//div[@id = 'sectionBusinessAreaProcessing_succeeded']")
    private WebElement sectionBusinessAreaProcessing;

    public void selectBusinessAreaOption(String businessAreaOption) {
        waits.waitForElementVisibility(businessAreaDropdown);
        utils.selectElementByVisibleText(businessAreaDropdown, businessAreaOption);
    }

    public void enterBatchName(String name) {
        waits.waitForElementVisibility(batchName);
        batchName.sendKeys(name);
    }

    public void clickNextButton() {
        waits.waitForElementToBeClickableAndClick(nextButton);
    }

    public void clickProcessButton() {
        waits.waitForElementToBeClickableAndClick(processButton);
    }

    public boolean isWorkflowActionCompletedSuccessfully() {
        return utils.isElementPresent(successLabel);
    }

    public int getNumberOfRecordsValueForSelectedBatch(String batchName) {
        clickRefreshButton();
        By xpath = By.xpath("//tr/td/span[contains(text(), '" + batchName + "')]/ancestor-or-self::"
                + "tr/td[contains(@class, 'fieldNumberOfRecords')]/span");
        waits.waitForElementVisibility(xpath);
        return Integer.parseInt(driver.findElement(xpath).getText().replace(",", ""));
    }

    public int getAlertingRecordsValueForSelectedBatch(String batchName) {
        clickRefreshButton();
        By fieldAlertingRecords = By.xpath("//tr/td/span[contains(text(), '" + batchName + "')]/ancestor-or-self::"
                + "tr/td[contains(@class, 'fieldAlertingRecords')]/span");
        waits.waitForElementVisibility(fieldAlertingRecords);
        return Integer.parseInt(driver.findElement(fieldAlertingRecords).getText().replace(",", ""));
    }

    public void waitUntilEndTimeIsVisible(String batchName) throws InterruptedException {
        clickRefreshButton();
        waits.waitForElementVisibility(sectionBusinessAreaProcessing);

        By endTimePath = By.xpath("//tr/td/span[contains(text(), '" + batchName + "')]/ancestor-or-self::"
                + "tr/td[contains(@class, 'cell_fieldEndTime')]/span");
        WebElement endTimeElement = driver.findElement(endTimePath);
        waits.waitForElementVisibility(endTimeElement);

        int timeout = 60000;
        int timestamp = 0;
        while (endTimeElement.getText().equals("&nbsp;") && timestamp < 600000) {
            waits.waitForElementVisibility(sectionBusinessAreaProcessing);
            waits.waitForElementVisibility(endTimeElement, timeout);
            timestamp += timeout;
            clickRefreshButton();
        }
    }
}
