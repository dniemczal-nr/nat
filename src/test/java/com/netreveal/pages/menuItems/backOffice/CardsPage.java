package com.netreveal.pages.menuItems.backOffice;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.sql.Timestamp;

public class CardsPage extends CommonNetRevealPage<CardsPage> {
    public static CardsPage initCardsPage() {
        return new CardsPage().get();
    }

    @FindBy(xpath = "//input[contains(@id,'SearchCardholderName')]")
    private WebElement searchCardholderName;

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;

    @FindBy(xpath = "(//td[contains(@class,'CARD_NUMBER')]/a)[1]")
    private WebElement firstAvailableCardNumber;

    @FindBy(xpath = "(//td[contains(@class,'check')]/input[contains(@type,'checkbox')])[1]")
    private WebElement firstAvailableCheckbox;

    @FindBy(xpath = "//span[contains(@id,'CardsLinkToCurrentCase')]/img")
    private WebElement linkCardToCurrentCaseMassActionButton;

    @FindBy(xpath = "//a[contains(@id,'MainActionButton')]/img")
    private WebElement mainActionButtonArrow;

    @FindBy(xpath = "//a[contains(@id,'LinkEntityToCurrentCase')]/span")
    private WebElement linkEntityToCurrentCaseOption;

    @FindBy(xpath = "//span[contains(@id,'AddAlert')]/img")
    private WebElement linkCustomerToNewAlertIcon;

    @FindBy(xpath = "//textarea[contains(@id,'DescriptionCreateAlert')]")
    private WebElement descriptionField;

    @FindBy(xpath = "//span[contains(@id,'Continue')]")
    private WebElement continueButton;

    @FindBy(xpath = "//input[contains(@id,'AlertScore')]")
    private WebElement scoreField;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    private Timestamp timestamp = new Timestamp(System.currentTimeMillis());

    private String sampleText = "BEAST text " + timestamp;

    public void fillSearchCardholderNameField(String name) {
        searchCardholderName.clear();
        searchCardholderName.sendKeys(name);
    }

    public void clickSearch() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void selectFirstCheckbox() {
        waits.waitForElementToBeClickableAndClick(firstAvailableCheckbox);
    }

    public void clickLinkCardToCurrentCaseMassActionButton() {
        waits.waitForElementToBeClickableAndClick(linkCardToCurrentCaseMassActionButton);
    }

    public void getFirstAvailableCardNumber() {
        scenarioDataContainer.putValue("cardNumber", firstAvailableCardNumber.getText());
    }

    public void accessFirstAvailableCard() {
        waits.waitForElementToBeClickableAndClick(firstAvailableCardNumber);
    }

    public void clickLinkCardToCurrentCaseSingleActionButton() {
        waits.waitForElementToBeClickableAndClick(mainActionButtonArrow);
        waits.waitForElementToBeClickableAndClick(linkEntityToCurrentCaseOption);
    }

    public void clickLinkAccountToNewAlertIcon() {
        waits.waitForElementToBeClickableAndClick(linkCustomerToNewAlertIcon);
    }

    public void fillRequiredToCreateNewAlertFields() {
        waits.waitForElementVisibility(descriptionField);
        descriptionField.sendKeys(sampleText);
        scenarioDataContainer.putValue("sampleText", sampleText);
        waits.waitForElementToBeClickableAndClick(continueButton);
        scoreField.sendKeys("5");
        waits.waitForElementToBeClickableAndClick(saveButton);
    }
}