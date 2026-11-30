CARWAHS EN RAILWAY - GRATIS

Haz esto, en este orden:

1) Crea un repo en GitHub:
   https://github.com/new
   Nombre: carwahs
   Arrastra TODOS los archivos de esta carpeta al navegador para subirlos.
   NO subas ningun archivo .env.

2) Entra a Railway:
   https://railway.com/new
   New Project -> Deploy from GitHub repo -> elige "carwahs".
   (Railway detecta el Dockerfile automaticamente.)

3) Dentro del proyecto:
   + New -> Database -> Add PostgreSQL.

4) En el servicio de la web (carwahs):
   Variables -> New Variable
   Name:  DATABASE_URL
   Value: ${{Postgres.DATABASE_URL}}
   Guarda. Luego Redeploy.
   (Si no te deja la referencia, copia el valor DATABASE_URL de la
   pestaña Variables de Postgres y pégalo.)

5) Espera 2-4 minutos.
   Settings -> Domains -> Generate Domain.
   Esa es tu URL.

Si te sale "Trial expired":
   Settings -> Plans -> Free ($0/mes) -> Redeploy.
   NO hagas clic en Upgrade/Hobby.

LOGIN:
   usuario: admin
   clave:   AdminCarwash2026!

Nota: en gratis el sitio duerme y despierta. La primera carga tarda un poco.
