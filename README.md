# Fichar

App sencilla para Android que sirve para fichar la entrada y la salida del trabajo y llevar la cuenta de las horas: cuántas haces cada día, cada semana y cada mes, y cuántas te sobran o te faltan.

Todo se guarda en el propio móvil. No hay cuentas, no hay servidores y la app no envía tus datos a ningún sitio.

## Qué hace

- **Fichar con un toque.** El botón grande apunta la hora del momento, sin segundos (07:29:58 queda como 07:29, igual que SAP). Alterna entre entrada y salida, para mañana y tarde. Si te equivocas, tienes **Deshacer** durante 10 minutos.
- **Widget en la pantalla de inicio.** Ficha sin abrir la app. No tiene fondo, como el reloj: un punto rojo cuando estás fuera y verde cuando estás dentro. Lo que fiches en el widget pasa a la app la próxima vez que la abras.
- **Horas por día, semana y mes**, frente a un objetivo semanal (40 h por defecto, que se reparte en 8 h por día laborable).
- **Bolsa de horas de cada mes:** lo que te sobra (+) o te falta (−). Solo resta un día cuando ya ha pasado. Hoy y los días que quedan de la semana no te quitan horas.
- **Tipos de día:** Normal, Festivo, Vacaciones, Baja / permiso (estos tres no restan horas), Recupero horas (gasta horas de la bolsa) y Problema (con nota).
- **Avisos:** marca los días laborables pasados sin fichajes y las salidas que faltan o están mal.
- **Resumen del año**, mes a mes.
- **Sueldo:** puedes apuntar la nómina de cada mes y el precio de la hora extra. La app calcula cuánto valen tus horas extra y a cuánto te sale la hora.
- **Copia de seguridad:** copias tus datos como texto y los restauras pegándolos.

## Archivos

| Archivo | Para qué sirve |
| --- | --- |
| `index.html` | La app (pantalla, cálculos y guardado). |
| `icon.png` | Icono de la app. |
| `build.sh` | Crea el proyecto Android (la app y el widget) y compila la APK. |
| `.github/workflows/build.yml` | Hace que GitHub compile la APK solo, cada vez que subes un cambio. |

## Cómo conseguir la APK

1. Sube los archivos a este repositorio. `build.yml` tiene que ir en la carpeta `.github/workflows/`.
2. En la pestaña **Actions**, espera a que «Crear APK» salga en verde ✅. Tarda de 3 a 5 minutos.
3. En **Releases**, descarga `Fichar.apk`.

No hace falta instalar nada en el ordenador: la compilación la hace GitHub, gratis.

## Instalar en el móvil

1. Abre `Fichar.apk` en el móvil.
2. Si el móvil lo pide, permite **«Instalar apps desconocidas»** para el navegador o el gestor de archivos.
3. Si sale el aviso de Play Protect, toca **Más detalles → Instalar de todas formas**. Aparece porque la app no viene de la Play Store.

Para añadir el widget: deja el dedo pulsado en un hueco de la pantalla de inicio, toca **Widgets**, busca **Fichar** y arrástralo.

## Actualizar sin perder datos

La APK se firma siempre con la misma clave (va dentro de `build.sh`), así que las versiones nuevas se instalan encima de la anterior y conservan los datos.

Aun así, haz de vez en cuando una copia: en la app, baja a **Copia de seguridad**, pulsa **Copiar mis datos** y guarda ese texto (por ejemplo, mandándotelo por correo). Si desinstalas la app o cambias de móvil, pégalo en el mismo cuadro y pulsa **Restaurar**.

## Ajustes

Abajo del todo, en la app:

- **Horas por semana** (40 por defecto).
- **Días laborables por semana** (5: de lunes a viernes).
- **Contar desde:** la fecha a partir de la cual se cuentan las horas.

## Privacidad

- Los fichajes, notas y sueldos se guardan solo en el móvil, dentro de la app.
- Este repositorio no contiene datos de horas de nadie: la app empieza vacía.
- `build.sh` lleva la clave con la que se firma la APK. Si haces público el repositorio, cualquiera podría firmar una app que tu móvil tomaría por una actualización de esta. Por eso es mejor dejar el repositorio **privado**.
