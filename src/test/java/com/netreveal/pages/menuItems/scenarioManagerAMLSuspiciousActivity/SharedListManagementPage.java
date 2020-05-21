package com.netreveal.pages.menuItems.scenarioManagerAMLSuspiciousActivity;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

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

    public boolean isSharedListsFolderVisible(String folderName) {
        waits.waitForElementVisibility(sharedListsSection);
        return utils.isElementPresent(sharedListsSection.findElement(By.xpath(".//a[text()=\"" + folderName + "\"]")));
    }

    public int getNumberOfNotEmptyFolders() {
        waits.waitForElementVisibility(sharedListsSection);
        return sharedListsSection.findElements(By.xpath(
                ".//*[@id=\"treeDivId_2019\"]//div[@class=\"node\"][1]/img[contains(@src,\"page.gif\")]")).size();
    }
}