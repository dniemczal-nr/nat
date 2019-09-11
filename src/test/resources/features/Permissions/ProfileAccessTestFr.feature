#mvn clean verify -Dtags="@TC_PERMISSION_06" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true
#@NetRevealSanity
#@NoWLM
#@MainMenu
@Permission
@NetReveal
@NetRevealCasa
@P1

Feature: Profile access

  Background:
    Given I open NetReveal Environment

  @TC_ADMIN_IT_01
  Scenario: TC_ADMIN_IT_01
    When I log into NetReveal as "Administrateur IT"
    And I am on Main Menu
    Then I assert that menu items are:
      | menuItem                                                            | status  |
      | Administration->Queuing and Routing->Gestion des files              | visible |
      | Administration->Queuing and Routing->Gestion des abonnés            | visible |
      | Administration->Queuing and Routing->Gestion des règles de workflow | visible |
      | Administration->Queuing and Routing->Gestion des expressions        | visible |
      | Administration->Queuing and Routing->Recharger Configuration        | visible |
      | Application Builder                                                 | visible |
      | Configurateur de Workflow                                           | visible |
      | Services Manager                                                    | visible |
      | Command And Control                                                 | visible |
    And I am logging out

  @TC_ADMIN_IT_02
  Scenario: TC_ADMIN_IT_02
    When I log into NetReveal as "Administrateur IT"
    And I am on Main Menu
    Then I assert that menu items are:
      | menuItem                               | status      |
      | Administration->Authentication->Users  | not visible |
      | Administration->Authentication->Groups | not visible |
    And I am logging out

  @TC_AUDIT_01
  Scenario: TC_AUDIT_01
    When I log into NetReveal as "Auditeur"
    And I am on Main Menu
    Then I assert that menu items are:
      | menuItem                                        | status  |
      | Changer le mot de passe                         | visible |
      | Travail de groupe                               | visible |
      | Travail de groupe->Toutes les alertes           | visible |
      | Travail de groupe->Tous les dossiers            | visible |
      | Travail de groupe->Tous les groupes de dossiers | visible |
      | Back Office                                     | visible |
      | Back Office->Clients                            | visible |
      | Back Office->Clients->Clients                   | visible |
      | Back Office->Clients->Parties Connectées        | visible |
      | Back Office->Clients->Contreparties             | visible |
      | Back Office->Comptes                            | visible |
      | Back Office->Transactions                       | visible |
      | Back Office->Evènements                         | visible |
      | Command And Control                             | visible |
      | Command And Control->Configurateur de rapport   | visible |
    And I am logging out

  @TC_ADMIN_SF_01
  Scenario: TC_ADMIN_SF_01
    When I log into NetReveal as "Administrateur SF"
    And I am on Main Menu
    Then I assert that menu items are:
      | menuItem                                                                 | status  |
      | Scenario Manager - AML Suspicious Activity                               | visible |
      | Scenario Manager - AML Suspicious Activity->Scenario Manager             | visible |
      | Scenario Manager - AML Suspicious Activity->Gestion des Listes Partagées | visible |
      | Scenario Manager - CDD                                                   | visible |
      | Scenario Manager - CDD->Risk Model Administration                        | visible |
      | Scenario Manager - CDD->Scenario Manager                                 | visible |
      | Scenario Manager - CDD->Gestion des Listes Partagées                     | visible |
      | Scenario Manager - CDD->Rescore All                                      | visible |
      | Watchlist Manager                                                        | visible |
      | Watchlist Manager->Listes                                                | visible |
      | Watchlist Manager->Administration                                        | visible |
      | Watchlist Manager->Business Areas                                        | visible |
      | Watchlist Manager->Processing                                            | visible |
      | Command And Control                                                      | visible |
      | Command And Control->Configuration                                       | visible |
      | Command And Control->Exporter la Configuration                           | visible |
      | Command And Control->Importer la Configuration                           | visible |
      | Command And Control->Recharger la Configuration                          | visible |
      | Command And Control->Configurateur de rapport                            | visible |
      | Administration->Authentication                                           | visible |
      | Administration->Authentication->Users                                    | visible |
      | Administration->Authentication->Groups                                   | visible |
      | Administration->Queuing and Routing                                      | visible |
      | Administration->Queuing and Routing->Gestion des files                   | visible |
      | Administration->Queuing and Routing->Gestion des abonnés                 | visible |
      | Administration->Queuing and Routing->Gestion des règles de workflow      | visible |
      | Administration->Queuing and Routing->Gestion des expressions             | visible |
      | Administration->Queuing and Routing->Recharger Configuration             | visible |
    And I am logging out

  @TC_ADMIN_SF_02
  Scenario: TC_ADMIN_SF_02
    When I log into NetReveal as "Administrateur SF"
    And I am on Main Menu
    #Todo
    Then I assert that menu items are:
      | menuItem      | status      |
      | Customer data | not visible |
      | Account data  | not visible |
      | Alerts data   | not visible |
      | Cases data    | not visible |
    And I am logging out

  @TC_ADMIN_US_01
  Scenario: TC_ADMIN_US_01
    When I log into NetReveal as "Administrateur Utilisateur"
    And I am on Main Menu
    Then I assert that menu items are:
      | menuItem                               | status  |
      | Administration->Authentication->Users  | visible |
      | Administration->Authentication->Groups | visible |
    And I am logging out


  @TC_ADMIN_US_02
  Scenario: TC_ADMIN_US_02
    When I log into NetReveal as "Administrateur Utilisateur"
    And I am on Main Menu
    Then I assert that menu items are:
      | menuItem                                                            | status      |
      | Administration->Queuing and Routing->Gestion des files              | not visible |
      | Administration->Queuing and Routing->Gestion des abonnés            | not visible |
      | Administration->Queuing and Routing->Gestion des règles de workflow | not visible |
      | Administration->Queuing and Routing->Manage Expression              | not visible |
      | Administration->Queuing and Routing->Recharger Configuration        | not visible |
      | Application Builder                                                 | not visible |
      | Configurateur de Workflow                                           | not visible |
    And I am logging out

  @TC_PERMISSION_01
  Scenario: TC_PERMISSION_01
    When I log into NetReveal as "AdminFr"
    And I am on Main Menu
    Then I assert that menu items are:
      | menuItem                                        | status  |
      | Changer le mot de passe                         | visible |
      | Watchlist Manager                               | visible |
      | Administration                                  | visible |
      | Command And Control                             | visible |
      | Command And Control->Configuration              | visible |
      | Command And Control->Exporter la Configuration  | visible |
      | Command And Control->Importer la Configuration  | visible |
      | Command And Control->Recharger la Configuration | visible |
    And I am logging out

  @TC_PERMISSION_02
  Scenario: TC_PERMISSION_02
    When I log into NetReveal as "Administrateur SF"
    And I am on Main Menu
    Then I assert that menu items are:
      | menuItem                                                                 | status  |
      | Changer le mot de passe                                                  | visible |
      | Fermer la session                                                        | visible |
      | Scenario Manager - AML Suspicious Activity                               | visible |
      | Scenario Manager - AML Suspicious Activity->Scenario Manager             | visible |
      | Scenario Manager - AML Suspicious Activity->Gestion des Listes Partagées | visible |
      | Scenario Manager - CDD                                                   | visible |
      | Scenario Manager - CDD->Risk Model Administration                        | visible |
      | Scenario Manager - CDD->Scenario Manager                                 | visible |
      | Watchlist Manager                                                        | visible |
      | Watchlist Manager->Listes                                                | visible |
      | Watchlist Manager->Administration                                        | visible |
      | Watchlist Manager->Business Areas                                        | visible |
      | Watchlist Manager->Processing                                            | visible |
      | Command And Control                                                      | visible |
      | Command And Control->Configuration                                       | visible |
      | Command And Control->Exporter la Configuration                           | visible |
      | Command And Control->Importer la Configuration                           | visible |
      | Command And Control->Recharger la Configuration                          | visible |
      | Command And Control->Configurateur de rapport                            | visible |
      | Administration                                                           | visible |
      | Administration->Authentication                                           | visible |
      | Administration->Authentication->Users                                    | visible |
      | Administration->Authentication->Groups                                   | visible |
      | Administration->Queuing and Routing                                      | visible |
      | Administration->Queuing and Routing->Gestion des files                   | visible |
      | Administration->Queuing and Routing->Gestion des abonnés                 | visible |
      | Administration->Queuing and Routing->Gestion des règles de workflow      | visible |
      | Administration->Queuing and Routing->Manage Expression                   | visible |
      | Administration->Queuing and Routing->Recharger Configuration             | visible |
    And I am logging out

  @TC_PERMISSION_03
  Scenario: TC_PERMISSION_03
    When I log into NetReveal as "Auditeur"
    And I am on Main Menu
    Then I assert that menu items are:
      | menuItem                                        | status  |
      | Changer le mot de passe                         | visible |
      | Fermer la session                               | visible |
      | Travail de groupe                               | visible |
      | Travail de groupe->Toutes les alertes           | visible |
      | Travail de groupe->Tous les dossiers            | visible |
      | Travail de groupe->Tous les groupes de dossiers | visible |
      | Back Office                                     | visible |
      | Back Office->Clients                            | visible |
      | Back Office->Clients->Clients                   | visible |
      | Back Office->Clients->Parties Connectées        | visible |
      | Back Office->Clients->Contreparties             | visible |
      | Back Office->Comptes                            | visible |
      | Back Office->Transactions                       | visible |
      | Back Office->Evènements                         | visible |
      | Command And Control                             | visible |
      | Command And Control->Configurateur de rapport   | visible |
    And I am logging out

  @TC_PERMISSION_04
  Scenario: TC_PERMISSION_04
    When I log into NetReveal as "Investigateur N1"
    And I am on Main Menu
    Then I assert that menu items are:
      | menuItem                                                               | status  |
      | Home Page                                                              | visible |
      | Changer le mot de passe                                                | visible |
      | Fermer la session                                                      | visible |
      | Mon travail                                                            | visible |
      | Mon travail->Page d'accueil                                            | visible |
      | Mon travail->Mes alertes                                               | visible |
      | Mon travail->Mes alertes->Mes alertes actives                          | visible |
      | Mon travail->Mes alertes->Créer une nouvelle alerte                    | visible |
      | Mon travail->Prendre l'alerte suivante                                 | visible |
      | Mon travail->Mes dossiers                                              | visible |
      | Mon travail->Mes dossiers->Mes dossiers actifs                         | visible |
      | Mon travail->Mes dossiers->Créer un nouveau dossier                    | visible |
      | Mon travail->Mes groupes de dossiers->Mes groupes de dossiers          | visible |
      | Mon travail->Mes groupes de dossiers->Création d'un groupe de dossiers | visible |
      | Mon travail->Mes tâches                                                | visible |
      | Mon travail->Mes tâches->Vue journalière                               | visible |
      | Mon travail->Mes tâches->Vue hebdomadaire                              | visible |
      | Mon travail->Mes tâches->Tâches Expirées                               | visible |
      | Mon travail->Mes tâches affectées                                      | visible |
      | Mon travail->Mes tâches affectées->Vue journalière                     | visible |
      | Mon travail->Mes tâches affectées->Vue hebdomadaire                    | visible |
      | Mon travail->Mes tâches affectées->Tâches Expirées                     | visible |
      | Mon travail->Mes notifications                                         | visible |
      | Mon travail->Mes notifications->Boîte de Réception                     | visible |
      | Mon travail->Mes notifications->Items Envoyés                          | visible |
      | Mon travail->Mes notifications->Items Supprimés                        | visible |
      | Travail de groupe                                                      | visible |
      | Travail de groupe->Toutes les alertes                                  | visible |
      | Travail de groupe->All WLM Alerts by Identifier                        | visible |
      | Travail de groupe->Tous les dossiers                                   | visible |
      | Travail de groupe->Tous les groupes de dossiers                        | visible |
      | Back Office                                                            | visible |
      | Back Office->Clients                                                   | visible |
      | Back Office->Clients->Clients                                          | visible |
      | Back Office->Clients->Parties Connectées                               | visible |
      | Back Office->Clients->Contreparties                                    | visible |
      | Back Office->Comptes                                                   | visible |
      | Back Office->Transactions                                              | visible |
      | Back Office->Evènements                                                | visible |
      | Command And Control                                                    | visible |
      | Command And Control->Configurateur de rapport                          | visible |
    And I am logging out

  @TC_PERMISSION_05
  Scenario: TC_PERMISSION_05
    When I log into NetReveal as "Investigateur N2"
    And I am on Main Menu
    Then I assert that menu items are:
      | menuItem                                                               | status  |
      | Home Page                                                              | visible |
      | Changer le mot de passe                                                | visible |
      | Fermer la session                                                      | visible |
      | Mon travail                                                            | visible |
      | Mon travail->Page d'accueil                                            | visible |
      | Mon travail->Mes alertes                                               | visible |
      | Mon travail->Mes alertes->Mes alertes actives                          | visible |
      | Mon travail->Mes alertes->Créer une nouvelle alerte                    | visible |
      | Mon travail->Prendre l'alerte suivante                                 | visible |
      | Mon travail->Mes dossiers                                              | visible |
      | Mon travail->Mes dossiers->Mes dossiers actifs                         | visible |
      | Mon travail->Mes dossiers->Créer un nouveau dossier                    | visible |
      | Mon travail->Mes groupes de dossiers->Mes groupes de dossiers          | visible |
      | Mon travail->Mes groupes de dossiers->Création d'un groupe de dossiers | visible |
      | Mon travail->Mes tâches                                                | visible |
      | Mon travail->Mes tâches->Vue journalière                               | visible |
      | Mon travail->Mes tâches->Vue hebdomadaire                              | visible |
      | Mon travail->Mes tâches->Tâches Expirées                               | visible |
      | Mon travail->Mes tâches affectées                                      | visible |
      | Mon travail->Mes tâches affectées->Vue journalière                     | visible |
      | Mon travail->Mes tâches affectées->Vue hebdomadaire                    | visible |
      | Mon travail->Mes tâches affectées->Tâches Expirées                     | visible |
      | Mon travail->Mes notifications                                         | visible |
      | Mon travail->Mes notifications->Boîte de Réception                     | visible |
    And I am logging out

  @TC_PERMISSION_06
  Scenario: TC_PERMISSION_06
    When I log into NetReveal as "Administrateur SI"
    And I am on Main Menu
    Then I assert that menu items are:
      | menuItem                                                                 | status      |
      | Mon travail->Page d'accueil                                              | not visible |
      | Mon travail->Mes alertes                                                 | not visible |
      | Mon travail->Mes alertes->Mes alertes actives                            | not visible |
      | Mon travail->Mes alertes->Créer une nouvelle alerte                      | not visible |
      | Mon travail->Prendre l'alerte suivante                                   | not visible |
      | Mon travail->Mes dossiers                                                | not visible |
      | Mon travail->Mes dossiers->Mes dossiers actifs                           | not visible |
      | Mon travail->Mes dossiers->Créer un nouveau dossier                      | not visible |
      | Mon travail->Mes groupes de dossiers->Mes groupes de dossiers            | not visible |
      | Mon travail->Mes groupes de dossiers->Création d'un groupe de dossiers   | not visible |
      | Mon travail->Mes tâches                                                  | not visible |
      | Mon travail->Mes tâches->Vue journalière                                 | not visible |
      | Mon travail->Mes tâches->Vue hebdomadaire                                | not visible |
      | Mon travail->Mes tâches->Tâches Expirées                                 | not visible |
      | Mon travail->Mes tâches affectées                                        | not visible |
      | Mon travail->Mes tâches affectées->Vue journalière                       | not visible |
      | Mon travail->Mes tâches affectées->Vue hebdomadaire                      | not visible |
      | Mon travail->Mes tâches affectées->Tâches Expirées                       | not visible |
      | Mon travail->Mes notifications                                           | not visible |
      | Mon travail->Mes notifications->Boîte de Réception                       | not visible |
      | Mon travail->Mes notifications->Items Envoyés                            | not visible |
      | Mon travail->Mes notifications->Items Supprimés                          | not visible |
      | Travail de groupe->Toutes les alertes                                    | not visible |
      | Travail de groupe->All WLM Alerts by Identifier                          | not visible |
      | Travail de groupe->Tous les dossiers                                     | not visible |
      | Travail de groupe->Tous les groupes de dossiers                          | not visible |
      | Back Office->Clients                                                     | not visible |
      | Back Office->Clients->Clients                                            | not visible |
      | Back Office->Clients->Parties Connectées                                 | not visible |
      | Back Office->Clients->Contreparties                                      | not visible |
      | Back Office->Comptes                                                     | not visible |
      | Back Office->Transactions                                                | not visible |
      | Back Office->Evènements                                                  | not visible |
      | Scenario Manager - AML Suspicious Activity                               | not visible |
      | Scenario Manager - AML Suspicious Activity->Scenario Manager             | not visible |
      | Scenario Manager - AML Suspicious Activity->Gestion des Listes Partagées | not visible |
      | Scenario Manager - CDD                                                   | not visible |
      | Scenario Manager - CDD->Risk Model Administration                        | not visible |
      | Scenario Manager - CDD->Scenario Manager                                 | not visible |
      | Scenario Manager - CDD->Gestion des Listes Partagées                     | not visible |
      | Scenario Manager - CDD-> Rescore All                                     | not visible |
      | Watchlist Manager                                                        | not visible |
      | Watchlist Manager->Listes                                                | not visible |
      | Watchlist Manager->Business Areas                                        | not visible |
      | Watchlist Manager->Processing                                            | not visible |
      | Command And Control->Configurateur de rapport                            | not visible |
      | Administration->Authentication                                           | not visible |
      | Administration->Authentication->Users                                    | not visible |
      | Administration->Authentication->Groups                                   | not visible |
      | Administration->Queuing and Routing                                      | not visible |
      | Administration->Queuing and Routing->Gestion des files                   | not visible |
      | Administration->Queuing and Routing->Gestion des abonnés                 | not visible |
      | Administration->Queuing and Routing->Gestion des règles de workflow      | not visible |
      | Administration->Queuing and Routing->Manage Expression                   | not visible |
      | Administration->Queuing and Routing->Recharger Configuration             | not visible |
    And I am logging out

  @TC_PERMISSION_07
  Scenario: TC_PERMISSION_07
    When I log into NetReveal as "Administrateur SF"
    And I am on Main Menu
    Then I assert that menu items are:
      | menuItem                                                               | status      |
      | Mon travail->Page d'accueil                                            | not visible |
      | Mon travail->Mes alertes                                               | not visible |
      | Mon travail->Mes alertes->Mes alertes actives                          | not visible |
      | Mon travail->Mes alertes->Créer une nouvelle alerte                    | not visible |
      | Mon travail->Prendre l'alerte suivante                                 | not visible |
      | Mon travail->Mes dossiers                                              | not visible |
      | Mon travail->Mes dossiers->Mes dossiers actifs                         | not visible |
      | Mon travail->Mes dossiers->Créer un nouveau dossier                    | not visible |
      | Mon travail->Mes groupes de dossiers->Mes groupes de dossiers          | not visible |
      | Mon travail->Mes groupes de dossiers->Création d'un groupe de dossiers | not visible |
      | Mon travail->Mes tâches                                                | not visible |
      | Mon travail->Mes tâches->Vue journalière                               | not visible |
      | Mon travail->Mes tâches->Vue hebdomadaire                              | not visible |
      | Mon travail->Mes tâches->Tâches Expirées                               | not visible |
      | Mon travail->Mes tâches affectées                                      | not visible |
      | Mon travail->Mes tâches affectées->Vue journalière                     | not visible |
      | Mon travail->Mes tâches affectées->Vue hebdomadaire                    | not visible |
      | Mon travail->Mes tâches affectées->Tâches Expirées                     | not visible |
      | Mon travail->Mes notifications                                         | not visible |
      | Mon travail->Mes notifications->Boîte de Réception                     | not visible |
      | Mon travail->Mes notifications->Items Envoyés                          | not visible |
      | Mon travail->Mes notifications->Items Supprimés                        | not visible |
      | Travail de groupe->Toutes les alertes                                  | not visible |
      | Travail de groupe->All WLM Alerts by Identifier                        | not visible |
      | Travail de groupe->Tous les dossiers                                   | not visible |
      | Travail de groupe->Tous les groupes de dossiers                        | not visible |
    And I am logging out

  @TC_PERMISSION_08
  Scenario: TC_PERMISSION_08
    When I log into NetReveal as "Auditeur"
    And I am on Main Menu
    Then I assert that menu items are:
      | menuItem                                                                 | status      |
      | Mon travail->Page d'accueil                                              | not visible |
      | Mon travail->Mes alertes                                                 | not visible |
      | Mon travail->Mes alertes->Mes alertes actives                            | not visible |
      | Mon travail->Mes alertes->Créer une nouvelle alerte                      | not visible |
      | Mon travail->Prendre l'alerte suivante                                   | not visible |
      | Mon travail->Mes dossiers                                                | not visible |
      | Mon travail->Mes dossiers->Mes dossiers actifs                           | not visible |
      | Mon travail->Mes dossiers->Créer un nouveau dossier                      | not visible |
      | Mon travail->Mes groupes de dossiers->Mes groupes de dossiers            | not visible |
      | Mon travail->Mes groupes de dossiers->Création d'un groupe de dossiers   | not visible |
      | Mon travail->Mes tâches                                                  | not visible |
      | Mon travail->Mes tâches->Vue journalière                                 | not visible |
      | Mon travail->Mes tâches->Vue hebdomadaire                                | not visible |
      | Mon travail->Mes tâches->Tâches Expirées                                 | not visible |
      | Mon travail->Mes tâches affectées                                        | not visible |
      | Mon travail->Mes tâches affectées->Vue journalière                       | not visible |
      | Mon travail->Mes tâches affectées->Vue hebdomadaire                      | not visible |
      | Mon travail->Mes tâches affectées->Tâches Expirées                       | not visible |
      | Mon travail->Mes notifications                                           | not visible |
      | Mon travail->Mes notifications->Boîte de Réception                       | not visible |
      | Mon travail->Mes notifications->Items Envoyés                            | not visible |
      | Mon travail->Mes notifications->Items Supprimés                          | not visible |
      | Travail de groupe->All WLM Alerts by Identifier                          | not visible |
      | Scenario Manager - AML Suspicious Activity                               | not visible |
      | Scenario Manager - AML Suspicious Activity->Scenario Manager             | not visible |
      | Scenario Manager - AML Suspicious Activity->Gestion des Listes Partagées | not visible |
      | Scenario Manager - CDD                                                   | not visible |
      | Scenario Manager - CDD->Risk Model Admin                                 | not visible |
      | Scenario Manager - CDD->Scenario Manager                                 | not visible |
      | Scenario Manager - CDD->Gestion des Listes Partagées                     | not visible |
      | Scenario Manager - CDD-> Rescore All                                     | not visible |
      | Watchlist Manager                                                        | not visible |
      | Watchlist Manager->Listes                                                | not visible |
      | Watchlist Manager->Administration                                        | not visible |
      | Watchlist Manager->Business Areas                                        | not visible |
      | Watchlist Manager->Processing                                            | not visible |
      | Command And Control->Configuration                                       | not visible |
      | Command And Control->Exporter la Configuration                           | not visible |
      | Command And Control->Importer la Configuration                           | not visible |
      | Command And Control->Recharger la Configuration                          | not visible |
      | Administration                                                           | not visible |
      | Administration->Authentication                                           | not visible |
      | Administration->Authentication->Users                                    | not visible |
      | Administration->Authentication->Groups                                   | not visible |
      | Administration->Queuing and Routing                                      | not visible |
      | Administration->Queuing and Routing->Gestion des files                   | not visible |
      | Administration->Queuing and Routing->Gestion des abonnés                 | not visible |
      | Administration->Queuing and Routing->Gestion des règles de workflow      | not visible |
      | Administration->Queuing and Routing->Manage Expression                   | not visible |
      | Administration->Queuing and Routing->Recharger Configuration             | not visible |
    And I am logging out

  @TC_PERMISSION_09
  Scenario: TC_PERMISSION_09
    When I log into NetReveal as "Investigateur N1"
    And I am on Main Menu
    Then I assert that menu items are:
      | menuItem                                                            | status      |
      | Travail de groupe->All WLM Alerts by Identifier                     | not visible |
      | Scenario Manager - AML                                              | not visible |
      | Scenario Manager - AML->Scenario Manager                            | not visible |
      | Scenario Manager - AML->Gestion des Listes Partagées                | not visible |
      | Scenario Manager - CDD                                              | not visible |
      | Scenario Manager - CDD->Risk Model Admin                            | not visible |
      | Scenario Manager - CDD->Scenario Manager                            | not visible |
      | Scenario Manager - CDD->Gestion des Listes Partagées                | not visible |
      | Scenario Manager - CDD->Rescore All                                 | not visible |
      | Watchlist Manager                                                   | not visible |
      | Watchlist Manager->Listes                                           | not visible |
      | Watchlist Manager->Administration                                   | not visible |
      | Watchlist Manager->Business Areas                                   | not visible |
      | Watchlist Manager->Processing                                       | not visible |
      | Command And Control->Configuration                                  | not visible |
      | Command And Control->Exporter la Configuration                      | not visible |
      | Command And Control->Importer la Configuration                      | not visible |
      | Command And Control->Recharger la Configuration                     | not visible |
      | Administration                                                      | not visible |
      | Administration->Authentication                                      | not visible |
      | Administration->Authentication->Users                               | not visible |
      | Administration->Authentication->Groups                              | not visible |
      | Administration->Queuing and Routing                                 | not visible |
      | Administration->Queuing and Routing->Gestion des files              | not visible |
      | Administration->Queuing and Routing->Gestion des abonnés            | not visible |
      | Administration->Queuing and Routing->Gestion des règles de workflow | not visible |
      | Administration->Queuing and Routing->Manage Expression              | not visible |
      | Administration->Queuing and Routing->Recharger Configuration        | not visible |
    And I am logging out

  @TC_PERMISSION_10
  Scenario: TC_PERMISSION_10
    When I log into NetReveal as "Investigateur N2"
    And I am on Main Menu
    Then I assert that menu items are:
      | menuItem                                                                 | status      |
      | Travail de groupe->All WLM Alerts by Identifier                          | not visible |
      | Scenario Manager - AML Suspicious Activity                               | not visible |
      | Scenario Manager - AML Suspicious Activity->Scenario Manager             | not visible |
      | Scenario Manager - AML Suspicious Activity->Gestion des Listes Partagées | not visible |
      | Scenario Manager - CDD                                                   | not visible |
      | Scenario Manager - CDD->Risk Model Admin                                 | not visible |
      | Scenario Manager - CDD->Scenario Manager                                 | not visible |
      | Scenario Manager - CDD->Gestion des Listes Partagées                     | not visible |
      | Scenario Manager - CDD->Rescore All                                      | not visible |
      | Watchlist Manager                                                        | not visible |
      | Watchlist Manager->Listes                                                | not visible |
      | Watchlist Manager->Administration                                        | not visible |
      | Watchlist Manager->Business Areas                                        | not visible |
      | Watchlist Manager->Processing                                            | not visible |
      | Command And Control->Configuration                                       | not visible |
      | Command And Control->Exporter la Configuration                           | not visible |
      | Command And Control->Importer la Configuration                           | not visible |
      | Command And Control->Recharger la Configuration                          | not visible |
      | Administration->Authentication                                           | not visible |
      | Administration->Authentication->Users                                    | not visible |
      | Administration->Authentication->Groups                                   | not visible |
      | Administration->Queuing and Routing->Gestion des files                   | not visible |
      | Administration->Queuing and Routing->Gestion des règles de workflow      | not visible |
      | Administration->Queuing and Routing->Manage Expression                   | not visible |
      | Administration->Queuing and Routing->Recharger Configuration             | not visible |
    And I am logging out

  @TC_AUDIT_02
  Scenario: TC_AUDIT_02
    When I log into NetReveal as "Auditeur"
    And I am on Main Menu
    And I open menu item: "Travail de groupe->Toutes les alertes"
    And I open first available alert
    Then I assert that access to Alert actions is forbidden
    And I assert that modification of alert fields is forbidden
    And I am on Main Menu
    And I am logging out

  @TC_AUDIT_03
  Scenario: TC_AUDIT_03
    When I log into NetReveal as "Auditeur"
    And I am on Main Menu
    And I open menu item: "Travail de groupe->Tous les dossiers"
    And I open first available case
    Then I assert that access to Case data is forbidden
    And I assert that modification of Case fields is forbidden
    And I am on Main Menu
    And I am logging out