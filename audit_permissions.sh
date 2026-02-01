#!/bin/bash
# Script d'audit des permissions critiques
# Auteur: Votre Nom

echo "=========================================="
echo "AUDIT DES PERMISSIONS CRITIQUES"
echo "=========================================="
echo ""

# Fichiers sensibles
FICHIERS_SENSIBLES=(
    "/etc/passwd"
    "/etc/shadow"
    "/etc/group"
    "/etc/sudoers"
)

echo "Permissions des fichiers sensibles:"
for fichier in "${FICHIERS_SENSIBLES[@]}"; do
    if [ -f "$fichier" ]; then
        ls -l "$fichier"
    fi
done

echo ""
echo "Fichiers avec SUID bit (peuvent être dangereux):"
find /usr/bin -perm -4000 -type f -ls 2>/dev/null | head -n 10

echo ""
echo "=========================================="
