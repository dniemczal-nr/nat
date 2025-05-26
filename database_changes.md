# Propozycja zmian w obsłudze zapytań bazodanowych

## Problem
Aktualnie występuje `IndexOutOfBoundsException` w przypadku braku wyników z zapytania SQL. Problem pojawia się w dwóch klasach:
1. `DatabaseDataHandler.java` - metoda `executeSelectStatementAndGetSpecificColumn`
2. `DatabaseStepDefs.java` - metoda `iWaitToHaveIncreasedNumberOfDeletedFullScreeningSignalsThanStoredForSeconds`

## Proponowane zmiany

### 1. Klasa DatabaseDataHandler

#### Metoda executeSelectStatementAndGetSpecificColumn
```java
public String executeSelectStatementAndGetSpecificColumn(String query, String col) {
    netRevealDatabase.loadQueryResultSet(query);
    ArrayList<String> results = netRevealDatabase.getSingleColumnValuesFromResultSet(col);
    String toReturn = results != null && !results.isEmpty() ? results.get(0) : "0";
    netRevealDatabase.closeConnection();
    return toReturn;
}
```

Główne zmiany:
- Dodanie walidacji czy lista wyników nie jest pusta
- Zwracanie "0" jako wartości domyślnej gdy nie ma wyników
- Bezpieczne pobieranie pierwszego elementu z listy

### 2. Klasa DatabaseStepDefs

#### Metoda iWaitToHaveIncreasedNumberOfDeletedFullScreeningSignalsThanStoredForSeconds
```java
@Then("^I wait to have increased number of deleted full screening signals than stored for \"([^\"]*)\" seconds$")
public void iWaitToHaveIncreasedNumberOfDeletedFullScreeningSignalsThanStoredForSeconds(String sSeconds) throws Exception {
    Waits waits = new Waits();
    int seconds = Integer.parseInt(sSeconds);
    String query = """
            select count(1) as SIGNALS from calendar_signal
            where signal_group_name = 'WLM Full'
            and orgunit_code = 'SHARED'
            and business_day = (
                select to_char(current_timestamp,'yyyymmdd') from dual
            )
            and deleted = 'Y'""";
            
    databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
    final int previousSignals = CommonDataHolder.getInstance().getNumberOfSignals();
    
    // Bezpieczne pobieranie aktualnej liczby sygnałów
    int signals = Integer.parseInt(databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, "SIGNALS"));
    boolean isFinished = signals > previousSignals;
    
    // Pętla sprawdzająca z lepszym logowaniem
    for (int i = 0; i < seconds && !isFinished; i += 30) {
        waits.waitForSeconds("30");
        signals = Integer.parseInt(databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query, "SIGNALS"));
        isFinished = signals > previousSignals;
        logger.debug("Checking signals - Current: {} Previous: {}", signals, previousSignals);
    }
    
    if (isFinished) {
        logger.info("The WLM full signal has been deleted. Signals: {} (previous: {})", signals, previousSignals);
    } else {
        logger.warn("The WLM full signal has not been deleted. Signals: {} (previous: {})", signals, previousSignals);
        throw new Exception("Number of deleted WLM calendar signals has not increased after " + seconds + " seconds");
    }
}
```

Główne zmiany:
- Dodanie lepszego logowania dla łatwiejszej diagnostyki
- Bardziej szczegółowe komunikaty błędów
- Bezpieczne pobieranie i porównywanie liczby sygnałów

## Plan wdrożenia

1. Przełączyć się do trybu Code
2. Wprowadzić zmiany w `DatabaseDataHandler.java`
3. Wprowadzić zmiany w `DatabaseStepDefs.java`
4. Przetestować zmiany
5. Zweryfikować czy problem został rozwiązany

## Korzyści

1. Lepsza obsługa przypadków brzegowych
2. Bardziej szczegółowe logowanie
3. Łatwiejsza diagnostyka problemów
4. Większa odporność na błędy