package com.netreveal.pages.menuItems.administration.configManagement;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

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

    public void chooseConfigFile(String configFileLocalPath) {
        chooseFileInput.sendKeys(configFileLocalPath);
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

}
