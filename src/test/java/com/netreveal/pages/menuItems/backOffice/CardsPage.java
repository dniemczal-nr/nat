package com.netreveal.pages.menuItems.backOffice;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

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
    private WebElement firstAvailableCardCheckbox;

    @FindBy(xpath = "//span[contains(@id,'CardsLinkToCurrentCase')]/img")
    private WebElement linkCardToCurrentCaseMassActionButton;

    @FindBy(xpath = "//a[contains(@id,'MainActionButton')]/img")
    private WebElement mainActionButtonArrow;

    @FindBy(xpath = "//a[contains(@id,'LinkEntityToCurrentCase')]/span")
    private WebElement linkEntityToCurrentCaseOption;

    public void fillSearchCardholderNameField(String name) {
        searchCardholderName.clear();
        searchCardholderName.sendKeys(name);
    }

    public void clickSearch() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void selectFirstCardCheckbox() {
        waits.waitForElementToBeClickableAndClick(firstAvailableCardCheckbox);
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
}