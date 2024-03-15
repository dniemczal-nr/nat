package com.netreveal.pages.menuItems.administration.authorisation;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;

public class DomainsPage extends CommonNetRevealPage<DomainsPage> {

    public static DomainsPage initDomainsPage() {
        return new DomainsPage().get();
    }

    public void clickOnTheDomain(String domainName) {
        String xpathTemplateDomainLinks = "//a[contains(@class,'node') and contains(text(), '%s')]";
        By locator = By.xpath(xpathTemplateDomainLinks.formatted(domainName));
        WebElement groupLink = driver.findElement(locator);
        groupLink.click();
    }
}
