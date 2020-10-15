package com.netreveal.support;

import org.apache.commons.collections4.CollectionUtils;
import org.apache.poi.openxml4j.util.ZipSecureFile;
import org.apache.poi.ss.usermodel.*;
import org.junit.platform.commons.util.StringUtils;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.sql.SQLException;
import java.util.*;
import java.util.stream.Collectors;

import static com.util.Config.*;

public class DataGeneration {
    /**
     *
     */
    public void modifyExistingWorkbookCb() throws Exception {
        String dateFromServer = new SshClient(getIspSmbdHostname(), getIspSmbdUsername(),
                getIspSmbdPassword(), getIspSmbdPublicKey())
                .getFileContentFromSstp();
        ZipSecureFile.setMinInflateRatio(0);
        FileInputStream inputStream = new FileInputStream(getInputExcelFile("CB"));
        Workbook workbook = WorkbookFactory.create(inputStream);
        fillTestSignature(workbook);
        final int year = fillRunTimestampYear(workbook, getDate(dateFromServer));
        final int month = fillRunTimestampMonth(workbook, getDate(dateFromServer));
        final int day = fillRunTimestampDay(workbook, getDate(dateFromServer));
        List<String> timestampsList = getColumnFromExcelFile(workbook, 1, 13);
        Set<String> timestampUnique = new HashSet<String>(timestampsList);
        deleteFilesFromFolder(".\\TestFiles\\DataAquisition\\temp\\transactions");
        deleteFilesFromFolder(".\\TestFiles\\DataAquisition\\temp\\batch");
        for (String unique : timestampUnique) {
            List<String> list = getStringsToPasteInTxtFile(workbook, unique);
            String trimmedUnique = unique.substring(0, 8);
            Files.write(Paths.get(
                    ".\\TestFiles\\DataAquisition\\temp\\transactions\\CB_TRANSACTIONS_"
                            + trimmedUnique + ".txt"), list);
        }
        String endOfDate = year + String.format("%02d", month) + String.format("%02d", day);
        List<String> batchTransactions = getColumnFromExcelFile(workbook, 1, 12);
        Files.write(Paths.get(
                ".\\TestFiles\\DataAquisition\\temp\\batch\\CB_TRANSACTIONS_" + endOfDate + ".txt"), batchTransactions);
        List<String> accountsList = getColumnFromExcelFile(workbook, 2, 0);
        Files.write(Paths.get(
                ".\\TestFiles\\DataAquisition\\temp\\batch\\ACCOUNTS_" + endOfDate + ".txt"), accountsList);
        List<String> customersList = getColumnFromExcelFile(workbook, 5, 3);
        Files.write(Paths.get(
                ".\\TestFiles\\DataAquisition\\temp\\batch\\CUSTOMERS_" + endOfDate + ".txt"), customersList);
        List<String> counterpartiesList = getColumnFromExcelFile(workbook, 6, 3);
        Files.write(Paths.get(
                ".\\TestFiles\\DataAquisition\\temp\\batch\\COUNTERPARTIES_" + endOfDate + ".txt"), counterpartiesList);
        List<String> counterpartyAccountsList = getColumnFromExcelFile(workbook, 7, 0);
        Files.write(Paths.get(".\\TestFiles\\DataAquisition\\temp\\batch\\COUNTERPARTY_ACCOUNTS_"
                + endOfDate + ".txt"), counterpartyAccountsList);
        List<String> customerAccountLinkList = getColumnFromExcelFile(workbook, 8, 0);
        Files.write(Paths.get(".\\TestFiles\\DataAquisition\\temp\\batch\\CUSTOMER_ACCOUNT_LINK_"
                + endOfDate + ".txt"), customerAccountLinkList);
        List<String> countryList = getColumnFromExcelFile(workbook, 3, 0);
        Files.write(Paths.get(".\\TestFiles\\DataAquisition\\temp\\batch\\COUNTRY_"
                + endOfDate + ".txt"), countryList);
        List<String> countryOrg = getColumnFromExcelFile(workbook, 4, 0);
        Files.write(Paths.get(".\\TestFiles\\DataAquisition\\temp\\batch\\COUNTRY_ORG_"
                + endOfDate + ".txt"), countryOrg);
        String orgunit = workbook.getSheetAt(0).getRow(10).getCell(1).getStringCellValue();
        Files.write(Paths.get(".\\TestFiles\\DataAquisition\\endofday" + orgunit + ".txt"),
                Collections.singleton(endOfDate));
        inputStream.close();
        FileOutputStream fileOut =
                new FileOutputStream(getInputExcelFile("CB"));
        workbook.write(fileOut);
        workbook.close();
        fileOut.close();
    }

