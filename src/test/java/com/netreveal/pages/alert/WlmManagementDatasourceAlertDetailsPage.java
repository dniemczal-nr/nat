package com.netreveal.pages.alert;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.time.LocalDate;

public class WlmManagementDatasourceAlertDetailsPage extends CommonNetRevealPage<WlmManagementDatasourceAlertDetailsPage> {
    private final By dueDateField = By.id("WLM_BatchAlertDetails_Section_EimInt_v47__WLM_AlertDueDate_Editable_v47");
    private final By updateButton = By.id(
            "WLM_BatchAlertDetails_Section_EimInt_v47WLM__BatchAlertDetailsUpdate_v4710_spanicon");
    @FindBy(id = "WLM_BatchAlertDetails_Section_EimInt_v47tab")
    private WebElement alertManagementTab;

    public static WlmManagementDatasourceAlertDetailsPage initWlmManagementDatasourceAlertDetailsPage() {
        return new WlmManagementDatasourceAlertDetailsPage().get();
    }

    public WlmManagementDatasourceAlertDetailsPage changeDueDate(LocalDate dueDate) {
        String dateFormatted = String.format("%02d/%02d/%04d", dueDate.getDayOfMonth(), dueDate.getMonth().getValue() , dueDate.getYear());
        var dueDateFieldElement = driver.findElement(dueDateField);
        dueDateFieldElement.clear();
        dueDateFieldElement.sendKeys(dateFormatted);
        return this;
    }

    public WlmManagementDatasourceAlertDetailsPage clickUpdate() {
        waits.waitForElementToBeClickableAndClick(driver.findElement(updateButton));
        return this;
    }

    public WlmManagementDatasourceAlertDetailsPage openManagamentTab() {
        waits.waitForElementToBeClickableAndClick(alertManagementTab);
        return this;
    }

    public String getDueDate() {
        return driver.findElement(dueDateField).getAttribute("value");
    }
}
