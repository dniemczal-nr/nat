package com.netreveal.support.generators;

import com.netreveal.glue.StepDefs;
import com.netreveal.glue.WatchlistManagerStepDefs;
import com.netreveal.pages.menuItems.watchlistManager.SendTestMessageWlmPage;
import com.netreveal.support.CommonDataHolder;
import com.netreveal.support.FileReaderSupport;

public class TestFilesGenerator {
    private static String[] GenerateTestFilesGenerateTestFiles = {"camt027/message2_1.xml",
            "camt027/message2_2.xml",
            "camt027/message2_3.xml",
            "camt027/message2_4.xml",
            "camt054/message2_1.xml",
            "camt054/message2_2.xml",
            "camt056/message2_1.xml",
            "camt056/message2_2.xml",
            "camt057/message2_1.xml",
            "camt057/message2_2.xml",
            "camt105/message2_1.xml",
            "camt105/message2_2.xml",
            "camt105/message2_3.xml",
            "camt106/message2_1.xml",
            "camt106/message2_2.xml",
            "camt106/message2_3.xml",
            "camt107/message2_1.xml",
            "camt998/message2_1.xml",
            "head001/message2_1.xml",
            "head001/message2_2.xml",
            "pacs003/message2_1.xml",
            "pacs004/message2_1.xml",
            "pacs004/message2_2.xml",
            "pacs008/message2_1.xml",
            "pacs008/message2_2.xml",
            "pacs008/message2_3.xml",
            "pacs009/message2_1.xml",
            "pacs009/message2_2.xml",
            "pacs010/message2_1.xml",
            "pain001/message2_1.xml",
            "pain008/message2_1.xml",
    };

    public static void main(String[] args) {
        // mvn
        System.setProperty("browser", "chrome");
        System.setProperty("application.environment", "QA2");
        System.setProperty("application.hostname", "ui-lb.qa2.ispwlm.fs.caws.local");
        System.setProperty("customBrowserImpl", "com.util.ChromeOptionsImpl");
        System.out.println("Starting message sending process. Please wait...");
        StepDefs defs = new StepDefs();
        defs.iOpenNetRevealEnvironment();
        defs.iLogIntoNetRevealAs("admin");
        defs.iAmOnMainMenu();
        defs.iOpenMenuItem("Watchlist Manager->Test Message");
        WatchlistManagerStepDefs watchlistManagerStepDefs = new WatchlistManagerStepDefs();
        watchlistManagerStepDefs.iChangeTheDataSourceOnTestMessageScreenTo("GenericTransaction");
        for (String message : GenerateTestFilesGenerateTestFiles) {
            String content = FileReaderSupport.read(message);
            SendTestMessageWlmPage sendTestMessageWlmPage;
            sendTestMessageWlmPage = SendTestMessageWlmPage.initSendTestMessageWlmPage();
            sendTestMessageWlmPage.enterSwiftMessageToTextArea(content);
            watchlistManagerStepDefs.iSubmitTheTestMessageWlm();
            watchlistManagerStepDefs.iReadAndRememberAllOfTheParsedFields();
            System.out.println("Message " + message);
            System.out.println(CommonDataHolder.getInstance().getParsedFields());
        }
    }

}
