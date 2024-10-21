package com.netreveal.pages.menuItems.cdd.riskModelAdministration;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;

import static com.google.common.truth.Truth.assertThat;

public class RiskModelManagerCddPage extends CommonNetRevealPage<RiskModelManagerCddPage> {
    public static RiskModelManagerCddPage initRiskModelManagerCddPage() {
        return new RiskModelManagerCddPage().get();
    }

    @FindBy(xpath = "(//span[contains(text(),'Currently in production')]//ancestor::td//preceding-sibling::td"
            + "[contains(@class, 'RiskModelID')]//a)[1]")
    private WebElement riskModelCurrentlyInProduction;

    @FindBy(xpath = "(//span[contains(text(),'Currently in production')]//ancestor::td//preceding-sibling::td"
            + "[contains(@class, 'RiskModelID')]//a//span)[1]")
    private WebElement riskModelCurrentlyInProductionText;

    public void clickRiskModelCurrentlyInProduction() {
        waits.waitForElementToBeClickableAndClick(riskModelCurrentlyInProduction);
    }

    public void getRiskModelCurrentlyInProductionText() {
        scenarioDataContainer.putValue("riskModelCurrentlyInProduction", riskModelCurrentlyInProductionText.getText());
    }

    public void presentRiskModelTable(List<Map<String, String>> mapList) {
        int iterator = 0;
        for (Map<String, String> aList : mapList) {
            iterator++;
            // Org Unit
            String orgUnit = aList.get("Org Unit");
            if (orgUnit != null) {
                String orgUnitXpath = String.format("(//td[contains(@class, 'OrgUnit')])[%d]", iterator);
                assertThat(orgUnit.equals(driver.findElement(By.xpath(orgUnitXpath)).getText())).isTrue();
            }

            // Customer Type
            String customerType = aList.get("Customer Type");
            if (customerType != null) {
                String customerTypeXpath = String.format("(//td[contains(@class, 'CustomerType')])[%d]", iterator);
                assertThat(customerType.equals(driver.findElement(By.xpath(customerTypeXpath)).getText())).isTrue();
            }

            //Entity Name
            String entityName = aList.get("Entity Name");
            if (entityName != null) {
                String entityNameXpath = String.format("(//td[contains(@class, 'Entity')])[%d]", iterator);
                assertThat(entityName.equals(driver.findElement(By.xpath(entityNameXpath)).getText())).isTrue();
            }

            // Risk Level Name
            String riskLevelName = aList.get("Risk Level Name");
            if (riskLevelName != null) {
                String riskLevelNameXpath = String.format("(//td[contains(@class, 'RiskLevelName')])[%d]", iterator);
                assertThat(riskLevelName.equals(driver.findElement(By.xpath(riskLevelNameXpath)).getText())).isTrue();
            }

            // Low Score
            String lowScore = aList.get("Low Score");
            if (lowScore != null) {
                String lowScoreXpath = String.format("(//td[contains(@class, 'RiskLevelLowScore')])[%d]", iterator);
                assertThat(lowScore.equals(driver.findElement(By.xpath(lowScoreXpath)).getText())).isTrue();
            }

            // High Score
            String highScore = aList.get("High Score");
            if (highScore != null) {
                String highScoreXpath = String.format("(//td[contains(@class, 'RiskLevelHighScore')])[%d]", iterator);
                assertThat(highScore.equals(driver.findElement(By.xpath(highScoreXpath)).getText())).isTrue();
            }

            // Review Period (days)
            String reviewPeriodDays = aList.get("Review Period (days)");
            if (reviewPeriodDays != null) {
                String reviewPeriodXpath = String.format("(//td[contains(@class, 'RiskLevelReviewPeriod')])[%d]", iterator);
                assertThat(reviewPeriodDays.equals(driver.findElement(By.xpath(reviewPeriodXpath)).getText())).isTrue();
            }
        }
    }
}
