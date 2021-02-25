package com.netreveal.pages.menuItems.watchlistManager;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.ElementNotVisibleException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class DowJonesPFAPage extends CommonNetRevealPage<DowJonesPFAPage> {

    By successfulMessage = By.xpath("//span[contains(text(),'Importing Lists completed successfully')]");

    @FindBy(id = "sys_wlm_section_leftbarsys_wlm_button_importLists1_spanicon")
    WebElement importButton;

    @FindBy(id = "sys_wlm_section_ListImport_Factiva__sys_wlm_field_ListImport")
    WebElement chooseFileInput;

    @FindBy(id = "Import Now_spanicon")
    WebElement importNowButton;

    @FindBy(css = "select[name='LIST_LOAD_METHOD']")
    WebElement loadMethodsSelect;

    @FindBy(xpath = "//img[@alt='Rebuild Indexes']")
    private WebElement rebuildIndexesButton;

    public static DowJonesPFAPage initDowJonesPFAPage() {
        return new DowJonesPFAPage().get();
    }

    public void importFile(String fileLocation, String mode) {
        waits.waitForElementToBeClickableAndClick(importButton);
        waits.waitForElementVisibility(chooseFileInput);
        chooseFileInput.sendKeys(fileLocation);
        utils.selectElementByVisibleText(loadMethodsSelect, mode);
        importNowButton.click();
        waits.waitForElementVisibility(successfulMessage, 360);
    }

    public boolean wasImportSuccessfull() {
        try {
            waits.waitForElementVisibility(successfulMessage);
        } catch (ElementNotVisibleException e) {
            e.printStackTrace();
        }
        return utils.isElementPresent(successfulMessage);
    }

    public boolean isRebuildIndexesButtonPresent() {
        waits.waitForElementVisibility(By.xpath("//a[text() = 'List Filters']"));
        return utils.isElementPresent(rebuildIndexesButton);
    }
}
