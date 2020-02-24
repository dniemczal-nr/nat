package com.netreveal.pages.keyActions;

import com.netreveal.pages.CommonNetRevealPage;
import com.util.ExceptionHelper;
import cucumber.api.DataTable;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.ArrayList;
import java.util.List;

public class CaseReasonPage extends CommonNetRevealPage<CaseReasonPage> {
    public static CaseReasonPage initCaseReasonPage() {
        return new CaseReasonPage().get();
    }

    @FindBy(xpath = "//*[contains(@name,\'COMMENT\')]")
    private WebElement commentField;

    @FindBy(xpath = "//*[contains(@name,\'REASON_CODE\')]")
    private WebElement alertReason;

    public void addDefaultComment() {
        addDefaultComment(commentField);
    }

    public boolean verifyCaseReason(DataTable dataTable) {
        List<String> alertReasonList = getCaseReasonList(alertReason);
        List<String> list = dataTable.asList(String.class);
        for (String element : list) {
            System.out.println("Checking is option " + element + " is present");
            if (!isCaseReasonCorrect(alertReasonList, element)) {
                ExceptionHelper.elementNotFoundInDropdown(element);
                return false;
            }
        }
        return true;
    }

    private void saveReason() {
        waits.waitForElementToBeClickableAndClick(returnButtonByLinkName("Save"));
        dateFromServer.saveDateToCommonContainer();
    }

    public void saveReasonAndCommend() {
        saveReason();
    }

    private Boolean isCaseReasonCorrect(List<String> caseReasonList, String value) {
        return caseReasonList.contains(value);
    }

    private List<String> getCaseReasonList(WebElement field) {
        List list = new Select(field).getOptions();
        List<String> reasons = new ArrayList<>();
        for (Object aList : list) {
            WebElement element = (WebElement) aList;
            reasons.add(element.getText().replaceAll("/[^0-9a-zA-Z]+/g",""));
        }
        return reasons;
    }

    public void selectReasonFromDropdown(String dropdownOption) {
        waits.waitForElementVisibility(alertReason);
        selectElementByVisibleText(alertReason, dropdownOption);
    }

}
