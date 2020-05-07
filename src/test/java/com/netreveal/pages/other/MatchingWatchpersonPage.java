package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;

import java.util.ArrayList;
import java.util.List;

public class MatchingWatchpersonPage extends CommonNetRevealPage<MatchingWatchpersonPage> {
    public static MatchingWatchpersonPage initMatchingWatchpersonPage() {
        return new MatchingWatchpersonPage().get();
    }

    public List<Boolean> checkIfWatchpersonDetailsSectionContainsText(List<String> list) {
        boolean isWatchpersonDetailsSectionPresent = utils.isElementPresent(
                By.xpath("//a[text() = 'Watchperson Details']"));
        List<Boolean> booleanList = new ArrayList<>();

        if (isWatchpersonDetailsSectionPresent) {
            list.forEach(element -> {
                By xpath = By.xpath(
                        "//div[contains(@id, 'WatchPersonAndCustomer_Details')]//*[text() = '" + element + "']");
                booleanList.add(utils.isElementPresent(xpath));
            });
        }

        return booleanList;
    }
}

