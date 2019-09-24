package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AssociatedPartiesDetailsPage extends CommonNetRevealPage<AssociatedPartiesDetailsPage> {
    public static AssociatedPartiesDetailsPage initAssociatedPartiesDetailsPage() {
        return new AssociatedPartiesDetailsPage().get();
    }

    @FindBy(xpath = "//span[contains(concat(' ',normalize-space(@class),' '),"
            + "\"pairRight fieldspan_EIM_ConnPartyCountry/PlaceOfBirth\")]")
    private WebElement placeOfBirth;

    @FindBy(xpath = "//span[contains(concat(' ',normalize-space(@class),' '),"
            + "\"pairRight fieldspan_EIM_ConnPartyPersonalNationality\")]")
    private WebElement nativeCountry;

    @FindBy(xpath = "//a[text()=\"Quotation RSF\"]")
    private WebElement quotationRsfTab;

    @FindBy(xpath = "//tr[td[text()=\"Pays de naissance\"]]"
            + "/td[@class=\"cell_CDD__AssocPartyRiskHistory_ContributionScore\"]")
    private WebElement nativeCountryScoreInContributorsTable;

    public boolean verifyCountryPlaceOfBirth(String country) {
        return placeOfBirth.getText().equals(country);
    }

    public boolean verifyNativeCountry(String country) {
        return nativeCountry.getText().equals(country);
    }

    public void openRsfTab() {
        waits.waitForElementToBeClickableAndClick(quotationRsfTab);
    }

    public boolean isNativeCountryScoreCorrect(String score) {
        waits.waitForElementVisibility(nativeCountryScoreInContributorsTable);
        return nativeCountryScoreInContributorsTable.getText().equals(score);
    }

    public void saveValueInDataContainer(String valueName) {
        String path = "//td[span/label[contains(text(),\"" + valueName + "\")]]"
                + "/span[contains(concat(' ',normalize-space(@class),' '),\"pairRight\")]";
        waits.waitForElementVisibility(By.xpath(path));
        String Value = driver.findElement(By.xpath(path)).getText();
        scenarioDataContainer.putValue("column", Value);
    }

    public void saveScoreInDataContainer(String columnValue) {
        waits.waitForElementToBeClickableAndClick(quotationRsfTab);
        String path = "//tr[td[text()=\"" + columnValue + "\"]]"
                + "/td[@class=\"cell_CDD__AssocPartyRiskHistory_ContributionScore\"]";
        waits.waitForElementVisibility(By.xpath(path));
        String rsfTabScore = driver.findElement(By.xpath(path)).getText();
        scenarioDataContainer.putValue("score", rsfTabScore);
    }
}
