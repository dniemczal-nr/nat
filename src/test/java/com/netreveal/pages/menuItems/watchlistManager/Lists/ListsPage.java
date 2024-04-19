package com.netreveal.pages.menuItems.watchlistManager.Lists;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.remote.LocalFileDetector;
import org.openqa.selenium.remote.RemoteWebElement;
import org.openqa.selenium.support.FindBy;

import java.io.File;


public class ListsPage extends CommonNetRevealPage<ListsPage> {

    public static ListsPage initListsPage() {
        return new ListsPage().get();
    }

    @FindBy(xpath = "//select[contains(@name,'LOAD_METHOD')]")
    private WebElement loadMethodDropdown;

    public void passListFileUsingChooseFileButton(String fileLocalPath) {
        RemoteWebElement uploadInputElement = (RemoteWebElement) driver.findElement(
                By.xpath("//input[contains(@name,'FILE_PATH')]"));
        uploadInputElement.setFileDetector(new LocalFileDetector());
        File file = new File(fileLocalPath);
        String usersConfigFilePath = file.getAbsolutePath();
        uploadInputElement.sendKeys(usersConfigFilePath);
    }

    public void chooseListLoadMethod(String methodName) {
        utils.chooseValueFromSelectDropdown(loadMethodDropdown, methodName);
    }
}