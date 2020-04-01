package com.netreveal.pages.menuItems.watchlistManager;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.Optional;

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
        String xpath = "//tr/td[contains(@class, 'fieldNumberOfRecords')"
                + "/preceding-sibling::td/span[contains(text(), '" + batchName + "')]/span";
        return 0;
    }
}