    private void deleteFilesFromFolder(String path) {
        File[] directory = new File(path).listFiles();
        assert directory != null;
        for (File file : directory) {
            if (file.isFile()) {
                file.delete();
            }
        }
    }

    private String getInputExcelFile(String type) {
        String downloadDirectory = System.getProperty("user.dir")
                + File.separator + "TestFiles\\DataAquisition\\temp\\" + type;
        File[] directory = new File(downloadDirectory).listFiles();
        String filename = "";
        assert directory != null;
        for (File file : directory) {
            if (file.isFile()) {
                filename = (file.getName());
            }
        }
        return (System.getProperty("user.dir")
                + File.separator + "TestFiles\\DataAquisition\\temp\\" + type + File.separator + filename);
    }

    private String getDSResultExcelFile() {
        String downloadDirectory = System.getProperty("user.dir")
                + File.separator + "TestFiles\\DataAquisition\\Newest";
        File[] directory = new File(downloadDirectory).listFiles();
        String filename = "";
        assert directory != null;
        for (File file : directory) {
            if (file.isFile() & file.getName().contains("DS")) {
                filename = (file.getName());
            }
        }
        return (System.getProperty("user.dir")
                + File.separator + "TestFiles\\DataAquisition\\Newest" +  File.separator + filename);
    }

    public static void configureZipBombDetection() {
        ZipSecureFile.setMinInflateRatio(0.001);
    }

    public void modifyExistingWorkbookDs() throws Exception {
        String dateFromServer = new SshClient(getIspSmbdHostname(), getIspSmbdUsername(),
                getIspSmbdPassword(), getIspSmbdPublicKey())
                .getDsFileContentFromSstp();
        FileInputStream inputStream = new FileInputStream(getInputExcelFile("DS"));
        Workbook workbook = WorkbookFactory.create(inputStream);
        fillTestSignature(workbook);
        final int year = fillRunTimestampYear(workbook, getDate(dateFromServer));
        final int month = fillRunTimestampMonth(workbook, getDate(dateFromServer));
        final int day = fillRunTimestampDay(workbook, getDate(dateFromServer));
        List<String> timestampsList = getColumnFromExcelFile(workbook, 1, 13);
        Set<String> timestampUnique = new HashSet<String>(timestampsList);
        deleteFilesFromFolder(".\\TestFiles\\DataAquisition\\temp\\transactions_Ds");
        deleteFilesFromFolder(".\\TestFiles\\DataAquisition\\temp\\batch");
        for (String unique : timestampUnique) {
            List<String> list = getStringsToPasteInTxtFile(workbook, unique);
            String trimmedUnique = unique.substring(0, 8);
            Files.write(Paths.get(
                    ".\\TestFiles\\DataAquisition\\temp\\transactions_Ds\\TRANSACTIONS_"
                            + trimmedUnique + ".txt"), list);
        }
        String endOfDate = year + String.format("%02d", month) + String.format("%02d", day);
        List<String> batchTransactions = getColumnFromExcelFile(workbook, 1, 12);
        Files.write(Paths.get(
                ".\\TestFiles\\DataAquisition\\temp\\batch\\TRANSACTIONS_" + endOfDate + ".txt"), batchTransactions);
        List<String> accountsList = getColumnFromExcelFile(workbook, 2, 0);
        Files.write(Paths.get(
                ".\\TestFiles\\DataAquisition\\temp\\batch\\ACCOUNTS_" + endOfDate + ".txt"), accountsList);
        List<String> customersList = getColumnFromExcelFile(workbook, 5, 3);
        Files.write(Paths.get(
                ".\\TestFiles\\DataAquisition\\temp\\batch\\CUSTOMERS_" + endOfDate + ".txt"), customersList);
        List<String> customerAccountLinkList = getColumnFromExcelFile(workbook, 6, 0);
        Files.write(Paths.get(".\\TestFiles\\DataAquisition\\temp\\batch\\CUSTOMER_ACCOUNT_LINK_"
                + endOfDate + ".txt"), customerAccountLinkList);
        List<String> countryList = getColumnFromExcelFile(workbook, 3, 0);
        Files.write(Paths.get(".\\TestFiles\\DataAquisition\\temp\\batch\\COUNTRY_"
                + endOfDate + ".txt"), countryList);
        List<String> countryOrgList = getColumnFromExcelFile(workbook, 4, 0);
        Files.write(Paths.get(".\\TestFiles\\DataAquisition\\temp\\batch\\COUNTRY_ORG_"
                + endOfDate + ".txt"), countryOrgList);
        List<String> endDate = Collections.singletonList(endOfDate);
        String orgunit = workbook.getSheetAt(0).getRow(10).getCell(1).getStringCellValue();
        Files.write(Paths.get(".\\TestFiles\\DataAquisition\\endofday" + orgunit + ".txt"),
                endDate);
        inputStream.close();
        FileOutputStream fileOut =
                new FileOutputStream(getInputExcelFile("DS"));
        workbook.write(fileOut);
        workbook.close();
        fileOut.close();
    }

