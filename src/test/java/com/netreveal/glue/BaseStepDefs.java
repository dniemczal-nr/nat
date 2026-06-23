package com.netreveal.glue;

import com.netreveal.support.DatabaseDataHandler;
import com.netreveal.support.TestDataHandler;
import com.netreveal.support.Utils;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

public class BaseStepDefs {
    protected static final Logger logger = LogManager.getLogger();
    protected final Utils utils = new Utils();
    protected final TestDataHandler testDataHandler = new TestDataHandler();
    protected DatabaseDataHandler db() {
        return DatabaseDataHandler.initDatabaseDataHandler();
    }
}
