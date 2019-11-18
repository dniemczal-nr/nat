package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;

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
}