    private List<String> getStringsToPasteInTxtFile(Workbook workbook, String timestamp) {
        ArrayList<String> list = new ArrayList<String>();
        int workingRow = 1;
        Sheet sheet = workbook.getSheetAt(1);
        Row row = sheet.getRow(workingRow);
        Cell cell;
        Cell cell2;
        FormulaEvaluator evaluator = workbook.getCreationHelper().createFormulaEvaluator();
        while (!checkIfRowIsEmpty(row)) {
            cell = row.getCell(13);
            CellValue cellValue = evaluator.evaluate(cell);
            cell.setCellValue(cellValue.getStringValue());
            if (cell.getStringCellValue().equals(timestamp)) {
                cell2 = row.getCell(12);
                cellValue = evaluator.evaluate(cell2);
                cell2.setCellValue(cellValue.getStringValue());
                list.add(cell2.getStringCellValue());
            }
            workingRow = workingRow + 1;
            row = sheet.getRow(workingRow);
        }
        return list;
    }

    static List<String> getColumnFromExcelFile(Workbook workbook, int sheet, int column) {
        ArrayList<String> list = new ArrayList<>();
        int workingRow = 1;
        Sheet workingSheet = workbook.getSheetAt(sheet);
        Row row = workingSheet.getRow(workingRow);
        Cell cell;
        FormulaEvaluator evaluator = workbook.getCreationHelper().createFormulaEvaluator();
        while (!checkIfRowIsEmpty(row)) {
            cell = row.getCell(column);
            CellValue cellValue = evaluator.evaluate(cell);
            cell.setCellValue(cellValue.getStringValue());
            list.add(cell.getStringCellValue());
            workingRow = workingRow + 1;
            row = workingSheet.getRow(workingRow);
        }
        return list;
    }

    private void fillTestSignature(Workbook workbook) {
        Sheet sheet = workbook.getSheetAt(0);
        Row row = sheet.getRow(12);
        Cell cell = row.getCell(1);
        if (cell.getStringCellValue().startsWith("AT")) {
            int previousTestSignature = Integer.parseInt(cell.getStringCellValue().subSequence(2, 5).toString());
            if (previousTestSignature == 999) {
                cell.setCellValue("AT000");
            } else if (previousTestSignature < 10) {
                cell.setCellValue("AT00" + (previousTestSignature + 1));
            } else if (previousTestSignature < 100) {
                cell.setCellValue("AT0" + (previousTestSignature + 1));
            } else {
                cell.setCellValue("AT" + (previousTestSignature + 1));
            }
        }
    }

    private int fillRunTimestampYear(Workbook workbook, Calendar date) {
        Sheet sheet = workbook.getSheetAt(0);
        int year = date.get(Calendar.YEAR);
        //Row row = sheet.getRow(16);
        //Cell cell = row.getCell(1);
        //cell.setCellValue(year);
        return year;
    }

    private int fillRunTimestampMonth(Workbook workbook, Calendar date) {
        Sheet sheet = workbook.getSheetAt(0);
        int month = date.get(Calendar.MONTH);
        //Row row = sheet.getRow(16);
        //Cell cell = row.getCell(2);
        //cell.setCellValue(String.format("%02d", month));
        return month;
    }

