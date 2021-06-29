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
    private WebElement firstAvailableCheckbox;

    @FindBy(xpath = "//span[contains(@id,'CardsLinkToCurrentCase')]/img")
    private WebElement linkCardToCurrentCaseMassActionButton;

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

    @FindBy(xpath = "//img[contains(@alt,'existing case')]")
    private WebElement linkCardToExistingCaseIcon;

    @FindBy(xpath = "//input[contains(@name,'CASE_IDENTIFIER')]")
    private WebElement caseIdField;

    @FindBy(xpath = "(//td[contains(@class,'SELECT_CASE')]/a)[1]")
    private WebElement firstCaseName;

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

    public void clickLinkCardToExistingCaseIcon() {
        waits.waitForElementToBeClickableAndClick(linkCardToExistingCaseIcon);
    }

    public void findCaseById(String caseId) {
        waits.waitForElementVisibility(caseIdField);
        caseIdField.clear();
        caseIdField.sendKeys(caseId);
        searchButton.click();
    }

    public void getFirstCaseName() {
        String caseName = firstCaseName.getText();
        String selectedCaseName = caseName.substring(7);
        scenarioDataContainer.putValue("caseName", selectedCaseName);
    }

    public void selectFirstCase() {
        waits.waitForElementToBeClickableAndClick(firstCaseName);
    }
}