package com.netreveal.pages.menuItems.scenarioManagerAmlSuspiciousActivity;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.concurrent.TimeUnit;

public class SharedListManagementPage extends CommonNetRevealPage<SharedListManagementPage> {
    public static SharedListManagementPage initSharedListManagementPage() {
        return new SharedListManagementPage().get();
    }

    @FindBy(xpath = "//table[contains(@id, \"configurations_listTable\")]//tbody")
    private WebElement configurationsTable;

    @FindBy(xpath = "//div[contains(@id, \"outerSection\")][contains(@id, \"section_shared_lists\")]")
    private WebElement sharedListsSection;

    public void openTheFirstVisibleConfiguration() {
        waits.waitForElementToBeClickableAndClick(configurationsTable.findElement(By.xpath(
                ".//tr[2]/td[contains(@class,\"configuration_id\")]/a")));
    }

    public void openCurrentlyInProductionConfiguration() {
        waits.waitForElementToBeClickableAndClick(configurationsTable.findElement(By.xpath(
                ".//tr[td[contains(text(),\"Currently in production\")]]"
                        + "/td[contains(@class,\"configuration_id\")]/a")));
    }

    public boolean isSharedListsFolderVisible(String folderName) {
        waits.waitForElementVisibility(sharedListsSection);
        return utils.isElementPresent(sharedListsSection.findElement(By.xpath(".//a[text()=\"" + folderName + "\"]")));
    }

    public boolean isColumnInList(String columnName, String listName, String folderName) throws InterruptedException {
        waits.waitForElementVisibility(sharedListsSection);
        waits.waitForElementToBeClickableAndClick(sharedListsSection.findElement(By
                .xpath("//div[a[text()=\"" + folderName + "\"]]"
                + "//img[@src[contains(@src, plus.gif)]]")));
        waits.waitForElementToBeClickableAndClick(sharedListsSection.findElement(By
                .xpath(".//a[text()=\"" + listName + "\"]")));
        Thread.sleep(TimeUnit.SECONDS.toMillis(5));
        waits.waitForElementVisibility(driver.findElement(By
                .xpath("//table[contains(@id,\"shared_list_columns_listTable\")]")));
        return utils.isElementPresent(driver.findElement(By.xpath("//td[text()=\"" + columnName + "\"]")));
    }

    public int getNumberOfNotEmptyFolders() {
        waits.waitForElementVisibility(sharedListsSection);
        return sharedListsSection.findElements(By.xpath(
                ".//div[@class=\"node\"][1]/img[contains(@src,\"page.gif\")]")).size();
    }
}