    private int fillRunTimestampDay(Workbook workbook, Calendar date) {
        Sheet sheet = workbook.getSheetAt(0);
        int day = date.get(Calendar.DAY_OF_MONTH);
        //Row row = sheet.getRow(16);
        //Cell cell = row.getCell(3);
        //cell.setCellValue(String.format("%02d", day));
        return day;
    }

    private Calendar getDate(String date) {
        String yearGotten = date.substring(0, 4);
        String monthGotten = date.substring(4, 6);
        String dayGotten = date.substring(6, 8);
        Calendar dateGotten = Calendar.getInstance();
        //noinspection MagicConstant
        dateGotten.set(Integer.parseInt(yearGotten), Integer.parseInt(monthGotten), Integer.parseInt(dayGotten));
        dateGotten.add(Calendar.DAY_OF_MONTH, 1);
        return dateGotten;
    }

    private static boolean checkIfRowIsEmpty(Row row) {
        if (row == null) {
            return true;
        }
        if (row.getLastCellNum() <= 0) {
            return true;
        }
        for (int cellNum = row.getFirstCellNum(); cellNum < row.getLastCellNum(); cellNum++) {
            Cell cell = row.getCell(cellNum);
            if (cell != null && cell.getCellTypeEnum() != CellType.BLANK && StringUtils.isNotBlank(cell.toString())) {
                return false;
            }
        }
        return true;
    }

