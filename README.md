
FinLur

Aplicación hecha con Flutter para llevar el control de portafolio de inversión personal, tanto de renta variable como de renta fija.

## Objetivo

Tener en un solo lugar:

- Posiciones de **renta variable** (acciones, ETFs), con cantidad y precio de entrada.
- Inversiones de **renta fija**, con monto, tasa y fechas de inicio y vencimiento.
- El **rendimiento** de cada posición y del portafolio completo.
- Una **gráfica histórica** del precio de cada activo y de la evolución del portafolio.

## Características previstas

- Buscador de tickers para agregar nuevas posiciones.
- Precios actualizados al abrir la app.
- Datos guardados localmente en el dispositivo; no se requiere cuenta ni servidor.
- Sin API key: la app consulta Yahoo Finance directamente desde el dispositivo.

## Tecnologías

- Flutter (Dart)
- Riverpod (estado)
- Drift / SQLite (base de datos local)
- Dio (peticiones HTTP)
- fl_chart (gráficas)

## Cómo ejecutarla

```bash
git clone <url-del-repositorio>
cd portfolio_app
flutter pub get
flutter run
```

## Aviso

- Los precios y datos históricos provienen de **Yahoo Finance** mediante endpoints no oficiales, por lo que pueden dejar de funcionar sin previo aviso.
- Este proyecto **no está afiliado ni respaldado por Yahoo**.
- Es un proyecto personal y educativo. **No constituye asesoría financiera.**

## Licencia

Distribuido bajo la licencia MIT. Consulta el archivo [LICENSE](LICENSE) para más información.
