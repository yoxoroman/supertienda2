#!/usr/bin/env bash
# Script de construcción para el despliegue (Render u otro PaaS)
set -o errexit
pip install -r requirements.txt
python manage.py collectstatic --no-input
python manage.py migrate
python manage.py crear_roles