    public void checkDetection() throws IOException, SQLException {
        FileInputStream inputStream = new FileInputStream(getInputExcelFile("CB"));
        ZipSecureFile.setMinInflateRatio(0);
        Workbook workbook = WorkbookFactory.create(inputStream);
        List<String> scenarioList = getColumnFromExcelFile(workbook, 1, 0);
        Set<String> scenarioUnique = new HashSet<String>(scenarioList);
        scenarioUnique = scenarioUnique.stream().sorted().collect(Collectors.toCollection(LinkedHashSet::new));
        String signature = workbook.getSheetAt(0).getRow(12).getCell(1).getStringCellValue();
        DatabaseOperations databaseOperations = new DatabaseOperations();
        List<String> raport = new ArrayList<String>();
        int workingRow = 1;
        for (String unique : scenarioUnique) {
            raport.add(unique);
            String txnId = databaseOperations.getCbDetection(unique, signature, 13);
            Sheet sheet2 = workbook.getSheetAt(1);
            Row row2 = sheet2.getRow(workingRow);
            CellStyle style;
            while (row2.getCell(0, Row.MissingCellPolicy.CREATE_NULL_AS_BLANK).getStringCellValue().equals(unique)) {
                FormulaEvaluator evaluator = workbook.getCreationHelper().createFormulaEvaluator();
                Cell txnCell = row2.getCell(14);
                CellValue cellValue = evaluator.evaluate(txnCell);
                txnCell.setCellValue(cellValue.getStringValue());
                if (row2.getCell(5).getStringCellValue().equals("DOUBLE DETECTION")) {
                    boolean results = false;
                    if (!row2.getCell(14,
                            Row.MissingCellPolicy.CREATE_NULL_AS_BLANK).getStringCellValue().equals("")) {
                        int index = txnId.indexOf(row2.getCell(14).getStringCellValue());
                        int times = 1;
                        while (index >= 0) {
                            index = txnId.indexOf(row2.getCell(14).getStringCellValue(), index + 1);
                            if (!(index == -1)) {
                                ++times;
                            }
                        }
                        results = (times == 2);
                    }
                    String resoultString = "";
                    if (results) {
                        resoultString = "Passed";
                        style = workbook.createCellStyle();
                        style.setFillForegroundColor(IndexedColors.GREEN.getIndex());
                        style.setFillPattern(FillPatternType.SOLID_FOREGROUND);
                    } else {
                        resoultString = "Failed";
                        style = workbook.createCellStyle();
                        style.setFillForegroundColor(IndexedColors.RED.getIndex());
                        style.setFillPattern(FillPatternType.SOLID_FOREGROUND);
                    }
                    raport.add(row2.getCell(9).toString() + "  " + row2.getCell(5).getStringCellValue() + "  "
                            + resoultString + "\n");
                    Cell cell = row2.getCell(11);
                    cell.setCellValue(resoultString);
                    cell.setCellStyle(style);
                } else if (row2.getCell(5).getStringCellValue().equals("DETECTION")) {
                    boolean results = false;
                    if (!row2.getCell(14,
                            Row.MissingCellPolicy.CREATE_NULL_AS_BLANK).getStringCellValue().equals("")) {
                        results = (txnId.contains(row2.getCell(14).getStringCellValue()));
                    }
                    String resoultString = "";
                    if (results) {
                        resoultString = "Passed";
                        style = workbook.createCellStyle();
                        style.setFillForegroundColor(IndexedColors.GREEN.getIndex());
                        style.setFillPattern(FillPatternType.SOLID_FOREGROUND);
                    } else {
                        resoultString = "Failed";
                        style = workbook.createCellStyle();
                        style.setFillForegroundColor(IndexedColors.RED.getIndex());
                        style.setFillPattern(FillPatternType.SOLID_FOREGROUND);
                    }
                    raport.add(row2.getCell(9).toString() + "  " + row2.getCell(5).getStringCellValue() + "  "
                            + resoultString + "\n");
                    Cell cell = row2.getCell(11, Row.MissingCellPolicy.CREATE_NULL_AS_BLANK);
                    cell.setCellValue(resoultString);
                    cell.setCellStyle(style);
                } else {
                    boolean results = (txnId.contains(row2.getCell(14,
                            Row.MissingCellPolicy.CREATE_NULL_AS_BLANK).getStringCellValue()));
                    String resoultString = "";
                    if (results) {
                        resoultString = "Failed";
                        style = workbook.createCellStyle();
                        style.setFillForegroundColor(IndexedColors.RED.getIndex());
                        style.setFillPattern(FillPatternType.SOLID_FOREGROUND);
                    } else {
                        resoultString = "Passed";
                        style = workbook.createCellStyle();
                        style.setFillForegroundColor(IndexedColors.GREEN.getIndex());
                        style.setFillPattern(FillPatternType.SOLID_FOREGROUND);
                    }
                    raport.add(row2.getCell(9).toString() + "  " + row2.getCell(5).getStringCellValue() + "  "
                            + resoultString + "\n");
                    Cell cell = row2.getCell(11, Row.MissingCellPolicy.CREATE_NULL_AS_BLANK);
                    cell.setCellValue(resoultString);
                    cell.setCellStyle(style);
                }
                workingRow = workingRow + 1;
                row2 = sheet2.getRow(workingRow);
            }
        }
        String filePath = (".\\TestFiles\\DataAquisition\\Archive\\CB_Scenarios_Results_"
                + Calendar.getInstance().getTime() + ".xlsx")
                .replace(" ", "")
                .replace(":", ".");
        File file = new File(filePath);
        if (file.createNewFile()) {
            System.out.println(filePath + " File Created");
        } else {
            System.out.println("File " + filePath + " already exists");
        }
        FileOutputStream fileOut =
                new FileOutputStream(filePath);
        workbook.write(fileOut);
        String filePathNewest = (".\\TestFiles\\DataAquisition\\Newest\\CB_Scenarios_Result.xlsx")
                .replace(" ", "")
                .replace(":", ".");
        File newestFile = new File(filePathNewest);
        if (newestFile.exists()) {
            newestFile.delete();
        }
        if (newestFile.createNewFile()) {
            System.out.println(filePathNewest + " File Created");
        } else {
            System.out.println("File " + filePathNewest + " already exists");
        }
        FileOutputStream fileOutNewest =
                new FileOutputStream(filePathNewest);
        workbook.write(fileOutNewest);
        workbook.close();
        fileOut.close();
        fileOutNewest.close();
        System.out.println(raport);
    }

