package com.netreveal.support;

import com.netreveal.support.glue.LoginHelper;
import com.netreveal.support.pages.*;

import java.text.DateFormat;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.List;
import java.util.Map;

import static com.util.Config.*;

public class SimpleSupport {

    private AllAlerts allAlerts;
    private AllCases allCases;
    private AllHistoricalAmlAlerts allHistoricalAmlAlerts;
    private AllMinorGroups allMinorGroups;
    private BatchProcessing batchProcessing;
    private CaseAuditLog caseAuditLog;
    private CreateAlert createAlert;
    private CreateCase createCase;
    private CreateMinorGroup createMinorGroup;
    private CreateOrEditDisclosure createOrEditDisclosure;
    private CreateTask createTask;
    private DataSourceManagerCheck dataSourceManagerCheck;
    private DataSourceManagerCheckCondition dataSourceManagerCheckCondition;
    private EimAuditLogSearch eimAuditLogSearch;
    private EimCreateEmail eimCreateEmail;
    private EimSearchAccounts eimSearchAccounts;
    private EimSearchAlerts eimSearchAlerts;
    private EimSearchCases eimSearchCases;
    private EimSearchDisclosures eimSearchDisclosures;
    private EimSearchSubjects eimSearchSubjects;
    private EimSearchTransactions eimSearchTransactions;
    private EimSubmitDisclosure eimSubmitDisclosure;
    private LockManager lockManager;
    private MatchExclusionRule matchExclusionRule;
    private MatchExclusionRuleSet matchExclusionRuleSet;
    private MyAlerts myAlerts;
    private MyCases myCases;
    private RecordedMatchExclusionFilter recordedMatchExclusionFilter;
    private ReportBuilder reportBuilder;
    private StandardListRow standardListRow;
    private Transactions transactions;
    private TransactionWorklist transactionWorklist;
    private User user;
    private UserGroup userGroup;
    private UserRole userRole;

    public static String setUploadDir(String dir) {
        switch (dir) {
            case "SMBD acquisition folder":
                return getNordeaSmbdAcquisitionFolder();
            case "SMBD bin directory":
                return getNordeaSmbdBinDirectory();
            case "SWIFT":
                return getNordeaBatchSwiftMessagesDirectory();
            case "SEPA":
                return getNordeaBatchSepaMessagesDirectory();
            default:
                throw new IllegalArgumentException();
        }
    }

    public User getUser() {
        return user;
    }

