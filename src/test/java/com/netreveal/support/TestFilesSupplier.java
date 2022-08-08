package com.netreveal.support;

import com.util.Config;
import java.io.File;

public class TestFilesSupplier {

    public void readEntityTypeSpecFile(EntityType entityType){

    }

    public void generateEntityTypeTestFile(EntityType entityType, String fileName){

    }

    public File getEntityTypeTestFile(EntityType entityType, String fileName) {
        File file = null;
        //test files path added to common variables or sth
        switch (entityType) {
            case TRANSACTION:
                file = new File(Config.getBeastTestFilesFolderPath()
                        + "\\Watchlist\\TestDataAcquisition\\TRANSACTIONS\\TRANSACTIONS_20160108.txt");
                break;
            default:
        }
        return file;
    }

    public File getSpecifiedTestFile(String fileName, String relativePath) {
        String absolutePath = Config.getBeastTestFilesFolderPath() + relativePath + fileName;
        File file = new File(absolutePath);
        return file;
    }
}
