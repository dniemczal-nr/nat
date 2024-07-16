package com.netreveal.pages.menuItems.administration.configManagement;

import com.netreveal.pages.CommonNetRevealPage;
import com.util.Config;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.io.File;

public class ImportConfigurationPage extends CommonNetRevealPage<ImportConfigurationPage> {
    public static ImportConfigurationPage initImportConfigurationPage() {
        return new ImportConfigurationPage().get();
    }

    @FindBy(xpath = "//input[contains(@name,'file')]")
    private WebElement chooseFileInput;

    @FindBy(xpath = "//input[contains(@id,'ToImport')]//following-sibling::label[contains(@title,'Users')]")
    private WebElement usersToImportCheckbox;

    @FindBy(xpath = "//input[contains(@id,'ToImport')]//following-sibling::label"
            + "[contains(@title,'User-Group Relation')]")
    private WebElement userGroupRelationsToImportCheckbox;

    @FindBy(xpath = "//a[@type='button']/span[contains(text(),'Import')]")
    private WebElement importButton;

    @FindBy(xpath = "//div[contains(@class,'success')]")
    private WebElement successNotification;

    @FindBy(xpath = "//p[contains(text(), 'Configuration successfully loaded')]")
    private WebElement actionCompletedMessage;

    public void chooseUsersConfigFile(String usersConfigFileName) {
        utils.passFileUsingChooseFileButton("//input[contains(@name,'file')]",
                Config.getUsersTestFilesFolderPath() + File.separator + usersConfigFileName);
    }

    public void clickOnUsersToImportCheckbox() {
        usersToImportCheckbox.click();
    }

    public void clickOnUserGroupRelationsToImportCheckbox() {
        userGroupRelationsToImportCheckbox.click();
    }

    public void clickOnImportButton() {
        importButton.click();
    }

    public boolean isSuccessNotificationPresent() {
        return utils.isElementPresent(successNotification);
    }
}
