#!/usr/bin/env bash
# Lab 01 — Linux File Permissions & Access Control

set -euo pipefail

mkdir -p ~/Documents
cd ~/Documents

echo "== Working directory =="
pwd

echo "== Create file 'schools' =="
cat > schools <<'EOF'
Lund University
Central Washington University
Highline College
EOF

cat schools
ls -l schools

echo "== Symbolic mode =="
chmod u+x schools; ls -l schools
chmod g+x schools; ls -l schools
chmod o+w schools; ls -l schools
chmod g-x schools; ls -l schools
chmod u-x schools; ls -l schools
chmod a+x schools; ls -l schools

echo "== Octal mode =="
chmod 774 schools; ls -l schools
chmod 764 schools; ls -l schools
chmod 164 schools; ls -l schools
chmod 160 schools; ls -l schools
chmod 760 schools; ls -l schools
chmod 700 schools; ls -l schools
chmod 777 schools; ls -l schools
