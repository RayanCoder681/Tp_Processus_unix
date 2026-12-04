#!/bin/bash
# mini_superviseur.sh — Niveau 4 EXPERT : mini-projet.
# Lance un processus de test, surveille sa présence, le redémarre en cas
# de mort anticipée dans la limite d'un budget, journalise chaque action,
# s'arrête proprement sur SIGINT/SIGTERM.

set -u                                      #  1

CMD=("sleep" "30")                          #  2  commande à superviser
LOG="$HOME/tp-processus/superviseur.log"    #  3  fichier de journalisation
MAX_REDEM=3                                 #  4  budget de redémarrages
DELAI=2                                     #  5  attente entre tentatives
INTERVALLE=1                                #  6  période de surveillance

mkdir -p "$(dirname "$LOG")"                #  7  s'assurer que le dossier existe

enfant=""                                   #  8  PID de l'enfant, vide
redem=0                                     #  9  compteur de redémarrages
arret=0                                     # 10  drapeau d'arrêt demandé

log() {                                     # 11  écriture horodatée dans le log
    printf '%s [superviseur=%d] %s\n' \
        "$(date '+%Y-%m-%d %H:%M:%S')" "$$" "$*" >> "$LOG"
}

demarrer_enfant() {                         # 12  lance l'enfant et note le PID
    "${CMD[@]}" &
    enfant=$!
    log "DEMARRAGE  pid=$enfant  cmd=${CMD[*]}  (tentative $((redem+1))/$MAX_REDEM)"
}

cleanup() {                                 # 13  arrêt propre sur signal
    arret=1
    log "SIGNAL     arrêt demandé"
    if [[ -n "$enfant" ]] && kill -0 "$enfant" 2>/dev/null; then
        kill -TERM "$enfant"
        for _ in 1 2 3 4 5; do              # 14  grâce de 5 secondes
            kill -0 "$enfant" 2>/dev/null || break
            sleep 1
        done
        if kill -0 "$enfant" 2>/dev/null; then
            log "FORCAGE    enfant pid=$enfant ne répond pas, SIGKILL"
            kill -KILL "$enfant"
        fi
    fi
    log "FIN        superviseur quitte proprement"
    exit 0
}
trap cleanup INT TERM                       # 15

log "INIT       budget=$MAX_REDEM  intervalle=${INTERVALLE}s"
demarrer_enfant                             # 16  premier lancement

while (( arret == 0 )); do                  # 17  boucle de surveillance
    sleep "$INTERVALLE"
    if ! kill -0 "$enfant" 2>/dev/null; then
        wait "$enfant" 2>/dev/null          # 18  récolte le code de sortie
        code=$?
        log "MORT       enfant pid=$enfant  code=$code"
        if (( redem + 1 >= MAX_REDEM )); then
            log "LIMITE     $MAX_REDEM tentatives atteintes, abandon"
            break
        fi
        redem=$((redem + 1))
        log "ATTENTE    ${DELAI}s avant redémarrage"
        sleep "$DELAI"
        demarrer_enfant
    fi
done

log "SORTIE     code final=$?"
