package com.netreveal.pages.menuItems.watchlistManager;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.Map;

public class SingleLookupPage extends CommonNetRevealPage<SingleLookupPage> {
    @FindBy(xpath = "//select[contains(@id, 'SingleLookup')]")
    private WebElement dataSourceDropdown;

    @FindBy(xpath = "//a[@id = 'Change']")
    private WebElement changeButton;

    @FindBy(xpath = "//span[text() = 'Perform']")
    private WebElement performButton;

    @FindBy(xpath = "//table[contains(@id, 'SingleLookupResults')]")
    private WebElement singleLookupResultsTable;

    @FindBy(xpath = "(//img[@alt = 'Alert ID'])[1]")
    private WebElement firstAlertIdPopup;

    @FindBy(xpath = "//td[contains(@class, 'AlertsListPopUp_AlertIdentifier')]/a")
    private WebElement linkToAlertFromPopup;

    public static SingleLookupPage initSingleLookupPage() {
        return new SingleLookupPage().get();
    }

    public void selectDataSourceDropdown(String option) {
        waits.waitForElementToBeClickable(dataSourceDropdown);
        utils.selectElementByVisibleText(dataSourceDropdown, option);
        waits.waitForElementToBeClickableAndClick(changeButton);
    }

    public void enterValuesToDatasourceFields(Map<String, String> map) {
        By xpath;
        for (Map.Entry<String, String> entry : map.entrySet()) {
            if (!entry.getKey().equals("field")) {
                xpath = By.xpath("//input[@name = '" + entry.getKey() + "']");
                utils.fillTextField(driver.findElement(xpath), entry.getValue());
            }
        }
        waits.waitForElementToBeClickableAndClick(performButton);
    }

    public void openGeneratedAlert() {
        waits.waitForElementVisibility(singleLookupResultsTable);
        waits.waitForElementToBeClickableAndClick(firstAlertIdPopup);
        waits.waitForElementToBeClickableAndClick(linkToAlertFromPopup);
    }
}
