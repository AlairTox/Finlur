
# **FinLur**

FinLur es una aplicación hecha con Flutter para administrar un portafolio de inversión personal en **renta variable** y **renta fija** mexicana.

## Objetivo

Centralizar en un solo lugar:

- Posiciones de renta variable con múltiples compras, costo promedio, ventas y ganancia realizada.
- Instrumentos de renta fija como CETES, BONDDIA, UDIBONOS, bonos y PRLV.
- El valor actual, la inversión, la ganancia y el rendimiento del portafolio.
- El histórico combinado de renta variable y renta fija.
- La gráfica histórica individual de cada instrumento consultado en Yahoo Finance.

## Características previstas

- Agregar, corregir y eliminar compras y ventas de renta variable.
- Buscar instrumentos y obtener cotizaciones e históricos sin usar API keys.
- Actualizar las posiciones guardadas al abrir la aplicación.
- Registrar CETES, BONDDIA, UDIBONOS y otros instrumentos de México.
- Calcular rendimiento fijo por tasa, fechas y periodicidad.
- Guardar todas las operaciones localmente con Drift y SQLite.
- Ejecutar la aplicación en Android, iOS y Linux.

## Tecnologías

- Flutter y Dart
- Riverpod para el estado
- Drift y SQLite para la persistencia local
- Dio para las consultas HTTP
- fl_chart para las gráficas
- Yahoo Finance para búsqueda y datos públicos de mercado

## Cómo ejecutarla

```bash
git clone https://github.com/AlairTox/Finlur.git
cd finlur
flutter pub get
flutter run
```

## Aviso

- Los precios y datos históricos provienen de **Yahoo Finance** mediante endpoints públicos no oficiales, por lo que pueden cambiar o dejar de funcionar sin previo aviso.
- Las proyecciones de renta fija son estimaciones y no reemplazan la información oficial de CETES Directo o del emisor.
- Este proyecto **no está afiliado ni respaldado por Yahoo**.
- Es un proyecto personal y educativo. **No constituye asesoría financiera.**

## Licencia

Distribuido bajo la licencia MIT. Consulta el archivo [LICENSE](LICENSE) para más información.
