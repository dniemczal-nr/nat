package com.netreveal.glue;

import com.netreveal.support.SvnClient;
import com.util.Config;
import io.cucumber.java.en.When;

public class SvnStepDefs {

    private SvnClient svnClient;

    @When("I get Test Users xml file from SVN and put it on local machine to use it in next steps")
    public void iGetTestUsersXmlFileFromSvnAndPutItOnLocalMachineToUseItInNextSteps() {
        svnClient = new SvnClient();
        svnClient.getFileFromSvnRepositoryAndStoreItLocally(Config.getSvnTestUsersDirectory(), "test_data-users.xml",
                Config.getBeastUsersTestFilesFolderPath());
    }

    @When("I get Real Time messages file {string} from SVN and put it on local machine to use it in next steps")
    public void iGetRealTimeMessagesFileFromSvnAndPutItOnLocalMachineToUseItInNextSteps(String fileName) {
        svnClient = new SvnClient();
        svnClient.getFileFromSvnRepositoryAndStoreItLocally(Config.getSvnRealTimeTestMessagesDirectory(), fileName,
                Config.getBeastRealTimeMessagesFolderPath());
    }

    @When("I get CUSTOMERS file {string} from SVN and put it on local machine to use it in next steps")
    public void iGetCustomersFileFromSvnAndPutItOnLocalMachineToUseItInNextSteps(String fileName) {
        svnClient = new SvnClient();
        svnClient.getFileFromSvnRepositoryAndStoreItLocally(Config.getSvnCustomersFileDirectory(), fileName,
                Config.getBeastCustomerTestFilesPath());
    }
}
