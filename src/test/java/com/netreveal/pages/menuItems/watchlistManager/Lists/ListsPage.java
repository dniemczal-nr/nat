package com.netreveal.pages.menuItems.watchlistManager.Lists;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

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

    public void passListFileUsingChooseFileButton(String fileLocalPath) {
        utils.passFileUsingChooseFileButton("//input[contains(@name,'FILE_PATH')]", fileLocalPath);
    }

    public void chooseListLoadMethod(String methodName) {
        utils.chooseValueFromSelectDropdown(loadMethodDropdown, methodName);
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