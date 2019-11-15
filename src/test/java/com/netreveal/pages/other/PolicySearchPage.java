package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.InvalidArgumentException;

import java.util.NoSuchElementException;

public class PolicySearchPage extends CommonNetRevealPage<PolicySearchPage> {
    public static PolicySearchPage initPolicySearchPage() {
        return new PolicySearchPage().get();
    }

    public void iOpenPolicyDetailsOfFirstPolicyFromList() {
        String path = "(//tr[@role = 'row' and @class]/child::td/a)[1]";
        try {
            waits.waitForElementToBeClickableAndClick(By.xpath(path));
        } catch (Exception e) {
            throw new NoSuchElementException(e.toString());
        }
    }

    public boolean checkOrderOfTabForSection(String tabName, String orderNo, String sectionName) {
        boolean result = false;
        switch (sectionName) {
            case "Intermediary Policy Details":
                //TODO
                return tabName.equals(driver.findElement(By.xpath(
                        "(//div[@id = 'outerSectionINS_PolicyDetailsContractSummary']//li)[" + orderNo + "]")).getText());
                break;
            case "Operations List":

                break;
            case "Policy Monitor":
                break;
            default:
                throw new InvalidArgumentException("Invalid section name.");
                break;
        }
        //TODO
        return result;
    }
}