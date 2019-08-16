package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.Arrays;
import java.util.List;

public class CaseDetailsPage extends CommonNetRevealPage<CaseDetailsPage> {
    public static CaseDetailsPage initCaseDetailsPage() {
        return new CaseDetailsPage().get();
    }

    @FindBy(id = "AML_CaseDetails_v32__ORGANIZATION_UNIT")
    private WebElement organizationUnitDropDown;

    @FindBy(id = "AML_CaseDetails_v32__AML__CaseDescription_SpellCheck_Edit_v32")
    private WebElement description;

    @FindBy(id = "AML_CaseDetails_v32__DOM_REP_REASON_CODE_PARENT")
    private WebElement caseCategory;

    @FindBy(id = "AML_CaseDetails_v32__AML__DueDate_Edit_v32")
    private WebElement dueDate;

    @FindBy(id = "AML_CaseDetails_v32__ORGANIZATION_UNIT")
    private WebElement orgUnit;

    @FindBy(id = "AML_CaseDetails_v32__DOM_REP_REASON_CODE")
    private WebElement subCategory;

    @FindBy(id = "AML_CaseDetails_v32__AML__CaseAlternativeIdentifier_Edit_v32")
    private WebElement alternativeIdentifier;

    public boolean isOrgUnitOptionPresent(String option) {
        try {
            new Select(organizationUnitDropDown).selectByVisibleText(option);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public boolean isAccessToCaseActionsForbidden() {
        String actionButtons = "//form[@name=\"EIM_CaseKeyActionForm\"]"
                + "//div[@class=\"collapsibleButtons full\"]/a";
        String disabledActions = "//div[@class=\"collapsibleButtons full\"]"
                + "/a[@class=\"disabledButton textbutton left\"]";
        return driver.findElements(By.xpath(actionButtons)).size()
                == driver.findElements(By.xpath(disabledActions)).size();
    }

    public boolean isAccessToCaseModificationForbidden() {
        List<WebElement> list = Arrays.asList(description, caseCategory, dueDate, orgUnit, subCategory,
                alternativeIdentifier);
        for (WebElement element : list) {
            if (element.isEnabled()) {
                return false;
            }
        }
        return true;
    }
}
