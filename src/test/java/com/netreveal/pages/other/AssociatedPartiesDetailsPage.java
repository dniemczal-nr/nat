package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

import static com.netreveal.support.ScenarioDataContainer.Property.*;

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

    @FindBy(xpath = "//a[text()=\"Risque CDD\"]")
    private WebElement quotationRsfTab;

    @FindBy(xpath = "//span[input[@name=\"COUNTRY_CODE\"]]")
    private WebElement countryInInfoPopup;

    @FindBy(xpath = "//button[@title=\"Close\"]")
    private WebElement closeInfoPopup;

    @FindBy(xpath = "//tr[td[text()=\"Tiers Lié Cible de Sanction\"]]"
            + "/td[@class=\"cell_CDD__AssocPartyRiskHistory_ContributionInfo\"]")
    private WebElement sanctionInformation;

    @FindBy(xpath = "//tr[td[text()=\"Surveillance ponctuelle\"]]"
            + "/td[@class=\"cell_CDD__AssocPartyRiskHistory_ContributionScore\"]")
    private WebElement surveillanceInfo;

    @FindBy(xpath = "//tr[td[text()=\"Tiers Lié déclaré Tracfin\"]]"
            + "/td[@class=\"cell_CDD__AssocPartyRiskHistory_ContributionScore\"]")
    private WebElement tracfinInfo;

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

    public void saveValueInDataContainer(String valueName) {
        String path = "//td[span/label[contains(text(),\"" + valueName + "\")]]"
                + "/span[contains(concat(' ',normalize-space(@class),' '),\"pairRight\")]";
        waits.waitForElementVisibility(By.xpath(path));
        String Value = driver.findElement(By.xpath(path)).getText();
        scenarioDataContainer.putValue(column, Value);
    }

    public void saveScoreInDataContainer(String columnValue) {
        waits.waitForElementToBeClickableAndClick(quotationRsfTab);
        String path = "//tr[td[text()=\"" + columnValue + "\"]]"
                + "/td[@class=\"cell_CDD__AssocPartyRiskHistory_ContributionScore\"]";
        waits.waitForElementVisibility(By.xpath(path));
        String rsfTabScore = driver.findElement(By.xpath(path)).getText();
        scenarioDataContainer.putValue(score, rsfTabScore);
    }

    public boolean isCountryOfAddressScoreCorrect(String score) {
        waits.waitForElementVisibility(countryOfAddressScoreInContributorsTable);
        return countryOfAddressScoreInContributorsTable.getText().equals(score);
    }

    public boolean isCountryOfAddressExists() {
        return utils.isElementPresent(countryOfAddressScoreInContributorsTable);
    }

    public boolean isVariableExist(String variable) {
        String path = "//td[span/label[contains(text(),\"" + variable + "\")]]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void saveScoreAndCountryListInDataContainer(String columnValue) throws Exception {
        saveScoreInDataContainer(columnValue);
        String path = "//tr[td[text()=\"" + columnValue + "\"]]"
                + "/td[@class=\"cell_CDD__AssocPartyRiskHistory_ContributionInfo\"]";
        String informationFieldContent = driver.findElement(By.xpath(path)).getText().split(" : ")[1];
        List<String> list = Arrays.asList(informationFieldContent.split(" "));
        scenarioDataContainer.putValue(countryList, list);
    }

    public void openTab(String tabName) {
        String tabPath = "//a[text()=\"" + tabName + "\"]";
        waits.waitForElementToBeClickableAndClick(By.xpath(tabPath));
    }

    public void saveAddressCountryListInDataContainer() throws Exception {
        List listOfWebElements = driver.findElements(By.xpath("//div[@id=\"dAddresses\"]//img[@class=\"popupImg\"]"));
        List<String> list = new ArrayList<>();
        for (Object element : listOfWebElements) {
            waits.waitForElementToBeClickableAndClick((WebElement) element);
            waits.waitForElementVisibility(countryInInfoPopup);
            list.add(countryInInfoPopup.getText());
            waits.waitForElementToBeClickableAndClick(closeInfoPopup);
        }
        scenarioDataContainer.putValue(addressList, list);
    }

    public boolean isScoreFieldPresent(String fieldName) {
        return utils.isElementPresent(By.xpath("//tr[td[text()=\"" + fieldName + "\"]]"));
    }

    private String renameOuiToT(WebElement element) {
        if (element.getText().equals("Oui")) {
            return "Y";
        } else {
            return "N";
        }
    }

    public boolean isFieldPresentOnQuotationRsf(String fieldName) {
        waits.waitForElementToBeClickableAndClick(quotationRsfTab);
        return utils.isElementPresent(By.xpath("//tr[td[text()=\"" + fieldName + "\"]]"));
    }

    public void saveSanctionedStatusInDataContainer() {
        scenarioDataContainer.putValue(sanctionStatus, renameOuiToT(sanctionInformation));
    }

    public void saveSurveillanceStatusInDataContainer() {
        scenarioDataContainer.putValue(surveillanceStatus, renameOuiToT(surveillanceInfo));
    }

    public void saveTracfinStatusInDataContainer() {
        scenarioDataContainer.putValue(tracfinStatus, renameOuiToT(tracfinInfo));
    }
}
