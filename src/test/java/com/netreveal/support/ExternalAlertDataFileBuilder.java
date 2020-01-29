package com.netreveal.support;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.text.MessageFormat;

public class ExternalAlertDataFileBuilder {
    private static final String baseLine = "20160103|20160103010204|A{0}|Money-laundering|4|1234|0|"
            + "AML_SA_CA_UAR_ESCALATED_BH|FRTSLUCML|AutoTestAlert|BNP-TEST1-CUST020|REF-BNP-TEST1-CUST020|Qia"
            + "nyan|PERS|0001|BN"
            + "P-TEST-ACC0037|REF-BNP-TEST-ACC0037||Abel Kai Farrell |MMBNP-TEST--0101|MMBNP-TEST--0101|||00000003|0"
            + "0555725|Tester 45|SHA|AT{0}||||||||||1|CB|||N|N|N|||xxx002\n";

    public static String prepareExternalAlertsBatchFile(String lastAlertId) throws IOException {
        Integer alertIdNumber = 990000001;
        if (!lastAlertId.equals("NULL")) {
            alertIdNumber = Integer.parseInt(lastAlertId.replaceAll("[a-zA-Z\\s]", "")) + 1;
        }
        String fileLine = MessageFormat.format(baseLine, alertIdNumber.toString());
        Files.write(Paths.get("target/EXTERNAL_ALERT.txt"), fileLine.getBytes());
        return "A" + alertIdNumber.toString();
    }
}
