package com.netreveal.pages.menuItems.administration.queuingAndRouting;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;

import java.util.regex.Matcher;
import java.util.regex.Pattern;

public class ManageSubscribersPage extends CommonNetRevealPage<ManageSubscribersPage> {

    public static ManageSubscribersPage initManageSubscribersPage() {
        return new ManageSubscribersPage().get();
    }

    public void selectCheckboxWithDesiredQueue(String queueName) {
        String checkboxBaseXpath = String.format("//span[contains(text(), '%s')]//ancestor::td//input[contains(@type, "
                + "'checkbox') and contains(@name, 'checkedRow')]//following-sibling::label", queueName);
        String xpathForTrValue = String.format("//span[contains(text(), '%s')]//ancestor::tr[contains(@id, "
                + "'wqr_candidate_queues_sectionrow')]", queueName);
        Pattern pattern = Pattern.compile("\\d+$");
        Matcher matcher = pattern.matcher(driver.findElement(By.xpath(xpathForTrValue)).getAttribute("id"));
        int rowNo;
        if (matcher.find()) {
            rowNo = Integer.parseInt(matcher.group()) + 1;
        } else {
            throw new IllegalArgumentException("No number found at the end of the string");
        }
        String checkboxFinalXpath = "(" + checkboxBaseXpath + ")[" + rowNo + "]";
        waits.waitForElementToBeClickableAndClick(driver.findElement(By.xpath(checkboxFinalXpath)));
    }
}
