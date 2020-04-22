package com.netreveal.pages.menuItems.BackOffice.Subjects;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.sql.Timestamp;

public class AssociatedPartiesPage extends CommonNetRevealPage<AssociatedPartiesPage> {

    @FindBy(xpath = "//input[contains(@name,'ASSOCIATED_PARTY_NAME')]")
    private WebElement associatedPartyNameField;

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;

    @FindBy(xpath = "(//td[contains(@class,'ASSOCIATED_PARTY_NAME')]/a)[1]")
    private WebElement firstAssociatedParty;

    @FindBy(xpath = "//a[contains(@id,'CreateAssociatedParty')]/img")
    private WebElement createNewAssociatedPartyArrow;

    @FindBy(xpath = "//span[contains(@id,'CreateAssociatedParty')][contains(text(),'Personal')]")
    private WebElement personalOptionOfNewAssociatedParty;

    @FindBy(xpath = "//span[contains(text(),'New Associated Party')]")
    private WebElement newAssociatedPartyHeader;

    @FindBy(xpath = "//input[contains(@id,'AssociatedParty_LastName')]")
    private WebElement associatedPartyLastNameField;

    @FindBy(xpath = "//span[contains(@id,'Create')][contains(text(),'Save')]")
    private WebElement createAssoPartyButton;

    @FindBy(xpath = "//div[contains(@id,'interactiveListTable')][contains(text(),'Showing')]")
    private WebElement endOfResultTable;

    private Timestamp timestamp = new Timestamp(System.currentTimeMillis());

    private String sampleText = "BEAST text " + timestamp;

    public static AssociatedPartiesPage initAssociatedPartiesPage() {
        return new AssociatedPartiesPage().get();
    }


    public void fillSearchAssociatedPartyNameField(String name) {
        waits.waitForElementVisibility(associatedPartyNameField);
        associatedPartyNameField.sendKeys(name);
    }

    public void clickSearch() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void selectTheFirstAvailableAssociatedParty() {
        waits.waitForElementToBeClickableAndClick(firstAssociatedParty);
    }

    public void clickCreateNewAssociatedPartyArrow() {
        waits.waitForElementToBeClickableAndClick(createNewAssociatedPartyArrow);
    }

    public void choosePersonalOptionOfNewAssociatedParty() {
        waits.waitForElementToBeClickableAndClick(personalOptionOfNewAssociatedParty);
    }

    public void fillRequiredField() {
        waits.waitForElementVisibility(newAssociatedPartyHeader);
        associatedPartyLastNameField.sendKeys(sampleText);
        scenarioDataContainer.putValue("sampleText", sampleText);
    }

    public void clickCreateAssociatedPartyButton() {
        waits.waitForElementToBeClickableAndClick(createAssoPartyButton);
    }

    public void fillSearchAssociatedPartyNameFieldWithSpecificName() {
        waits.waitForElementVisibility(associatedPartyNameField);
        associatedPartyNameField.click();
        associatedPartyNameField.sendKeys(scenarioDataContainer.getValue("sampleText"));
    }

    public boolean isAssociatedPartyContainsDataEnteredDuringCreating() {
        String path = "//td[contains(@class,'ASSOCIATED_PARTY_NAME')]"
                + "/a[contains(text(),'" + scenarioDataContainer.getValue("sampleText") + "')]";
        waits.waitForElementVisibility(endOfResultTable);
        return utils.isElementPresent(By.xpath(path));
    }
}