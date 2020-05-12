package com.netreveal.pages.menuItems.myWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.ExceptionHelper;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class HomePage extends CommonNetRevealPage<HomePage> {
    public static HomePage initHomePage() {
        return new HomePage().get();
    }

    @FindBy(id = "EIM_buttonSection_14AML_SA_CreateAlert_AMLEIM_Toolbar_Item_1686_button20")
    private WebElement button20CreateNewAlert;

    @FindBy(id = "EIM_buttonSection_14AML_SA_CreateAlert_AMLEIM_Toolbar_Item_1686_button10")
    private WebElement button10CreateNewAlert;

    public boolean isCreateNewAlertOptionPresent(String option) {
        try {
            switch (option) {
                case "AML":
                    button10CreateNewAlert.isEnabled();
                    return true;
                case "AML - Activité suspecte":
                    button20CreateNewAlert.isEnabled();
                    return true;
                default:
                    return false;
            }
        } catch (Exception e) {
            return false;
        }
    }

    /**
     *
     */
    public void openFirstAvailableAlertFromTop10() {
        boolean found = false;
        int row = 1;
        while (!found) {
            while (row <= 10 && !found) {
                String path = "(//div[contains(@id,\'outerSectionEIM_HomePageTop5Alerts\')]//td[contains("
                        + "concat(' ',normalize-space(@class),' '),"
                        + "'ALERT_IDENTIFIER')]/a)[" + row + "]";
                waits.waitForElementToBeClickableAndClick(By.xpath(path));
                if (utils.isElementPresent(warning) && warning.isDisplayed()) {
                    clickBackButton();
                    row++;
                } else {
                    found = true;
                }
            }
            if (!found) {
                ExceptionHelper.reachedEndOfListExc(getHeader().getText());
            }
        }
    }

}
