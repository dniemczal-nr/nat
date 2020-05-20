package com.netreveal.pages.menuItems.administration;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.userPages.UserDetailsPage;
import com.netreveal.support.Waits;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class UserPage extends CommonNetRevealPage<UserPage> {

    public static UserPage initUserPage() {
        return new UserPage().get();
    }

    @FindBy(xpath = "//table[contains(@id, \"base_userSearchResults_interactiveListTable\")]")
    private WebElement interactiveListTable;

    @FindBy(xpath = "//input[contains(@id, \"base_userSearchResults_interactiveListTable_base_Users_Login_RO"
            + "_filterCell\")]")
    private WebElement searchUsersLoginTextbox;

    @FindBy(id = "base_userSearchResults_interactiveListTable_processing")
    private WebElement interactiveListTableProcessing;

    @FindBy(xpath = "//table[@id=\"base_userSearchResults_interactiveListTable\"]/tbody/tr[1]/td[contains(@class,"
            + "\"LOGIN\")]/a")
    private WebElement firstLoginOnUsersList;

    private Waits waits = new Waits();

    public void waitForProcessingToFinish() {
        try {
            waits.waitForElementVisibility(interactiveListTableProcessing, 10);
            waits.waitForElementInvisibility(interactiveListTableProcessing);
        } catch (Exception ignored) {
        }
    }

    private void searchUserByLogin(String login) {
        waitForProcessingToFinish();
        waits.waitForElementToBeClickableAndClick(searchUsersLoginTextbox);
        searchUsersLoginTextbox.sendKeys(login);
        waitForProcessingToFinish();
        waits.waitForElementVisibility(firstLoginOnUsersList);
    }

    public UserDetailsPage findUser(String login) {
        searchUserByLogin(login);
        return (UserDetailsPage) new UserDetailsPage().get();
    }

    public void selectFirstUserFromUsersList() {
        utils.waitForTableProcessingToFinish();
        waits.waitForElementToBeClickableAndClick(firstLoginOnUsersList);
    }

    public void selectUserWithLogin(String login) {
        utils.waitForTableProcessingToFinish();
        waits.waitForElementToBeClickable(searchUsersLoginTextbox);
        utils.fillTextField(searchUsersLoginTextbox, login);
        utils.waitForTableProcessingToFinish();
        interactiveListTable.findElement(By.xpath("//td[contains(@class, \"LOGIN\")]/a[text()=\"" + login + "\"]"))
                .click();
    }
}
