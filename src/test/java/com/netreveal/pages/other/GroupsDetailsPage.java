package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.List;
import java.util.stream.Collectors;

public class GroupsDetailsPage extends CommonNetRevealPage<GroupsDetailsPage> {
    public static GroupsDetailsPage initGroupsDetailsPage() {
        return new GroupsDetailsPage().get();
    }

    @FindBy(xpath = "//select[contains(@id,\'base_UserDetailGroups__toListField\')]")
    private WebElement memberOfSelect;

    public void goToTab(String tabName) {
        By xpath = By.xpath("//ul[contains(concat(\' \',normalize-space(@class),\' \'),\'tabs multipleTabs\')]"
                + "//a[text() = \'" + tabName + "\']");
        waits.waitForElementToBeClickableAndClick(xpath);
    }

    public boolean isMemberOfGroup(String groupName) {
        return selectToListOfValues(memberOfSelect).contains(groupName);
    }

    private List<String> selectToListOfValues(WebElement element) {
        waits.waitForElementVisibility(element);
        List<WebElement> selectOptions = new Select(element).getOptions();
        return selectOptions.stream()
                .map(WebElement::getText)
                .collect(Collectors.toList());
    }

}
