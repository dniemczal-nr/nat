package com.netreveal.glue;

import com.netreveal.pages.menuItems.ServicesManager.SendTestMessagePage;
import cucumber.api.java.en.Then;
import cucumber.api.java.en.When;

import static com.google.common.truth.Truth.assertThat;

public class ServicesManagerStepDefs {
    private SendTestMessagePage sendTestMessagePage;

    @When("^on the page Send Real-Time Message I am filling Message Text field with message$")
    public void onThePageSendRealTimeMessageIAmFillingMessageTextFieldWithMessage() {
        sendTestMessagePage = SendTestMessagePage.initSendTestMessagePage();
        sendTestMessagePage.fillMessageFieldHardcoded();
    }

    @When("^I am clicking Send on Send Real-Time Message page$")
    public void iAmClickingSendOnSendRealTimeMessagePage() {
        sendTestMessagePage = SendTestMessagePage.initSendTestMessagePage();
        sendTestMessagePage.clickOnSend();
    }

    @Then("^I am checking success message on Send Real-Time Message page$")
    public void iAmCheckingSuccessMessageOnSendRealTimeMessagePage() {
        assertThat(sendTestMessagePage.getSuccessMessage())
                .contains("Action completed successfully");
    }

    @Then("^I am checking success message for all files in svn message directory")
    public void iAmCheckingSuccessMessageForAllFilesInSvnMessageDirectory() {
        sendTestMessagePage = SendTestMessagePage.initSendTestMessagePage();
        sendTestMessagePage.checkSuccessMessageForAllFilesInSvnMessageDirectory();
    }
}
