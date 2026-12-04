# TP — Gestion des processus sous Linux

Compte rendu pratique portant sur la gestion, l’observation et la supervision des processus Unix/Linux.

---

## Sommaire

1. [Introduction](#1-introduction)
2. [Niveau 1 — Découvrir les processus](#2-niveau-1--découvrir-les-processus)
3. [Niveau 1 — Premier-plan et arrière-plan](#3-niveau-1--premier-plan-arrière-plan-et-travaux-du-shell)
4. [Niveau 2 — Signaux et terminaison](#4-niveau-2--signaux-et-terminaison-contrôlée)
5. [Niveau 2 — Recherche et filtrage](#5-niveau-2--recherche-et-filtrage)
6. [Niveau 3 — Priorités CPU](#6-niveau-3--priorités-et-consommation-cpu)
7. [Niveau 3 — Relations parent-enfant](#7-niveau-3--relation-parent-enfant-et-zombies)
8. [Niveau 3 — Surveillance des ressources](#8-niveau-3--surveillance-des-ressources)
9. [Niveau 4 — Script avec `trap`](#9-niveau-4--script-de-surveillance-avec-trap)
10. [Niveau 4 — `/proc` et `strace`](#10-niveau-4--étude-de-proc-et-traçage-système)
11. [Niveau 4 — Mini-projet](#11-niveau-4--mini-projet--superviseur-de-processus)
12. [Questions de synthèse](#12-questions-de-synthèse)
13. [Conclusion](#13-conclusion)

---

## 1. Introduction

Ce projet reprend les exercices du travail pratique consacré à la **gestion des processus sous Linux**.

Les notions étudiées sont :

- l'identification des processus ;
- les états et l'arborescence des processus ;
- l'exécution en avant-plan ou en arrière-plan ;
- l'utilisation des signaux ;
- la gestion de la priorité CPU ;
- les relations entre processus parent et enfant ;
- les processus zombies ;
- la lecture des informations avec `/proc` ;
- la supervision des processus ;
- le traçage des appels système.

### Environnement utilisé

- Ubuntu 24.04.5 LTS — Noble Numbat ;
- terminal Bash ;
- utilisateur standard ;
- aucun processus système n'a été utilisé comme cible ;
- aucune commande destructive n'a été utilisée sans vérification.

Vérifier l'environnement :

```bash
hostnamectl
whoami
ps --version
command -v strace pstree pgrep pkill
