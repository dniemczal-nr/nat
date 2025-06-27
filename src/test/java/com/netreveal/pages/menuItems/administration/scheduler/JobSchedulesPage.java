package com.netreveal.pages.menuItems.administration.scheduler;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.List;
import java.util.Map;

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

    public void verifyDetails(List<Map<String, String>> list) {
        String xpath;
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String name = aList.get("name");
            String value = aList.get("value");
            if (field.equals("input")) {
                xpath = "//input[@name='" + name + "']";
                waits.waitForElementVisibility(By.xpath(xpath));
                assert driver.findElement(By.xpath(xpath)).getAttribute("value").equals(value);
            } else if (field.equals("select")) {
                waits.waitForElementVisibility(driver.findElement(By.xpath("//select[@name='" + name + "']")));
                Select select = new Select(driver.findElement(By.xpath("//select[@name='" + name + "']")));
                assert select.getFirstSelectedOption().getAttribute("value").equals(value);
            } else {
                assert false;
            }
        }
    }
}
