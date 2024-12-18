package com.netreveal.support.genAI.processMessageStrategies;

public class SaveAsFeatureStrategy implements ChatMessageProcessingStrategy {
    @Override
    public void processMessage(String chatResponse, String role) {

    }
    //mechanizm sprawdzenia czy response zgadza sie z formatem oczekiwanym,
    //jak tak to dopiero zapisz, chodzi o mechanizm automatyczny - zabezpieczenie
    // ze kiedy juz ja nie sprawdzam to niech chociaz automat tu odbije ostatnią odpowiedz
    //do chata z prosba o zachowanie oczekwianego formatu . Bede tu chcial przechwycic moją ostatnia
    //prosbe do czata i automatycznie ją ponowic z dopiskiem typu prosiłem o to: "xyx."
    //zachowaj ten format. I np jak 10 razy sproboje i sie nie uda to moge blad rzucic
    //albo przelaczyc sie na strategie z LetMeCheck gdzie wejde w chat przez plik na nowo.
    // po tych 10 np probach ta strategia bedzie wystawiala komunikat o potrzebie przelaczenia sie na
    //let me check - albo zdecydowania czy odpuszczam czy jeszcz probuje negocjowac w trybie letme check
    //
    //PA TO - multiplikacja malych inteligencji aby robily prostsze rzeczy naprawiajac dzialanie ich braci
    //strategia moze nawet odezwac sie do NOWEJ! instancji czata aby jej powiedziec, hej:
    // mam taki wynik a oczekuje tego formatu. Wyraz opinie czy format jest poprawny.(czyli zanim
    //trafi to do klasy assistant bedzie jeszcze odpowiednio byc moze naprawione lub obrobione
    //przez dodatkowa instancje.Assitant bedzie dzialal na pewniejszych danych
    //I wtedy pyk ona strategią typu TellYourOpinionAboutThisFormat wydaje bądz
    // nie zezwolenie na przez zwrot rostej flagi, tak ze ta pierwsza ma zielone do dalszego dzialania

    //moze byc np firstCompareToDocStrategy - wtedy jeszcze dodatkowa instancja po drodze sprawdzi ponownie
    //w dokumentacji i np poda swoje watpliwosci


}
