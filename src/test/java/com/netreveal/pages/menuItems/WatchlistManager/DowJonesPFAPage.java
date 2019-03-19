package com.netreveal.pages.menuItems.WatchlistManager;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.ElementNotVisibleException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

public class DowJonesPFAPage extends  CommonNetRevealPage {
    public static DowJonesPFAPage initDowJonesPFAPage() {
        return (DowJonesPFAPage) new DowJonesPFAPage().get();
    }

    @FindBy(id = "sys_wlm_section_leftbarsys_wlm_button_importLists1_spanicon")
    WebElement importButton;

    @FindBy(id = "sys_wlm_section_ListImport_Factiva__sys_wlm_field_ListImport")
    WebElement chooseFileInput;

    @FindBy(id = "Import Now_spanicon")
    WebElement importNowButton;

    private void selectLoadMethod(String method) {
        waits.waitForElementVisibility(By.name("LIST_LOAD_METHOD"));
        Select ddList = new Select(driver.findElement(By.cssSelector("select[name='LIST_LOAD_METHOD']")));
        try {
            ddList.selectByVisibleText(utils.getOrConvertValue(method));
        } catch (NoSuchFieldException e) {
            e.printStackTrace();
        }
    }

    public void importFile(String fileLocation, String mode) {
        waits.waitForElementToBeClickable(importButton);
        importButton.click();
        waits.waitForElementVisibility(chooseFileInput);
        chooseFileInput.sendKeys(fileLocation);
        selectLoadMethod(mode);
        importNowButton.click();
    }

    public boolean wasImportSuccessfull() {
        By Successful = By.xpath("//span[contains(text(),'Importing Lists completed successfully')]");
        try {
            waits.waitForElementVisibility(Successful);
        } catch (ElementNotVisibleException e) {
            e.printStackTrace();
        }
        return utils.isElementPresent(Successful);
    }
}