    public void setUser(List<Map<String, String>> list) {
        user = new User();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            user.setValues(field, value);
        }
    }

    public void setUser(Map<String, String> map) {
        user = new User();
        for (Map.Entry<String, String> entry : map.entrySet()) {
            switch (entry.getKey()) {
                case "Username":
                    user.setUsername(entry.getValue());
                    break;
                case "Password":
                    user.setPassword(entry.getValue());
                    break;
                case "Confirm Password":
                    user.setConfirmPassword(entry.getValue());
                    break;
                case "First Name":
                    user.setFirstName(entry.getValue());
                    break;
                case "Last Name":
                    user.setLastName(entry.getValue());
                    break;
                case "Home Page":
                    user.setHomePage(entry.getValue());
                    break;
                case "Time Zone":
                    user.setTimeZone(entry.getValue());
                    break;
                default:
                    break;
            }
        }
    }

    public void setUserWithUniqueLogin(List<Map<String, String>> list) {
        user = new User();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            user.setValuesWithUniqueLogin(field, value);
        }
    }

    public MyAlerts getMyAlerts() {
        return myAlerts;
    }

    public void setMyAlerts(List<Map<String, String>> list) {
        myAlerts = new MyAlerts();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            myAlerts.setValues(field, value);
        }
    }

    public AllAlerts getAllAlerts() {
        return allAlerts;
    }

    public void setAllAlerts(List<Map<String, String>> list) {
        allAlerts = new AllAlerts();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            allAlerts.setValues(field, value);
        }
    }

    public void setAllAlertsDateToday() {
        allAlerts = new AllAlerts();
        String currentDate = getDateString(dateToday());
        allAlerts.setValues("Created Between (From)", currentDate);
    }

    public MyCases getMyCases() {
        return myCases;
    }

    public void setMyCases(List<Map<String, String>> list) {
        myCases = new MyCases();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            myCases.setValues(field, value);
        }
    }

    public AllCases getAllCases() {
        return allCases;
    }

    public void setAllCases(List<Map<String, String>> list) throws Exception {
        allCases = new AllCases();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            allCases.setValues(field, value);
        }
    }

    public BatchProcessing getBatchProcessing() {
        return batchProcessing;
    }

    public void setBatchProcessing(List<Map<String, String>> list) {
        batchProcessing = new BatchProcessing();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            batchProcessing.setValues(field, value);
        }
    }

    public CreateMinorGroup getCreateMinorGroup() {
        return createMinorGroup;
    }

    public void setCreateMinorGroup(List<Map<String, String>> list) {
        createMinorGroup = new CreateMinorGroup();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            createMinorGroup.setValues(field, value);
        }
    }

    public AllMinorGroups getAllMinorGroups() {
        return allMinorGroups;
    }

    public void setAllMinorGroups(List<Map<String, String>> list) {
        allMinorGroups = new AllMinorGroups();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            allMinorGroups.setValues(field, value);
        }
    }

    public CreateAlert getCreateAlert() {
        return createAlert;
    }

    public void setCreateAlert(List<Map<String, String>> list) {
        createAlert = new CreateAlert();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            createAlert.setValues(field, value);
        }
    }

    public CreateCase getCreateCase() {
        return createCase;
    }

    public void setCreateCase(List<Map<String, String>> list) {
        createCase = new CreateCase();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            createCase.setValues(field, value);
        }
    }

    public EimSearchAlerts getEimSearchAlerts() {
        return eimSearchAlerts;
    }

    public void setEimSearchAlerts(List<Map<String, String>> list) {
        eimSearchAlerts = new EimSearchAlerts();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            eimSearchAlerts.setValues(field, value);
        }
    }

    public EimSearchCases getEimSearchCases() {
        return eimSearchCases;
    }

    public void setEimSearchCases(List<Map<String, String>> list) {
        eimSearchCases = new EimSearchCases();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            eimSearchCases.setValues(field, value);
        }
    }

    public EimSearchSubjects getEimSearchSubjects() {
        return eimSearchSubjects;
    }

    public void setEimSearchSubjects(List<Map<String, String>> list) {
        eimSearchSubjects = new EimSearchSubjects();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            eimSearchSubjects.setValues(field, value);
        }
    }

    public void setEimDeltaSearchSubjects(List<Map<String, String>> list) {
        eimSearchSubjects = new EimSearchSubjects();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            eimSearchSubjects.setDeltaValues(field, value);
        }
    }

    public EimSearchTransactions getEimSearchTransactions() {
        return eimSearchTransactions;
    }

    public void setEimSearchTransactions(List<Map<String, String>> list) {
        eimSearchTransactions = new EimSearchTransactions();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            eimSearchTransactions.setValues(field, value);
        }
    }

    public EimSearchAccounts getEimSearchAccounts() {
        return eimSearchAccounts;
    }

    public void setEimSearchAccounts(List<Map<String, String>> list) {
        eimSearchAccounts = new EimSearchAccounts();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            eimSearchAccounts.setValues(field, value);
        }
    }

    public CaseAuditLog getCaseAuditLog() {
        return caseAuditLog;
    }

    public void setCaseAuditLog(List<Map<String, String>> list) {
        caseAuditLog = new CaseAuditLog();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value.equals("/Today/")) {
                value = getDateString(new Date());
            }
            caseAuditLog.setValues(field, value);
        }
    }

    public EimAuditLogSearch getEimAuditLogSearch() {
        return eimAuditLogSearch;
    }

    public void setEimAuditLogSearch(List<Map<String, String>> list) {
        eimAuditLogSearch = new EimAuditLogSearch();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            eimAuditLogSearch.setValues(field, value);
        }
    }

    public CreateOrEditDisclosure getCreateOrEditDisclosure() {
        return createOrEditDisclosure;
    }

    public void setCreateOrEditDisclosure(List<Map<String, String>> list) {
        createOrEditDisclosure = new CreateOrEditDisclosure();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            createOrEditDisclosure.setValues(field, value);
        }
    }

    public UserRole getUserRole() {
        return userRole;
    }

    public void setUserRole(List<Map<String, String>> list) {
        userRole = new UserRole();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            userRole.setValues(field, value);
        }
    }

    public UserGroup getUserGroup() {
        return userGroup;
    }

    public void setUserGroup(List<Map<String, String>> list) {
        userGroup = new UserGroup();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            userGroup.setValues(field, value);
        }
    }

    public StandardListRow getStandardListRow() {
        return standardListRow;
    }

    public void setStandardListRow(List<Map<String, String>> list) {
        standardListRow = new StandardListRow();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            standardListRow.setValues(field, value);
        }
    }

    public EimSearchDisclosures getEimSearchDisclosures() {
        return eimSearchDisclosures;
    }

    public void setEimSearchDisclosures(List<Map<String, String>> list) {
        eimSearchDisclosures = new EimSearchDisclosures();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            eimSearchDisclosures.setValues(field, value);
        }
    }

    public EimSubmitDisclosure getEimSubmitDisclosure() {
        return eimSubmitDisclosure;
    }

    public void setEimSubmitDisclosure(List<Map<String, String>> list) {
        eimSubmitDisclosure = new EimSubmitDisclosure();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            eimSubmitDisclosure.setValues(field, value);
        }
    }

    public MatchExclusionRule getMatchExclusionRule() {
        return matchExclusionRule;
    }

    public void setMatchExclusionRule(List<Map<String, String>> list) {
        matchExclusionRule = new MatchExclusionRule();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            matchExclusionRule.setValues(field, value);
        }
    }

    public MatchExclusionRuleSet getMatchExclusionRuleSet() {
        return matchExclusionRuleSet;
    }

    public void setMatchExclusionRuleSet(List<Map<String, String>> list) {
        matchExclusionRuleSet = new MatchExclusionRuleSet();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            matchExclusionRuleSet.setValues(field, value);
        }
    }

    public Date dateYesterday() {
        Calendar calendar = Calendar.getInstance();
        calendar.add(Calendar.DATE, -1);
        return calendar.getTime();
    }

    public Date dateToday() {
        Calendar calendar = Calendar.getInstance();
        calendar.add(Calendar.DATE, 0);
        return calendar.getTime();
    }

    public Date dateTodayAfterDays(int days) {
        Calendar calendar = Calendar.getInstance();
        calendar.add(Calendar.DATE, days);
        return calendar.getTime();
    }

    public String getDateString(Date date) {
        DateFormat dateFormat = new SimpleDateFormat("dd/MM/yyyy");
        return dateFormat.format(date);
    }

    public Date getCurrentTimeStamp() {
        return new java.sql.Timestamp(dateToday().getTime());
    }

    public void sleep(long sleepTimeMillis) {
        long timeout = System.currentTimeMillis() + sleepTimeMillis;
        while (true) {
            if (System.currentTimeMillis() >= timeout) {
                break;
            }
        }
    }

    public LoginHelper getLoginHelper() {
        return new LoginHelper();
    }

    public LockManager getLockManager() {
        return lockManager;
    }

    public void setLockManager(List<Map<String, String>> list) {
        lockManager = new LockManager();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            lockManager.setValues(field, value);
        }
    }

    public EimCreateEmail getEimCreateEmail() {
        return eimCreateEmail;
    }

    public void setEimCreateEmail(List<Map<String, String>> list) {
        eimCreateEmail = new EimCreateEmail();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            eimCreateEmail.setValues(field, value);
        }
    }

    public DataSourceManagerCheck getDataSourceManagerCheck() {
        return dataSourceManagerCheck;
    }

    public void setDataSourceManagerCheck(List<Map<String, String>> list) {
        dataSourceManagerCheck = new DataSourceManagerCheck();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            dataSourceManagerCheck.setValues(field, value);
        }
    }

    public DataSourceManagerCheckCondition getDataSourceManagerCheckCondition() {
        return dataSourceManagerCheckCondition;
    }

    public void setDataSourceManagerCheckCondition(List<Map<String, String>> list) {
        dataSourceManagerCheckCondition = new DataSourceManagerCheckCondition();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            dataSourceManagerCheckCondition.setValues(field, value);
        }
    }

    public CreateTask getCreateTask() {
        return createTask;
    }

    public void setCreateTask(Map<String, String> map) {
        createTask = new CreateTask();
        map.forEach((key, value) -> createTask.setValues(key, value));
    }

    public TransactionWorklist getTransactionWorklist() {
        return transactionWorklist;
    }

    public void setTransactionWorklist(List<Map<String, String>> list) {
        transactionWorklist = new TransactionWorklist();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            transactionWorklist.setValues(field, value);
        }
    }

    public AllHistoricalAmlAlerts getAllHistoricalAmlAlerts() {
        return allHistoricalAmlAlerts;
    }

    public void setAllHistoricalAmlAlerts(List<Map<String, String>> list) {
        allHistoricalAmlAlerts = new AllHistoricalAmlAlerts();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            allHistoricalAmlAlerts.setValues(field, value);
        }
    }

    public ReportBuilder getReportBuilder() {
        return reportBuilder;
    }

    public void setReportBuilder(List<Map<String, String>> list) {
        reportBuilder = new ReportBuilder();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            reportBuilder.setValues(field, value);
        }
    }

    public RecordedMatchExclusionFilter getRecordedMatchExclusionFilter() {
        return recordedMatchExclusionFilter;
    }

    public void setRecordedMatchExclusionFilter(List<Map<String, String>> list) {
        recordedMatchExclusionFilter = new RecordedMatchExclusionFilter();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            recordedMatchExclusionFilter.setValues(field, value);
        }
    }

    public Transactions getTransactions() {
        return transactions;
    }

    public void setTransactions(List<Map<String, String>> list) {
        transactions = new Transactions();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            transactions.setValues(field, value);
        }
    }
}