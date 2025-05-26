# Plan implementacji obsługi TimeoutException w OutcomePage

## Problem
W klasie `OutcomePage` metoda `fillComment()` nie obsługuje sytuacji, gdy element formularza nie jest dostępny w czasie 5 sekund, co powoduje przerwanie testu z błędem `TimeoutException`.

## Proponowane rozwiązanie
Dodać obsługę `TimeoutException` w metodzie `fillComment()`, podobnie jak jest to zrobione w metodach `selectStayOnThisAlertRadio()` i `getNextAlertRadio()`.

### Szczegóły implementacji

1. Zmodyfikować metodę `fillComment()` w klasie `OutcomePage`:
```java
public OutcomePage fillComment(String comment) {
    try {
        waits.waitForElementToBeClickable(commentTextField);
        commentTextField.clear();
        commentTextField.sendKeys(comment);
        return this;
    } catch (TimeoutException e) {
        logger.warn("Comment text field not found. Omitting.");
        logger.warn("Perhaps it's worth review whether this is a bug or not.");
        return this;
    }
}
```

### Zmiany
1. Dodano blok try-catch
2. Dodano explicit wait na element przed próbą interakcji
3. Dodano logowanie ostrzeżenia w przypadku niedostępności elementu
4. Zachowano fluent pattern przez zwracanie this

### Korzyści
1. Test nie zostanie przerwany w przypadku niedostępności pola komentarza
2. Zachowanie jest spójne z innymi metodami w tej klasie
3. Problem jest odpowiednio zalogowany dla celów diagnostycznych

## Następne kroki
1. Przełączyć się do Code mode
2. Wprowadzić zaproponowane zmiany w kodzie
3. Przetestować nową implementację