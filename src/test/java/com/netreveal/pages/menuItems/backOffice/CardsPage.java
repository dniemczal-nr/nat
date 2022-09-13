package com.netreveal.pages.menuItems.backOffice;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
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

    @FindBy(xpath = "(//td[contains(@class,'check')]/label)[1]")
    private WebElement firstAvailableCheckbox;

    @FindBy(xpath = "//span[contains(@id,'CardsLinkToCurrentCase')]/img")
    private WebElement linkCardToCurrentCaseMassActionButton;

    @FindBy(xpath = "//span[contains(@id,'LinkToCase')]/img")
    private WebElement linkCardToExistingCaseMassActionButton;

    @FindBy(xpath = "//a[contains(@id,'MainActionButton')]/img")
    private WebElement mainActionButtonArrow;

    @FindBy(xpath = "//img[@alt='MainActionButton']")
    private WebElement mainActionHover;

    @FindBy(xpath = "//a[contains(@id,'LinkEntityToCurrentCase')]/span")
    private WebElement linkEntityToCurrentCaseOption;

    @FindBy(xpath = "//span[contains(@id,'AddAlert')]/img")
    private WebElement linkCustomerToNewAlertIcon;

    @FindBy(xpath = "//textarea[contains(@id,'DescriptionCreateAlert')]")
    private WebElement descriptionField;

    @FindBy(xpath = "//span[contains(@id,'Continue')]")
    private WebElement continueButton;

    @FindBy(xpath = "//input[contains(@id,'Score')]")
    private WebElement scoreField;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "//span[contains(@id,'CreateCaseAndLink')]/img")
    private WebElement linkCardToNewCaseIcon;

    @FindBy(xpath = "//input[contains(@name,'CASE_NAME')]")
    private WebElement caseNameField;

    @FindBy(xpath = "//textarea[contains(@name,'CASE_DESCRIPTION')]")
    private WebElement caseDescriptionField;

    public void fillSearchCardholderNameField(String name) {
        searchCardholderName.clear();
        searchCardholderName.sendKeys(name);
    }

    public void clickSearch() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void selectFirstCheckbox() {
        waits.waitForElementToBeClickable(firstAvailableCheckbox);
        firstAvailableCheckbox.click();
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
        Actions actions = new Actions(driver);
        actions.moveToElement(mainActionHover)
                .build()
                .perform();
        String path = "//img[@alt=\"Link entity to current case\"]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void clickLinkCardToExistingCaseMassActionButton() {
        waits.waitForElementToBeClickableAndClick(linkCardToExistingCaseMassActionButton);
    }

    public void clickLinkAccountToNewAlertIcon() {
        waits.waitForElementToBeClickableAndClick(linkCustomerToNewAlertIcon);
    }

    public void fillRequiredToCreateNewAlertFields() {
        waits.waitForElementVisibility(descriptionField);
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        descriptionField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
        waits.waitForElementToBeClickableAndClick(continueButton);
        scoreField.sendKeys("5");
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void clickLinkCardToNewCaseIcon() {
        waits.waitForElementToBeClickableAndClick(linkCardToNewCaseIcon);
    }

    public void fillRequiredToCreateNewCaseFields() {
        waits.waitForElementVisibility(caseNameField);
        caseNameField.sendKeys(utils.getTextWithUniqueTimestamp("BEAST text"));
        scenarioDataContainer.putValue("caseName", utils.getTextWithUniqueTimestamp("BEAST text"));
        waits.waitForElementVisibility(caseDescriptionField);
        caseDescriptionField.sendKeys(utils.getTextWithUniqueTimestamp("BEAST text"));
    }

    public void clickContinue() {
        waits.waitForElementToBeClickableAndClick(continueButton);
    }

    public void clickSave() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }
}