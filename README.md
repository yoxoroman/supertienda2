# Supertienda — Registro de ventas (Django + PostgreSQL)

## Puesta en marcha local
```bash
python -m venv venv && source venv/bin/activate     # en Windows: venv\Scripts\activate
pip install -r requirements.txt

# Crear la base en PostgreSQL:  createdb supertienda   (o desde pgAdmin)
# Configure las variables: edite el archivo .env (ya incluido; plantilla en .env.example)
#   -> en DATABASE_URL cambie USUARIO y CLAVE por los de su PostgreSQL

python manage.py migrate
python manage.py crear_roles          # crea los grupos Supervisores y Vendedores
python manage.py createsuperuser
python manage.py runserver
```
Sitio público: http://127.0.0.1:8000/ · Administración: http://127.0.0.1:8000/admin/

## Variables de entorno (.env)
`SECRET_KEY`, `DEBUG`, `ALLOWED_HOSTS`, `CSRF_TRUSTED_ORIGINS`, `DATABASE_URL` y `MEDIA_ROOT`.
El archivo `.env` está en `.gitignore` (no se sube a Git). En Render/Neon no se usa el archivo: se definen las mismas variables en el panel de Render.

## Dar de alta al personal
1. Con el superusuario, cree usuarios en el admin, marque **Es staff** y asígnelos al grupo **Supervisores** o **Vendedores**.
2. Opcional: en el registro del vendedor, asocie su usuario para que se preseleccione en las ventas.

## Pruebas
`python manage.py test`

## Estructura
- `personas/` Clientes y Vendedores · `inventario/` Productos · `procedimientos/` Ventas, Detalles y PDF
- `publico/` Comentarios, personalización del tema y páginas públicas · `docs/` documentos del caso
# supertienda2
# supertienda2
