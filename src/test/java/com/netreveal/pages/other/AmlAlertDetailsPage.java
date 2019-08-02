package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;

import java.util.Calendar;
import java.util.NoSuchElementException;

public class AmlAlertDetailsPage extends CommonNetRevealPage<AmlAlertDetailsPage> {
    public static AmlAlertDetailsPage initAmlAlertDetailsPage() {
        return new AmlAlertDetailsPage().get();
    }

    @FindBy(id = "AML__uAssignAlert_spanicon")
    private WebElement assignAlert;

    @FindBy(id = "EIM__uAlertAssignToMe_spanicon")
    private WebElement assignAlertToMe;

    @FindBy(id = "EIM_searchEIMUser__EIM_searchEIMUser_userName")
    private WebElement userSearch;

    @FindBy(id = "Rechercher_spanicon")
    private WebElement searchButton;

    @FindBy(id = "EIM_MatchingUserResults_listTable")
    private WebElement resultsTable;

    @FindBy(id = "EIM_ReasonAndCommentEdit__EIM_Comment")
    private WebElement commentField;

    @FindBy(id = "Sauvegarder_spanicon")
    private WebElement saveButton;

    @FindBy(xpath = "//span[@class=\"pairRight fieldspan_AML__Status_RO_v32 \"]")
    private WebElement alertStatus;

    @FindBy(id = "AML__SMAlertManagement_v32tab")
    private WebElement managementTab;

    @FindBy(xpath = "//span[@class=\"pairRight fieldspan_AML__AssignedTo_RO_v32 \"]")
    private WebElement assignedTo;

    @FindBy(id = "AML__PeopleAndDates_RO_v32")
    private WebElement peopleAndDates;

    @FindBy(id = "AML__uCloseAlertwithSC(Assigned)_spanicon")
    private WebElement closeWithClarificationButton;

    @FindBy(id = "AML__uCloseAlertNonSusp(Triage)_v32_spanicon")
    private WebElement closeAlertNonSuspButton;

    @FindBy(id = "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_Entities30_dd_icon")
    private WebElement entitiesDropdown;

    @FindBy(id = "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_Subjects20_dd_icon")
    private WebElement subjectsDropdown;

    @FindBy(id = "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_Content40_dd_icon")
    private WebElement contentDropdown;

    @FindBy(xpath = "//div[@id=\"outerSectionEIM_AlertKeyAction\"]"
            + "//div[contains(concat(' ',normalize-space(@class),' '),' collapsibleButtons ')]/a[1]")
    private WebElement firstAction;


    private WebElement processing;

    public void selectAlertAction(String action) {
        switch (action) {
            case "Nouvelle alerte":
                assignAlertToUser("admin");
                break;
            case "Assigner à moi-même":
                assignAlertToMe();
                break;
            case "Clôturer avec clarification satisfaisante":
                closeAlertForSpecificAction(closeWithClarificationButton);
                break;
            case "Clôturer dans l’absence d’indice LCB":
                closeAlertForSpecificAction(closeAlertNonSuspButton);
                break;
            default:
                System.out.println("Action not found");
                break;
        }
    }

    private void assignAlertToMe() {
        waits.waitForElementToBeClickable(firstAction);
        new Actions(driver).pause(3000)
                .moveToElement(firstAction)
                .pause(3000)
                .moveToElement(assignAlertToMe)
                .click(assignAlertToMe)
                .build()
                .perform();
        waits.waitForElementVisibility(commentField);
        commentField.sendKeys("Automatic Test " + Calendar.getInstance().getTime());
        saveButton.click();
    }

    private void assignAlertToUser(String username) {
        waits.waitForElementToBeClickable(firstAction);
        new Actions(driver).pause(3000)
                .moveToElement(firstAction)
                .pause(3000)
                .moveToElement(assignAlert)
                .click(assignAlert)
                .build()
                .perform();
        waits.waitForElementVisibility(userSearch);
        userSearch.sendKeys("a%");
        searchButton.click();
        waits.waitForElementVisibility(resultsTable);
        driver.findElement(By.xpath("//a[contains(text(),\"" + username + "\")]")).click();
        waits.waitForElementVisibility(commentField);
        commentField.sendKeys("Automatic Test " + Calendar.getInstance().getTime());
        saveButton.click();
    }

    public String getAlertStatus() {
        return alertStatus.getText();
    }

    public String getAssignedTo() {
        if (!assignedTo.isDisplayed()) {
            peopleAndDates.click();
            waits.waitForElementVisibility(assignedTo);
        }
        return assignedTo.getText();
    }

    public void selectManagementOfTheAlertTab() {
        if (utils.isElementPresent(By.id("AML__SMAlertManagement_v32tab"))) {
            managementTab.click();
        }
    }

    private void closeAlertForSpecificAction(WebElement element) {
        waits.waitForElementToBeClickable(firstAction);
        new Actions(driver).pause(3000)
                .moveToElement(firstAction)
                .pause(3000)
                .moveToElement(element)
                .click(element)
                .build()
                .perform();
        waits.waitForElementVisibility(commentField);
        commentField.sendKeys("Automatic Test " + Calendar.getInstance().getTime());
        saveButton.click();
    }

    public boolean isButtonDisplayed(String buttonName) {
        String path = "//form[@name=\"EIM_AlertKeyActionForm\"]//span[text()=\"" + buttonName + "\"]";
        return utils.isElementPresent(By.xpath(path));
    }

    public WebElement selectAndClickDropdown(String dropdownName) {
        WebElement dropdown;
        switch (dropdownName) {
            case "Personnes":
                dropdown = subjectsDropdown;
                break;
            case "Entités":
                dropdown = entitiesDropdown;
                break;
            case "Contenu":
                dropdown = contentDropdown;
                break;
            default:
                throw new NoSuchElementException("Incorrect dropdown name. Please try French name of dropdown.");
        }
        dropdown.click();
        return dropdown;
    }

    /**
     * @param dropdown
     * @param value
     */
    public void selectElementFromDropdown(WebElement dropdown, String value) {
        dropdown.findElement(By.xpath("//a[@title=\"" + value + "\"]/span")).click();
    }
}