package com.frameworkium.bdd;

import com.netreveal.support.TestDataHandler;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.testng.IRetryAnalyzer;
import org.testng.ITestResult;

import java.io.File;

public class RetryAnalyzer implements IRetryAnalyzer {

    private static final Logger logger = LogManager.getLogger();
    private TestDataHandler testDataHandler;
    int counter = 0;
    int retryLimit = 2;
    /*
     * (non-Javadoc)
     * @see org.testng.IRetryAnalyzer#retry(org.testng.ITestResult)
     *
     * This method decides how many times a test needs to be rerun.
     * TestNg will call this method every time a test fails. So we
     * can put some code in here to decide when to rerun the test.
     *
     * Note: This method will return true if a tests needs to be retried
     * and false it not.
     *
     */

    @Override
    public boolean retry(ITestResult result) {
        testDataHandler = new TestDataHandler();
        String lockedEntitiesDirPath = "./target/lockedEntities_" + Thread.currentThread().getName();
        String lockedEntityInfoFileName = "entityLocked.txt";
        File lockedEntityInfoFile = new File(lockedEntitiesDirPath + File.separator + lockedEntityInfoFileName);
        if (counter < retryLimit && lockedEntityInfoFile.exists()) {
            logger.info("Scenario FAILURE caused by locked entity. TEST WILL BE RETRIED.");
            testDataHandler.renameLocalFile(lockedEntitiesDirPath, "entityLocked.txt",
                    testDataHandler.readLocalFile(lockedEntitiesDirPath + File.separator + lockedEntityInfoFileName));
            counter++;
            return true;
        } else if (counter == retryLimit && lockedEntityInfoFile.exists()) {
            testDataHandler.renameLocalFile(lockedEntitiesDirPath, lockedEntityInfoFileName,
                    testDataHandler.readLocalFile(lockedEntitiesDirPath + File.separator + lockedEntityInfoFileName));
        }
        return false;
    }
}