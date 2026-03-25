package com.netreveal.pages;

import io.qameta.allure.Allure;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.HashMap;

public class VersionDetailsPage extends CommonNetRevealPage<VersionDetailsPage> {
    public static VersionDetailsPage initVersionDetailsPage() {
        return new VersionDetailsPage().get();
    }

    @FindBy(xpath = "//span[contains(@class, 'fieldspan_coreVersion')]")
    private WebElement coreVersion;

    @FindBy(xpath = "//span[contains(@class, 'fieldspan_coreBuildDate')]")
    private WebElement coreBuildDate;

    @FindBy(xpath = "//span[contains(@class, 'fieldspan_clientVersion')]")
    private WebElement clientVersion;

    @FindBy(xpath = "//span[contains(@class, 'fieldspan_clientBuildNumber')]")
    private WebElement clientBuildNumber;

    @FindBy(xpath = "//span[contains(@class, 'fieldspan_clientBuildDate')]")
    private WebElement clientBuildDate;

    public static VersionDetailsPage open(String website) {
        return new VersionDetailsPage().get(website);
    }

    public void refreshPage() {
        driver.navigate().refresh();
    }

    public String getCoreVersion() {
        return coreVersion.getText();
    }

    public String getCoreBuildDate() {
        return coreBuildDate.getText();
    }

    public String getClientVersion() {
        return clientVersion.getText();
    }

    public String getClientBuildNumber() {
        return clientBuildNumber.getText();
    }

    public String getClientBuildDate() {
        return clientBuildDate.getText();
    }

    public void saveAllVersionDetailsToScenarioDataContainer() {
        //need to take ClientVersion from login page title, because versionPage can have not updated one.
        waits.waitForElementVisibility(coreVersion);
        //String loginPageTitleIncludingVersion = scenarioDataContainer.getValue("PageTitle");
        String coreVersionValue = getCoreVersion();
        String coreBuildDateValue = getCoreBuildDate();
        //String clientVersionValue = utils.extractValueFromPattern(loginPageTitleIncludingVersion, "R([^-]+)");
        String clientVersionValue = getClientVersion();
        String clientBuildNumberValue = getClientBuildNumber();
        String clientBuildDateValue = getClientBuildDate();

        HashMap<String, String> versionDetailsMap = new HashMap<>();
        versionDetailsMap.put("CoreVersion", coreVersionValue);
        versionDetailsMap.put("CoreBuildDate", coreBuildDateValue);
        versionDetailsMap.put("ClientVersion", clientVersionValue);
        versionDetailsMap.put("ClientBuildNumber", clientBuildNumberValue);
        versionDetailsMap.put("ClientBuildDate", clientBuildDateValue);
        String info = "NetReveal version details: "
                + "\nCoreVersion: " + coreVersionValue
                + "\nCoreBuildDate: " + coreBuildDateValue
                + "\nClientVersion: " + clientVersionValue
                + "\nClientBuildNumber: " + clientBuildNumberValue
                + "\nClientBuildDate: " + clientBuildDateValue;
        scenarioDataContainer.putMap("NetRevealVersionDetails", versionDetailsMap);
        logger.info(info);
        Allure.addAttachment("NetReveal Version Details", info);
    }
}
