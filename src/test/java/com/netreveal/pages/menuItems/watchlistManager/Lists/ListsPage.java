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

    public void passListFileUsingChooseFileButton(String fileLocalPath) {
        utils.passFileUsingChooseFileButton("//input[contains(@name,'FILE_PATH')]", fileLocalPath);
    }

    public void chooseListLoadMethod(String methodName) {
        utils.chooseValueFromSelectDropdown(loadMethodDropdown, methodName);
    }
}