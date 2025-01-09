package com.netreveal.pages.menuItems.administration.queuingAndRouting;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.io.File;

public class ImportQueuesConfigurationPage extends CommonNetRevealPage<ImportQueuesConfigurationPage> {
    @FindBy(xpath = "//input[@id='upload_config_id']")
    private WebElement chooseFileInput;
    @FindBy(xpath = "//label[contains(@for, 'checkbox_importQueueSubscribers')]")
    private WebElement importQSubs;
    @FindBy(xpath = "//input[@id='submit']")
    private WebElement submitButton;

    public static ImportQueuesConfigurationPage initImportQueuesConfigurationPage() {
        return new ImportQueuesConfigurationPage().get();
    }

    private void fillFileInput(String path) {
        File f = new File(path);
        String absolutePath = f.getAbsolutePath();
        chooseFileInput.sendKeys(absolutePath);
    }

    public ImportQueuesConfigurationPage uploadFile(String relativePath) {
        fillFileInput(relativePath);
        utils.clickUsingJavascript(importQSubs);
        utils.clickUsingJavascript(submitButton);
        //        importQSubs.click();
        //        submitButton.click();
        return this;
    }
}
