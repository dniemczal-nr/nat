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
        return placeOfBirth.getText().equals(country);
    }

    public void openRsfTab() {
        waits.waitForElementToBeClickableAndClick(quotationRsfTab);
    }

    public boolean isNativeCountryScoreCorrect(String score) {
        waits.waitForElementVisibility(nativeCountryScoreInContributorsTable);
        return nativeCountryScoreInContributorsTable.getText().equals(score);
    }
}
