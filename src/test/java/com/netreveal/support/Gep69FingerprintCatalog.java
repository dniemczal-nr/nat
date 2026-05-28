package com.netreveal.support;

import java.nio.file.Path;
import java.util.Arrays;
import java.util.List;
import java.util.Set;
import java.util.stream.Collectors;

/**
 * Central catalog for ISPREYLGEP-69 static test metadata.
 * <p>
 * Keeps case-key and field lists out of support logic classes so behavior and
 * data definitions are separated.
 */
public final class Gep69FingerprintCatalog {

    private Gep69FingerprintCatalog() {
    }

    public static final Path FILESPEC_PATH =
            Path.of("python_scripts", "batch_data", "filespecs", "filespec_CUSTOMERS.json");

    /**
     * Fingerprint-positive test cases and their corresponding feed fields.
     * Declaring these in one enum removes duplication between case-key and
     * feed-field lists.
     */
    public enum FingerprintCase {
        CUSTOMER_TYPE_CODE("FP_CUSTOMER_TYPE_CODE", "CustomerTypeCode"),
        CUSTOMER_NAME("FP_CUSTOMER_NAME", "CustomerName"),
        NN_MITIGATION_AFC("FP_NN_MITIGATION_AFC", "NegativeNewsMitigation"),
        BUSINESS_RELATIONS("FP_BUSINESS_RELATIONS", "BusinessRelations"),
        CLASS_OF_BENEFICIARIES("FP_CLASS_OF_BENEFICIARIES", "ClassOfBeneficiaries"),
        COUNTRY_OF_OPERATION("FP_COUNTRY_OF_OPERATION", "CountriesOfOperation"),
        PEP_FLAG_INGESTED("FP_PEP_FLAG_INGESTED", "PepFlag"),
        RCA_FLAG_INGESTED("FP_RCA_FLAG_INGESTED", "PepRelatedFlag"),
        RELATIONSHIP_NATURE("FP_RELATIONSHIP_NATURE", "RelationshipNature"),
        RELATIONSHIP_SCOPE("FP_RELATIONSHIP_SCOPE", "RelationshipScope"),
        COUNTRIES_TRADED_WITH("FP_COUNTRIES_TRADED_WITH", "CountriesTradedWith"),
        SOURCE_OF_FUNDS("FP_SOURCE_OF_FUNDS", "SourceOfFunds"),
        SOURCE_OF_WEALTH("FP_SOURCE_OF_WEALTH", "SourceOfWealth"),
        MARKET_SENSITIVE_INFO("FP_MARKET_SENSITIVE_INFO", "MarketSensitiveInformation"),
        SAR("FP_SAR", "Sar"),
        NO_SAFE_DEPOSIT_BOXES("FP_NO_SAFE_DEPOSIT_BOXES", "NoSafeDepositBoxes"),
        INCORPORATION_COUNTRY("FP_INCORPORATION_COUNTRY", "IncorporationCountryCode"),
        COUNTRY_OF_ORIGIN("FP_COUNTRY_OF_ORIGIN", "CountryOfOrigin"),
        OCCUPATION("FP_OCCUPATION", "Occupation"),
        PUBLIC_FUNDS_FO("FP_PUBLIC_FUNDS_FO", "PublicFundsFo"),
        PUBLIC_FUNDS_AFC("FP_PUBLIC_FUNDS_AFC", "PublicFunds"),
        BUSINESS_CLASSIFICATION("FP_BUSINESS_CLASSIFICATION", "BusinessClassificationCode"),
        NATIONALITY_CODE("FP_NATIONALITY_CODE", "NationalityCode"),
        COUNTRY_OF_RESIDENCE("FP_COUNTRY_OF_RESIDENCE", "CountryOfResidence"),
        CRIMINAL_LEGAL_PROCEEDING_FO("FP_CRIMINAL_LEGAL_PROCEEDING_FO", "CriminalLegalProceedingFO"),
        BEARER_SHARE("FP_BEARER_SHARE", "BearerShare"),
        ARMAMENTS_FLAG("FP_ARMAMENTS_FLAG", "ArmamentsFlag"),
        COMPLEX_STRUCTURE("FP_COMPLEX_STRUCTURE", "ComplexStructure"),
        COMPLEX_STRUCTURE_AFC("FP_COMPLEX_STRUCTURE_AFC", "ComplexStructureAfc"),
        FACE_TO_FACE_FLAG("FP_FACE_TO_FACE_FLAG", "FaceToFaceFlag"),
        COMPANY_FORM("FP_COMPANY_FORM", "CompanyForm"),
        OPCO("FP_OPCO", "OpcoFo", "OpcoAfc");

        private final String caseKey;
        private final Set<String> feedFields;

        FingerprintCase(String caseKey, String... feedFields) {
            this.caseKey = caseKey;
            this.feedFields = Set.copyOf(Arrays.asList(feedFields));
        }

        public String caseKey() {
            return caseKey;
        }

        public Set<String> feedFields() {
            return feedFields;
        }
    }

    public enum ExcludedField {
        RUN_TIMESTAMP("RunTimestamp"),
        CUSTOMER_SOURCE_UNIQUE_ID("CustomerSourceUniqueId"),
        CUSTOMER_SOURCE_REF_ID("CustomerSourceRefId"),
        ORG_UNIT_CODE("OrgUnitCode");

        private final String fieldName;

        ExcludedField(String fieldName) {
            this.fieldName = fieldName;
        }

        public String fieldName() {
            return fieldName;
        }
    }

    /** Feed field names that participate in fingerprinting. Derived from FingerprintCase enum. */
    public static final Set<String> FINGERPRINT_FEED_FIELDS =
            Arrays.stream(FingerprintCase.values())
                    .flatMap(c -> c.feedFields().stream())
                    .collect(Collectors.toUnmodifiableSet());

    /** Feed fields excluded from negative coverage (identity / operational). Derived from ExcludedField enum. */
    public static final Set<String> EXCLUDED_FIELDS =
            Arrays.stream(ExcludedField.values())
                    .map(ExcludedField::fieldName)
                    .collect(Collectors.toUnmodifiableSet());

    /** Positive-case keys for fingerprint-trigger fields. Derived from FingerprintCase enum. */
    public static final List<String> POSITIVE_CASE_KEYS =
            Arrays.stream(FingerprintCase.values())
                    .map(FingerprintCase::caseKey)
                    .toList();
}




