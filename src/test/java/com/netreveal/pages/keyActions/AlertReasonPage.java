package com.netreveal.pages.keyActions;

import com.netreveal.pages.CommonNetRevealPage;
import com.util.ExceptionHelper;
import cucumber.api.DataTable;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.ArrayList;
import java.util.List;

public class AlertReasonPage extends CommonNetRevealPage<AlertReasonPage> {
    public static AlertReasonPage initAlertReasonPage() {
        return new AlertReasonPage().get();
    }

    @FindBy(xpath = "//select[contains(@name,\'REASON_CODE\')]")
    private WebElement alertReason;

    @FindBy(xpath = "//*[contains(@name,\'COMMENT\')]")
    private WebElement commentField;

    public void addDefaultComment() {
        addDefaultComment(commentField);
    }

    public boolean verifyAlertReason(DataTable dataTable) {
        List<String> alertReasonList = getAlertReasonList(alertReason);
        List<String> list = dataTable.asList(String.class);
        for (String element : list) {
            System.out.println("Checking is option " + element + " is present");
            if (!isAlertReasonCorrect(alertReasonList, element)) {
                ExceptionHelper.elementNotFoundInDropdown(element);
                return false;
            }
        }
        return true;
    }

    public void assignUserWithReason(String reason) {
        assignAlertToUser(reason);
    }

    private void saveReason() {
        waits.waitForElementToBeClickableAndClick(returnButtonByLinkName("Save"));
        dateFromServer.saveDateToCommonContainer();
    }

    private void assignAlertToUser(String reason) {
        addDefaultComment(commentField);
        selectElementFromDropdownByOption(reason);
        saveReason();
    }

    public void saveReasonAndCommend() {
        saveReason();
    }

    private Boolean isAlertReasonCorrect(List<String> alertReasonList, String value) {
        return alertReasonList.contains(value);
    }

    private List<String> getAlertReasonList(WebElement field) {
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