    public void checkDsDetection() throws IOException, SQLException {
        FileInputStream inputStream = new FileInputStream(getInputExcelFile("DS"));
        ZipSecureFile.setMinInflateRatio(0);
        Workbook workbook = WorkbookFactory.create(inputStream);
        List<String> scenarioList = getColumnFromExcelFile(workbook, 1, 0);
        Set<String> scenarioUnique = new HashSet<String>(scenarioList);
        scenarioUnique = scenarioUnique.stream().sorted().collect(Collectors.toCollection(LinkedHashSet::new));
        String signature = workbook.getSheetAt(0).getRow(12).getCell(1).getStringCellValue();
        DatabaseOperations databaseOperations = new DatabaseOperations();
        List<String> raport = new ArrayList<String>();
        int workingRow = 1;
        for (String unique : scenarioUnique) {
            raport.add(unique);
            String txnId = databaseOperations.getDsDetection(unique, signature, 13);
            System.out.println(txnId);
            Sheet sheet2 = workbook.getSheetAt(1);
            Row row2 = sheet2.getRow(workingRow);
            CellStyle style;
            while (!(checkIfRowIsEmpty(row2))
                    && row2.getCell(0, Row.MissingCellPolicy.CREATE_NULL_AS_BLANK)
                    .getStringCellValue().equals(unique)) {
                FormulaEvaluator evaluator = workbook.getCreationHelper().createFormulaEvaluator();
                Cell txnCell = row2.getCell(14, Row.MissingCellPolicy.CREATE_NULL_AS_BLANK);
                CellValue cellValue = evaluator.evaluate(txnCell);
                txnCell.setCellValue(cellValue.getStringValue());
                if (row2.getCell(4).getStringCellValue().equals("DOUBLE DETECTION")) {
                    boolean results = false;
                    if (!row2.getCell(14,
                            Row.MissingCellPolicy.CREATE_NULL_AS_BLANK).getStringCellValue().equals("")) {
                        int index = txnId.indexOf(row2.getCell(14).getStringCellValue());
                        int times = 1;
                        while (index >= 0) {
                            index = txnId.indexOf(row2.getCell(14).getStringCellValue(), index + 1);
                            if (!(index == -1)) {
                                ++times;
                            }
                        }
                        results = (times == 2);
                    }
                    String resoultString = "";
                    if (results) {
                        resoultString = "Passed";
                        style = workbook.createCellStyle();
                        style.setFillForegroundColor(IndexedColors.GREEN.getIndex());
                        style.setFillPattern(FillPatternType.SOLID_FOREGROUND);
                    } else {
                        resoultString = "Failed";
                        style = workbook.createCellStyle();
                        style.setFillForegroundColor(IndexedColors.RED.getIndex());
                        style.setFillPattern(FillPatternType.SOLID_FOREGROUND);
                    }
                    raport.add(row2.getCell(9).toString() + "  " + row2.getCell(5).getStringCellValue() + "  "
                            + resoultString + "\n");
                    Cell cell = row2.getCell(11);
                    cell.setCellValue(resoultString);
                    cell.setCellStyle(style);
                } else if (row2.getCell(4).getStringCellValue().equals("DETECTION")) {
                    boolean results = false;
                    if (!row2.getCell(14,
                            Row.MissingCellPolicy.CREATE_NULL_AS_BLANK).getStringCellValue().equals("")) {
                        results = (txnId.contains(row2.getCell(14).getStringCellValue()));
                    }
                    String resoultString = "";
                    if (results) {
                        resoultString = "Passed";
                        style = workbook.createCellStyle();
                        style.setFillForegroundColor(IndexedColors.GREEN.getIndex());
                        style.setFillPattern(FillPatternType.SOLID_FOREGROUND);
                    } else {
                        resoultString = "Failed";
                        style = workbook.createCellStyle();
                        style.setFillForegroundColor(IndexedColors.RED.getIndex());
                        style.setFillPattern(FillPatternType.SOLID_FOREGROUND);
                    }
                    raport.add(row2.getCell(9).toString() + "  " + row2.getCell(5).getStringCellValue() + "  "
                            + resoultString + "\n");
                    Cell cell = row2.getCell(11, Row.MissingCellPolicy.CREATE_NULL_AS_BLANK);
                    cell.setCellValue(resoultString);
                    cell.setCellStyle(style);
                } else {
                    boolean results = (txnId.contains(row2.getCell(14,
                            Row.MissingCellPolicy.CREATE_NULL_AS_BLANK).getStringCellValue()));
                    String resoultString = "";
                    if (results) {
                        resoultString = "Failed";
                        style = workbook.createCellStyle();
                        style.setFillForegroundColor(IndexedColors.RED.getIndex());
                        style.setFillPattern(FillPatternType.SOLID_FOREGROUND);
                    } else {
                        resoultString = "Passed";
                        style = workbook.createCellStyle();
                        style.setFillForegroundColor(IndexedColors.GREEN.getIndex());
                        style.setFillPattern(FillPatternType.SOLID_FOREGROUND);
                    }
                    raport.add(row2.getCell(9).toString() + "  " + row2.getCell(5).getStringCellValue() + "  "
                            + resoultString + "\n");
                    Cell cell = row2.getCell(11, Row.MissingCellPolicy.CREATE_NULL_AS_BLANK);
                    cell.setCellValue(resoultString);
                    cell.setCellStyle(style);
                }
                workingRow = workingRow + 1;
                row2 = sheet2.getRow(workingRow);
            }
        }
        String filePath = (".\\TestFiles\\DataAquisition\\Archive\\DS_Scenarios_Results_"
                + Calendar.getInstance().getTime() + ".xlsx")
                .replace(" ", "")
                .replace(":", ".");
        File file = new File(filePath);
        if (file.createNewFile()) {
            System.out.println(filePath + " File Created");
        } else {
            System.out.println("File " + filePath + " already exists");
        }
        FileOutputStream fileOut =
                new FileOutputStream(filePath);
        workbook.write(fileOut);
        String filePathNewest = (".\\TestFiles\\DataAquisition\\Newest\\DS_Scenarios_Result.xlsx")
                .replace(" ", "")
                .replace(":", ".");
        File newestFile = new File(filePathNewest);
        if (newestFile.exists()) {
            newestFile.delete();
        }
        if (newestFile.createNewFile()) {
            System.out.println(filePathNewest + " File Created");
        } else {
            System.out.println("File " + filePathNewest + " already exists");
        }
        FileOutputStream fileOutNewest =
                new FileOutputStream(filePathNewest);
        workbook.write(fileOutNewest);
        workbook.close();
        fileOut.close();
    }

