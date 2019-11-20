package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.NoSuchElementException;

public class PolicySearchPage extends CommonNetRevealPage<PolicySearchPage> {
    public static PolicySearchPage initPolicySearchPage() {
        return new PolicySearchPage().get();
    }

    @FindBy(id = "INS_SearchPolicy__INS_SearchPolicyPolicyNumber")
    private WebElement policyNumberInputField;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;
    
    public void iOpenPolicyDetailsOfFirstPolicyFromList() {
        String path = "(//tr[@role = 'row' and @class]/child::td/a)[1]";
        try {
            waits.waitForElementToBeClickableAndClick(By.xpath(path));
        } catch (Exception e) {
            throw new NoSuchElementException(e.toString());
        }
    }

    public void iOpenDetailsOfPolicyFetchedFromDatabase(String policyId) {
        waits.waitForElementVisibility(policyNumberInputField);
        policyNumberInputField.clear();
        policyNumberInputField.sendKeys(policyId);
        searchButton.click();
        iOpenPolicyDetailsOfFirstPolicyFromList();
    }

}