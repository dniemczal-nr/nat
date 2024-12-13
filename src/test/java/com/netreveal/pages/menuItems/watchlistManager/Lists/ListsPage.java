package com.netreveal.pages.menuItems.watchlistManager.Lists;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.NoSuchElementException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.Map;

public class ListsPage extends CommonNetRevealPage<ListsPage> {

    public static ListsPage initListsPage() {
        return new ListsPage().get();
    }

    @FindBy(xpath = "//select[contains(@name,'LOAD_METHOD')]")
    private WebElement loadMethodDropdown;

    @FindBy(xpath = "//td[contains(@class, 'LIST_DEFINITION_NAME')]//a")
    private WebElement listLink;

    @FindBy(xpath = "//a[contains(@title, 'Rebuild Indexes')]")
    private WebElement rebuildIndexesButton;

    @FindBy(xpath = "//a[contains(@id, 'Rebuild Indexes')]")
    private WebElement confirmRebuildIndexesButton;

    @FindBy(xpath = "//img[contains(@alt, 'Watch Person Details')]")
    private WebElement detailsPersonIcon;

    @FindBy(xpath = "//a[contains(@title, 'Add Row')]")
    private WebElement addRowButton;

    @FindBy(xpath = "//input[contains(@value, 'OK') and contains(@type, 'submit')]")
    private WebElement createRowOkButton;

    @FindBy(xpath = "//div[contains(@id, 'sys_wlm_section_standardlist_createrow')]//iframe")
    private WebElement iframeForAddingValuesToStandardLists;

    public void passListFileUsingChooseFileButton(String fileLocalPath) {
        utils.passFileUsingChooseFileButton("//input[contains(@name,'FILE_PATH')]", fileLocalPath);
    }

    public void chooseListLoadMethod(String methodName) {
        utils.chooseValueFromSelectDropdown(loadMethodDropdown, methodName);
    }

    private void selectValueFromDataSourceField(String fieldName, String value) {
        By xpath = By.xpath(String.format("//select[@name = '%s']", fieldName));
        utils.chooseValueFromSelectDropdown(driver.findElement(xpath), value);
    }

    public void addValuesToTheListIfItIsEmpty(Map<String, String> map) throws InterruptedException {
        waits.waitForSeconds("5");
        if (!(utils.isElementPresent(detailsPersonIcon))) {
            waits.waitForElementToBeClickableAndClick(addRowButton);
            By xpath;
            for (Map.Entry<String, String> entry : map.entrySet()) {
                if (!entry.getKey().equals("field")) {
                    xpath = By.xpath(String.format("//u[contains(text(), '%s')]//ancestor::span//following-sibling::"
                            + "span//input[contains(@type, 'text')] | //label[contains(text(), '%s')]//ancestor::"
                            + "span//following-sibling::span//input[contains(@type, 'text')]", entry.getKey(),
                            entry.getKey()));
                    try {
                        driver.switchTo().frame(iframeForAddingValuesToStandardLists);
                        utils.fillTextField(driver.findElement(xpath), entry.getValue());
                        driver.switchTo().defaultContent();
                    } catch (NoSuchElementException e) {
                        driver.switchTo().frame(iframeForAddingValuesToStandardLists);
                        selectValueFromDataSourceField(entry.getKey(), entry.getValue());
                        driver.switchTo().defaultContent();
                    }
                }
            }
            driver.switchTo().frame(iframeForAddingValuesToStandardLists);
            waits.waitForElementToBeClickableAndClick(createRowOkButton);
            driver.switchTo().defaultContent();
        }
    }

    public void clickOnListLink() {
        waits.waitForElementToBeClickableAndClick(listLink);
    }

    public void clickOnRebuildIndexesButton() {
        waits.waitForElementToBeClickableAndClick(rebuildIndexesButton);
    }

    public void confirmRebuildingIndexes() {
        waits.waitForElementToBeClickableAndClick(confirmRebuildIndexesButton);
    }
}