    public void checkDsAlertPropertiesOnDatabase() throws IOException, SQLException {
        FileInputStream inputStream = new FileInputStream(getDSResultExcelFile());
        ZipSecureFile.setMinInflateRatio(0);
        Workbook workbook = WorkbookFactory.create(inputStream);
        ArrayList<ExpectedResultSmbd> expectedResultSmbdArrayList = null;
        int row = 1;
        // take expected results from excel file
        for (String flag : getColumnFromExcelFile(workbook, 1, 9)) {
            System.out.println(flag);
            if (flag.equals("1")) {
                expectedResultSmbdArrayList.add(new ExpectedResultSmbd(row, workbook));
            }
            row++;
        }
        // Verify objects with database
        System.out.println("Number of objects" + expectedResultSmbdArrayList.size());
        ArrayList<String> alertValidation = new ArrayList<>();
        for (ExpectedResultSmbd expectedResultSmbd : expectedResultSmbdArrayList) {
            System.out.println("Starting verification with database");
            System.out.println("Scenario name: " + expectedResultSmbd.getScenarioName()
                    + ", caseNo: " + expectedResultSmbd.getCaseNo());
            if (expectedResultSmbd.getDetectionValidation().equals("Passed")) {
                if (expectedResultSmbd.getIsDetected()) {
                    // customer
                    if (expectedResultSmbd.getCustomerId().equals(
                            new DatabaseOperations()
                                    .getDsCustomerId(expectedResultSmbd.getMatchedTransactionsId().get(0)))) {
                        workbook.getSheetAt(10).getRow(row).getCell(5).setCellValue(expectedResultSmbd.getCustomerId());
                    } else {
                        workbook.getSheetAt(10).getRow(row).getCell(5).setCellValue("Failed");
                        alertValidation.add("Customer Id failed");
                    }
                    // alertId and reason description
                    System.out.println("Alert properties check: ");
                    if (!expectedResultSmbd.getAlertId().isEmpty()) {
                        workbook.getSheetAt(10).getRow(row).getCell(5).setCellValue(expectedResultSmbd.getAlertId());
                        workbook.getSheetAt(10).getRow(row).getCell(6).setCellValue(
                                new DatabaseOperations().getDsAlertReasonDescription(
                                        expectedResultSmbd.getAlertId(),
                                        expectedResultSmbd.getMatchedTransactionsId().get(0)));
                        // database queries has to be reviewed
                    } else {
                        workbook.getSheetAt(10).getRow(row).getCell(5).setCellValue("Failed");
                        alertValidation.add("Alert Id failed");
                        workbook.getSheetAt(10).getRow(row).getCell(6).setCellValue("Failed");
                        alertValidation.add("Reason description failed");
                    }
                    // transactions
                    boolean areTransactionsCorrectlyMatched = CollectionUtils.isEqualCollection(
                            expectedResultSmbd.getMatchedTransactionsId(),
                            new DatabaseOperations().getDsTransactionsAlert(
                                    expectedResultSmbd.getAlertId(),expectedResultSmbd.getScenarioName()));
                    workbook.getSheetAt(10).getRow(row).getCell(7).setCellValue(
                            expectedResultSmbd.getAllTransactionsId().size());
                    workbook.getSheetAt(10).getRow(row).getCell(8).setCellValue(
                            new DatabaseOperations().getDsTransactionsAlert(
                                    expectedResultSmbd.getAlertId(), expectedResultSmbd.getScenarioName()).size());
                    if (areTransactionsCorrectlyMatched) {
                        workbook.getSheetAt(10).getRow(row).getCell(9).setCellValue("Passed");
                    } else {
                        workbook.getSheetAt(10).getRow(row).getCell(9).setCellValue("Failed");
                        alertValidation.add("Transaction correction failed");
                    }
                    // alert validation
                    if (alertValidation.isEmpty()) {
                        workbook.getSheetAt(10).getRow(row).getCell(4).setCellValue("Passed");
                        System.out.println("........");
                        System.out.println("Passed");
                        System.out.println("........");
                    } else {
                        workbook.getSheetAt(10).getRow(row).getCell(4).setCellValue("Failed");
                        String alertValidationAdditionalInfo = "Additional info: ";
                        for (String fail : alertValidation) {
                            alertValidationAdditionalInfo = alertValidationAdditionalInfo + " " + fail;
                        }
                        workbook.getSheetAt(10).getRow(row).getCell(11).setCellValue(alertValidationAdditionalInfo);
                        System.out.println("........");
                        System.out.println("Failed");
                        System.out.println(alertValidationAdditionalInfo);
                        System.out.println("........");
                    }
                }
                if (!expectedResultSmbd.getIsDetected()) {
                    //customer
                    workbook.getSheetAt(10).getRow(row).getCell(5).setCellValue(expectedResultSmbd.getCustomerId());
                    // alertId
                    workbook.getSheetAt(10).getRow(row).getCell(6).setCellValue("-");
                    // reason description
                    workbook.getSheetAt(10).getRow(row).getCell(7).setCellValue("-");
                    // all transactions
                    workbook.getSheetAt(10).getRow(row).getCell(7).setCellValue(
                            expectedResultSmbd.getAllTransactionsId().size());
                    // matched transactions
                    workbook.getSheetAt(10).getRow(row).getCell(9).setCellValue("-");
                    // transaction correction
                    workbook.getSheetAt(10).getRow(row).getCell(10).setCellValue("-");
                    // alert validation
                    workbook.getSheetAt(10).getRow(row).getCell(4).setCellValue("-");
                }
            } else {
                //customer
                workbook.getSheetAt(10).getRow(row).getCell(5).setCellValue("-");
                // alertId
                workbook.getSheetAt(10).getRow(row).getCell(6).setCellValue("-");
                // reason description
                workbook.getSheetAt(10).getRow(row).getCell(7).setCellValue("-");
                // all transactions
                workbook.getSheetAt(10).getRow(row).getCell(8).setCellValue("-");
                // matched transactions
                workbook.getSheetAt(10).getRow(row).getCell(9).setCellValue("-");
                // transaction correction
                workbook.getSheetAt(10).getRow(row).getCell(10).setCellValue("-");
                // alert validation
                workbook.getSheetAt(10).getRow(row).getCell(4).setCellValue("-");
            }

        }
        String filePath = (".\\TestFiles\\DataAquisition\\Newest\\DS_Scenarios_Result.xlsx")
                .replace(" ", "")
                .replace(":", ".");
        File file = new File(filePath);
        if (file.exists()) {
            file.delete();
        }
        if (file.createNewFile()) {
            System.out.println(filePath + " File Created");
        } else {
            System.out.println("File " + filePath + " already exists");
        }
        FileOutputStream fileOut =
                new FileOutputStream(filePath);
        workbook.write(fileOut);
        workbook.close();
        fileOut.close();
    }

}