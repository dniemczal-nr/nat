package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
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
            + "\"pairRight fieldspan_EIM_ConnPartyCountryOfOrigin\")]")
    private WebElement countryOfOrigin;

    @FindBy(xpath = "//span[contains(concat(' ',normalize-space(@class),' '),"
             + "\"pairRight fieldspan_EIM_ConnPartyCountryOfRes\")]")
    private WebElement countryOfRes;

    @FindBy(xpath = "//span[contains(concat(' ',normalize-space(@class),' '),"
            + "\"pairRight fieldspan_EIM_ConnPartyPersonalNationality\")]")
    private WebElement nativeCountry;

    @FindBy(xpath = "//a[text()=\"Quotation RSF\"]")
    private WebElement quotationRsfTab;

    @FindBy(xpath = "//tr[td[text()=\"Pays de naissance\"]]"
            + "/td[@class=\"cell_CDD__AssocPartyRiskHistory_ContributionScore\"]")
    private WebElement nativeCountryScoreInContributorsTable;

    @FindBy(xpath = "//tr[td[text()=\"Pays adresse\"]]"
            + "/td[@class=\"cell_CDD__AssocPartyRiskHistory_ContributionScore\"]")
    private WebElement countryOfAddressScoreInContributorsTable;

    public boolean verifyCountryPlaceOfBirth(String country) {
        if (utils.isElementPresent(placeOfBirth)) {
            return placeOfBirth.getText().equals(country);
        } else if (utils.isElementPresent(countryOfRes)) {
            return countryOfRes.getText().equals(country);
        } else {
            return countryOfOrigin.getText().equals(country);
        }
    }

    public boolean verifyNativeCountry(String country) {
        if (utils.isElementPresent(nativeCountry)) {
            return nativeCountry.getText().equals(country);
        } else if (utils.isElementPresent(countryOfRes)) {
            return countryOfRes.getText().equals(country);
        } else if (utils.isElementPresent(placeOfBirth)) {
            return placeOfBirth.getText().equals(country);
        } else {
            return countryOfOrigin.getText().equals(country);
        }
    }

    public void openRsfTab() {
        waits.waitForElementToBeClickableAndClick(quotationRsfTab);
    }

    public boolean isNativeCountryScoreCorrect(String score) {
        waits.waitForElementVisibility(nativeCountryScoreInContributorsTable);
        return nativeCountryScoreInContributorsTable.getText().equals(score);
    }

    public boolean isCountryOfAddressScoreCorrect(String score) {
        waits.waitForElementVisibility(countryOfAddressScoreInContributorsTable);
        return countryOfAddressScoreInContributorsTable.getText().equals(score);
    }

    public boolean isCountryOfAddressExists() {
        if (utils.isElementPresent(countryOfAddressScoreInContributorsTable)) {
            return true;
        } else {
            return false;
        }
    }
}
