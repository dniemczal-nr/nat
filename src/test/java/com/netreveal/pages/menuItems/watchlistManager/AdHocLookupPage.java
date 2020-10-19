package com.netreveal.pages.menuItems.watchlistManager;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AdHocLookupPage extends CommonNetRevealPage<AdHocLookupPage> {

    @FindBy(xpath = "//select[@name='DS_ID']")
    private WebElement dataSourceDropdown;

    @FindBy(xpath = "//span[contains(@id,'Change')]")
    private WebElement changeDataSourceButton;

    @FindBy(xpath = "//div[contains(@id,'outerSection') and (contains(@id,'DSFields'))]")
    private WebElement dataSourceFieldsSection;

    @FindBy(xpath = "//span[contains(@id,'Perform')]")
    private WebElement performButton;

    public static AdHocLookupPage initAdHocLookupPage() {
        return new AdHocLookupPage().get();
    }

    public void changeDataSourceTo(String dataSourceName) {
        waits.waitForElementToBeClickable(dataSourceDropdown);
        utils.selectElementByVisibleText(dataSourceDropdown, dataSourceName);
        waits.waitForElementToBeClickableAndClick(changeDataSourceButton);
    }

    public void insertValuesIntoDataSourceFields(String dataSourceField, String fieldValue) {
        waits.waitForElementVisibility(dataSourceFieldsSection);
        WebElement dsFieldValue = dataSourceDropdown.findElement(By.xpath("//input[@name='" + dataSourceField + "']"));
        waits.waitForElementToBeClickableAndClick(dsFieldValue);
        dsFieldValue.sendKeys(fieldValue);
    }

    public void selectNotToStoreAlertsAndPerform() {
        waits.waitForElementToBeClickableAndClick(dataSourceFieldsSection.findElement(By.xpath(
                "//input[@name='storeAlert'][@value='FALSE']")));
        waits.waitForElementToBeClickableAndClick(performButton);
    }

    public void selectToStoreAlertsAndPerform() {
        waits.waitForElementToBeClickableAndClick(dataSourceFieldsSection.findElement(By.xpath(
                "//input[@name='storeAlert'][@value='TRUE']")));
        waits.waitForElementToBeClickableAndClick(performButton);
    }
}