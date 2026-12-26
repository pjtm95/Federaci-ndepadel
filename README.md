# FNPH · Federación Nacional de Pádel Honduras

Plataforma móvil de torneos, ranking, carnet de jugador, clubes afiliados y tienda oficial.

## Desarrollo

```bash
npm install
env -u DATABASE_URL npm run dev
```

El panel `/admin` permanece bloqueado hasta definir `FNPH_ADMIN_PASSWORD` en el entorno. No guardes esa contraseña en el repositorio.

## Datos

La app usa Postgres en producción (`DATABASE_URL`) y PGlite en local. Las migraciones están en `migrations/`.

El archivo histórico carga los torneos verificados de 2025–2026. Los marcadores que no fueron publicados se muestran como resultado por confirmar y se pueden editar en `/admin`. El ranking FNPH suma el libro `ranking_point_entries`; esos puntos iniciales se pueden ajustar en Puntos FNPH.
