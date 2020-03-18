package com.netreveal.pages.menuItems.Cdd;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class SharedListsManagementPage extends CommonNetRevealPage<SharedListsManagementPage> {
    public static SharedListsManagementPage initSharedListsManagementPage() {
        return new SharedListsManagementPage().get();
    }

    @FindBy(xpath = "//tr[td[span[text()='Currently in production']]]//a")
    private WebElement productionConfiguration;

    @FindBy(xpath = "//tr/td/a[contains(text(), 'Next')]")
    private WebElement nextResultPage;

    public void openConfigurationDetails(String id) {
        driver.findElement(By.xpath("//a[text()=\"" + id + "\"]")).click();
    }

    public void openNewestConfigurationDetails() {
        boolean flag = false;
        while (!flag) {
            if (!utils.isElementPresent(productionConfiguration)) {
                waits.waitForElementToBeClickableAndClick(nextResultPage);
            } else {
                waits.waitForElementToBeClickableAndClick(productionConfiguration);
                flag = true;
            }
        }
    }
}