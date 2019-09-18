package com.netreveal.pages.menuItems.Cdd;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;

public class SharedListsManagementPage extends CommonNetRevealPage<SharedListsManagementPage> {
    public static SharedListsManagementPage initSharedListsManagementPage() {
        return new SharedListsManagementPage().get();
    }

    public void openConfigurationDetails(String id) {
        driver.findElement(By.xpath("//a[text()=\"" + id + "\"]")).click();
    }
}