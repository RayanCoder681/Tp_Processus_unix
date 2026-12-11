# sleep 300 
# echo "Sleep pid =$"
# wait


#!/bin/bash
# superviseur.sh -- Niveau 4 : superviser un processus enfant
# et gerer proprement les signaux SIGINT et SIGTERM.

set -u # erreur si variable non definie

enfant="" # PID de l’enfant, vide au depart


cleanup() { # handler : arret propre
echo "Signal recu, arret propre en cours..."
if [[ -n "$enfant" ]] && kill -0 "$enfant" 2>/dev/null; then
    kill -TERM "$enfant"
    wait "$enfant" 2>/dev/null
fi
echo "Enfant arrete, superviseur quitte."
exit 0
}
trap cleanup INT TERM # cleanup sur INT et TERM

sleep 300 & # lancement de l’enfant
enfant=$! # memorisation du PID
echo "Superviseur PID=$$ ; enfant PID=$enfant"

wait "$enfant"
echo "Enfant termine spontanement."