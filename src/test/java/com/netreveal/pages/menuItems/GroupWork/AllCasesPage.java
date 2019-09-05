package com.netreveal.pages.menuItems.GroupWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.MyCases;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.concurrent.TimeUnit;

public class AllCasesPage extends CommonNetRevealPage<AllCasesPage> {
    public static AllCasesPage initAllCasesPage() {
        return new AllCasesPage().get();
    }

    @FindBy(id = "EIM_SearchCase_1__ORGUNIT_ID")
    private WebElement organizationUnitDropDown;

    @FindBy(id = "EIM_SearchOtherAttributes")
    private WebElement supplementaryAttributesLabel;

    @FindBy(id = "EIM_SearchCase_ISP__STATUS_ID")
    private WebElement caseStatus;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(id = "clear_spanicon")
    private WebElement clearButton;

    @FindBy(id = "EIM_ListCaseSearchResults_ISP_interactiveListTable_next")
    private WebElement nextResultPage;

    @FindBy(id = "EIM_buttonSection_14EIM_Toolbar_Item_1685_button70_spanicon")
    private WebElement myTasks;

    @FindBy(xpath = "//*[contains(text(),'Assign to me')]")
    private WebElement assignToMe;

    @FindBy(id = "AML_CaseDetails_v32AML__CaseSummary_Update_v3210_spanicon")
    private WebElement buttonUpdateCaseDetails;

    @FindBy(xpath = "//*[contains(text(),'BEAST-TEST TC03.001')]")
    private WebElement caseNameButton;

    @FindBy(id = "EIM_SearchCase_ISP__EIM_SearchCaseNameIncludes_3")
    private WebElement caseName;

    @FindBy(xpath = "/html/body/div[3]/a[2]/img")
    private WebElement refreshButton;

    public boolean isOrgUnitOptionPresent(String option) {
        try {
            new Select(organizationUnitDropDown).selectByVisibleText(option);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public void openSupplementaryAttributesSection() {
        supplementaryAttributesLabel.click();
    }

    public void selectStatus(String status) {
        String path = "//select[@id=\"EIM_SearchCase_ISP__STATUS_ID\"]/option[contains(text(),\"" + status + "\")]";
        waits.waitForElementToBeClickable(By.xpath(path));
        utils.selectElementByVisibleText(caseStatus, status);
    }

    public void clickSearch() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void assignToMeCase() {
        if (utils.isElementPresent(assignToMe)) {
            waits.waitForElementToBeClickableAndClick(assignToMe);
        } else {
            while (utils.isElementPresent(nextResultPage)) {
                waits.waitForElementToBeClickableAndClick(nextResultPage);
                if (utils.isElementPresent(assignToMe)) {
                    waits.waitForElementToBeClickableAndClick(assignToMe);
                    break;
                }
            }
        }
    }

    public boolean isAssignToMeOptionPresent() {
        waits.waitForElementToBeClickableAndClick(assignToMe);
        try {
            if (buttonUpdateCaseDetails.isEnabled()) {
                return true;
            } else {
                return false;
            }
        } catch (Exception e) {
            return false;
        }
    }

    public void clickOnCaseName() {
        waits.waitForElementToBeClickableAndClick(caseNameButton);
    }

    public void fillMyCasesFields(MyCases myCases) {
        waits.waitForElementVisibility(caseName);
        caseName.sendKeys(myCases.getName());
    }

    /*
    Crone every 5 minutes
     */
    public boolean isAppropriateCaseIdPresent() {
        String path = "//td[contains(text(),'" + scenarioDataContainer.getValue("caseId") + "')]";
        try {
            for (int i = 0; i < 30; i++) {
                waits.waitForElementToBeClickableAndClick(refreshButton);
                TimeUnit.SECONDS.sleep(10);
                if (utils.isElementPresent(By.xpath(path))) {
                    return true;
                }
            }
            return false;
        } catch (Exception e) {
            return false;
        }
    }
}
