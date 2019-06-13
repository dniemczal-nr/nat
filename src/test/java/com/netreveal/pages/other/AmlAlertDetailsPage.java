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

    private WebElement getEntitiesDropdown() {
        return entitiesDropdown;
    }

    private WebElement getSubjectsDropdown() {
        return subjectsDropdown;
    }

    private WebElement getContentDropdown() {
        return contentDropdown;
    }

    public WebElement selectDropdown(String dropdownName) {
        WebElement dropdown;
        switch (dropdownName) {
            case "Personnes":
                dropdown = getSubjectsDropdown();
                break;
            case "Entités":
                dropdown = getEntitiesDropdown();
                break;
            case "Contenu":
                dropdown = getContentDropdown();
                break;
            default:
                throw new NoSuchElementException("Incorrect dropdown name. Please try French name of dropdown.");
        }
        return dropdown;
    }

    /**
     * Clicks on an element from dropdown list from Alert Details Page
     * @param dropdown
     * @param value
     */
    public void selectElementFromDropdown(WebElement dropdown, String value) {
        switch (value) {
            case "Alertes apparentées":
                dropdown.findElement(By.xpath("//a[@id=\"EIM_AssembleViewAlertInformation"
                        + "EIM_AlertDetailsAssembleViewCaseInformation_Entities_RelatedAlerts"
                        + "EIM_AlertDetailsAssembleViewCaseInformation_Entities0\"]")).click();
                break;
            case "Dossiers associées":
                dropdown.findElement(By.xpath("//a[@id=\"EIM_AssembleViewAlertInformation"
                        + "EIM_AlertDetailsAssembleViewCaseInformation_Entities_RelatedCases"
                        + "EIM_AlertDetailsAssembleViewCaseInformation_Entities10\"]")).click();
                break;
            case "Comptes":
                dropdown.findElement(By.xpath("//a[@id=\"EIM_AssembleViewAlertInformation"
                        + "EIM_AlertDetailsAssembleViewCaseInformation_Entities_Accounts"
                        + "EIM_AlertDetailsAssembleViewCaseInformation_Entities20\"]")).click();
                break;
            case "Cartes":
                dropdown.findElement(By.xpath("//a[@id=\"EIM_AssembleViewAlertInformation"
                        + "EIM_AlertDetailsAssembleViewCaseInformation_Entities_Cards"
                        + "EIM_AlertDetailsAssembleViewCaseInformation_Entities30\"]")).click();
                break;
            case "Transactions":
                dropdown.findElement(By.xpath("//a[@id=\"EIM_AssembleViewAlertInformation"
                        + "EIM_AlertDetailsAssembleViewCaseInformation_Entities_Transactions"
                        + "EIM_AlertDetailsAssembleViewCaseInformation_Entities40\"]")).click();
                break;
            case "Transactions CB":
                dropdown.findElement(By.xpath("//a[@id=\"EIM_AssembleViewAlertInformation"
                        + "EIM_AlertDetailsAssembleViewCaseInformation_Entities_CB_Transactions"
                        + "EIM_AlertDetailsAssembleViewCaseInformation_Entities50\"]")).click();
                break;
            case "Evènements":
                dropdown.findElement(By.xpath("//a[@id=\"EIM_AssembleViewAlertInformation"
                        + "EIM_AlertDetailsAssembleViewCaseInformation_Entities_Events"
                        + "EIM_AlertDetailsAssembleViewCaseInformation_Entities60\"]")).click();
                break;
            case "Web Events":
                dropdown.findElement(By.xpath("//a[@id=\"EIM_AssembleViewAlertInformation"
                        + "EIM__AlertDetailsAssembleViewCaseInformation_Entities_WebEvents_v42"
                        + "EIM_AlertDetailsAssembleViewCaseInformation_Entities90\"]")).click();
                break;
            case "Applications":
                dropdown.findElement(By.xpath("//a[@id=\"EIM_AssembleViewAlertInformation"
                        + "EIM__AlertDetailsAssembleViewAlertInformation_Entities_Applications"
                        + "EIM_AlertDetailsAssembleViewCaseInformation_Entities100\"]")).click();
                break;
            case "Intervenant / GSF associés":
                dropdown.findElement(By.xpath("//a[@id=\"EIM_AssembleViewAlertInformation"
                        + "EIM_AlertDetailsAssembleViewCaseInformation_Subjects_AssociatedCustomers"
                        + "EIM_AlertDetailsAssembleViewCaseInformation_Subjects0\"]")).click();
                break;
            case "Employés associés":
                dropdown.findElement(By.xpath("//a[@id=\"EIM_AssembleViewAlertInformation"
                        + "EIM_AlertDetailsAssembleViewCaseInformation_Subjects_AssociatedEmployees"
                        + "EIM_AlertDetailsAssembleViewCaseInformation_Subjects1\"]")).click();
                break;
            case "Contreparties associées":
                dropdown.findElement(By.xpath("//a[@id=\"EIM_AssembleViewAlertInformation"
                        + "EIM_AlertDetailsAssembleViewCaseInformation_Subjects_AssociatedCounterparties"
                        + "EIM_AlertDetailsAssembleViewCaseInformation_Subjects10\"]")).click();
                break;
            case "Individus":
                dropdown.findElement(By.xpath("//a[@id=\"EIM_AssembleViewAlertInformation"
                        + "EIM_AlertDetailsAssembleViewCaseInformation_Subjects_OtherAssociatedParties"
                        + "EIM_AlertDetailsAssembleViewCaseInformation_Subjects20\"]")).click();
                break;
            case "Documents attachés":
                dropdown.findElement(By.xpath("//a[@id=\"EIM_AssembleViewAlertInformation"
                        + "EIM_AlertDetailsAssembleViewCaseInformation_Content_AttachedFiles"
                        + "EIM_AlertDetailsAssembleViewCaseInformation_Content0\"]")).click();
                break;
            case "Note":
                dropdown.findElement(By.xpath("//a[@id=\"EIM_AssembleViewAlertInformation"
                        + "EIM_AlertDetailsAssembleViewCaseInformation_Content_Notes"
                        + "EIM_AlertDetailsAssembleViewCaseInformation_Content1\"]")).click();
                break;
            case "Email":
                dropdown.findElement(By.xpath("//a[@id=\"EIM_AssembleViewAlertInformation"
                        + "EIM_AlertDetailsAssembleViewCaseInformation_Content_Email"
                        + "EIM_AlertDetailsAssembleViewCaseInformation_Content2\"]")).click();
                break;
            case "Commentaires":
                dropdown.findElement(By.xpath("//a[@id=\"EIM_AssembleViewAlertInformation"
                        + "EIM_AlertDetailsAssembleViewCaseInformation_Content_Commentary"
                        + "EIM_AlertDetailsAssembleViewCaseInformation_Content4\"]")).click();
                break;
            default:
                throw new NoSuchElementException("Incorrect value entered. Please try French name of  the element");
        }
    }
}