package com.netreveal.pages.menuItems.administration.scheduler;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class JobSchedulesPage extends CommonNetRevealPage<JobSchedulesPage> {
    public static JobSchedulesPage initJobSchedulesPage() {
        return new JobSchedulesPage().get();
    }

    @FindBy(xpath = "//input[contains(@name,'SERVER_NAME')]")
    private WebElement serverNameInput;

    @FindBy(xpath = "//div[contains(@id,'ScheduleEdit')]//span[contains(text(),'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "//div[contains(@id,'ScheduleEdit')]//span[contains(text(),'Cancel')]")
    private WebElement cancelButton;

    public void iClickOnJobWithName(String jobName) {
        String xpath = "//tr[contains(@id,'ScheduleListrow')]//span[contains(text(),'" + jobName + "')]";
        waits.waitForProcessingToFinish(processingTable);
        driver.findElement(By.xpath(xpath)).click();
    }

    public boolean isServerInJobConfigurationCorrect(String serverName) {
        waits.waitForProcessingToFinish(processingTable);
        return serverNameInput.getAttribute("value").equals(serverName);
    }

    public void changeServerNameIfIsNotCorrect(String serverName) {
        if (!isServerInJobConfigurationCorrect(serverName)) {
            serverNameInput.clear();
            serverNameInput.sendKeys(serverName);
            saveButton.click();
        }
    }

    public void clickCancelButton() {
        waits.waitForProcessingToFinish(processingTable);
        cancelButton.click();
    }
}
