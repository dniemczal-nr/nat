package com.netreveal.support;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.text.MessageFormat;

public class ExternalAlertDataFileBuilder {
    private static final String baseLine = "20160103|20160103010204|A{0}|Money-laundering|4|1234|0|"
            + "AML_SA_CA_NON_SENSITIVE|BGL|AutoTestAlert|BNP-TEST1-CUST020|REF-BNP-TEST1-CUST020|Qianyan|PERS|0001|BN"
            + "P-TEST-ACC0037|REF-BNP-TEST-ACC0037||Abel Kai Farrell |MMBNP-TEST--0101|MMBNP-TEST--0101|||00000003|0"
            + "0555725|Tester 45|SHA|AT{0}||||||||||1|CB|||N|N|N|||xxx002\n";

    private static final String badLines = "20160103|20160103010204|A2000000021|Money-laundering|4|1234|0|WRONG"
            + "_DOMAIN_CODE|BGL|testalert003|BNP-TEST1-CUST020|REF-BNP-TEST1-CUST020|Qianyan|PERS|0001|BNP-TEST-"
            + "ACC0037|REF-BNP-TEST-ACC0037||Abel Kai Farrell |MMBNP-TEST--0101|MMBNP-TEST--0101|||00000003|0055"
            + "5725|Tester 45|SHA|xxx005||||||||||1|CB|||N|N|N|||xxx002\n"
            + "20160103|20160103010204|A2000000018|Money-laundering|4|1234|0|AML_SA_CA_NON_SENSITIVE|BGL|testale"
            + "rt005|BNP-TEST1-CUST020|REF-BNP-TEST1-CUST020|Qianyan|PERS|0001|BNP-TEST-ACC0037|REF-BNP-TEST-ACC00"
            + "37||Abel Kai Farrell |MMBNP-TEST--0101|MMBNP-TEST--0101|||00000003|00555725|Tester 45|SHA|xxx009|||"
            + "|||||||1|CB|||N|N|N||\n";

    public static String prepareExternalAlertsBatchFile(String lastAlertId, boolean fileCorrect) throws IOException {
        if (fileCorrect) {
            Integer alertIdNumber = Integer.parseInt(lastAlertId.replaceAll("[a-zA-Z\\s]", "")) + 1;
            String fileLine = MessageFormat.format(baseLine, alertIdNumber.toString());
            Files.write(Paths.get("target/EXTERNAL_ALERT.txt"), fileLine.getBytes());
            return "A" + alertIdNumber.toString();
        } else {
            Files.write(Paths.get("target/EXTERNAL_ALERT.txt"), badLines.getBytes());
            return "";
        }
    }
}
