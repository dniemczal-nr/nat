package com.netreveal.pages.menuItems.scenarioManager;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.remote.LocalFileDetector;
import org.openqa.selenium.remote.RemoteWebElement;
import org.openqa.selenium.support.FindBy;

import java.io.File;

public class ScenarioManagerPage extends CommonNetRevealPage<ScenarioManagerPage> {
    public static ScenarioManagerPage initScenarioManagerPage() {
        return new ScenarioManagerPage().get();
    }

    @FindBy(xpath = "//button/span[contains(text(), 'Upload')]")
    private WebElement uploadButton;

    @FindBy(xpath = "//button/span[contains(text(), 'Import')]")
    private WebElement importButton;

    public void fillRequiredToImportRiskModel() {
        String fileName = "BEAST.png";
        scenarioDataContainer.putValue("documentName", fileName);
        File file = new File("TestFiles/attachments/" + fileName + "");
        String absolutePath = file.getAbsolutePath();
        WebElement addFile = driver.findElement(By.xpath("//input[contains(@id,'upload_config_id')]"));
        ((RemoteWebElement) addFile).setFileDetector(new LocalFileDetector());
        addFile.sendKeys(absolutePath);
    }

    public void fillRequiredToImportConfiguration() {
        String fileName = "BEAST.png";
        scenarioDataContainer.putValue("documentName", fileName);
        File file = new File("TestFiles/attachments/" + fileName + "");
        String absolutePath = file.getAbsolutePath();
        WebElement addFile = driver.findElement(By.xpath("//em[contains(text(),'browse for files')]"));
        ((RemoteWebElement) addFile).setFileDetector(new LocalFileDetector());
        addFile.sendKeys(absolutePath);
    }

    public void clickUpload() {
        waits.waitForElementToBeClickableAndClick(uploadButton);
    }

    public void clickImport() {
        waits.waitForElementToBeClickableAndClick(importButton);
    }
}
