# MindPlay – Entrena tu mente

PWA en español lista para instalar. Está hecha con HTML, CSS y JavaScript sin paquetes ni servicios externos. El perfil, los puntos, el historial y la clasificación se guardan en el almacenamiento local del navegador.

## Ejecutar en tu computadora

Una PWA y su caché offline necesitan `localhost` o HTTPS. No abras `index.html` directamente como archivo.

1. Instala Node.js si aún no está disponible.
2. En Windows, haz doble clic en `Iniciar MindPlay.bat`.
3. Abre `http://localhost:4173` en el navegador.

También puedes servir la carpeta con cualquier servidor estático local. El primer acceso requiere conexión al servidor; después el service worker guarda los archivos principales para jugar sin conexión.

## Publicar gratis con GitHub Pages

1. Crea una cuenta gratuita de GitHub y un repositorio público llamado `mindplay`.
2. Sube **el contenido de esta carpeta** al nivel raíz del repositorio (`index.html`, `app.js`, `manifest.json`, etc.). Incluye la carpeta oculta `.github/workflows`.
3. En el repositorio, abre **Settings → Pages** y elige **GitHub Actions** como origen.
4. La acción de este proyecto publicará automáticamente al subir a `main`. Espera a que el flujo termine en la pestaña **Actions**; GitHub mostrará una dirección como `https://TU-USUARIO.github.io/mindplay/`.
5. Abre ese enlace en el celular. Android/Chrome ofrece instalar desde el botón de MindPlay o el menú del navegador. En Windows/Edge o Chrome usa el botón **Instalar app** o el icono de instalación de la barra.

Para actualizar, sube los archivos nuevos al mismo repositorio. El service worker tiene una versión de caché (`mindplay-v3`); al publicar una revisión, cambia ese identificador y los parámetros de versión de `index.html` para que los dispositivos descarguen el contenido actualizado.

## Instalar en iPhone o iPad

Abre el enlace publicado en **Safari**, toca **Compartir** y elige **Añadir a pantalla de inicio**. iOS no muestra el aviso web de instalación estándar; MindPlay explica este método si se pulsa su botón de instalación. Para instalar, publicar solo por HTTPS (GitHub Pages ya lo proporciona).

## Juegos y datos

- **Memoria:** 6, 8 o 12 parejas; cuenta intentos y tiempo.
- **Preguntas y respuestas:** 5, 10 o 15 preguntas aleatorias de una colección local, cuatro opciones y puntuación por acierto.
- **Velocidad mental:** operaciones progresivas; 40, 30 o 22 segundos y un nivel inicial mayor en los retos difíciles.
- **Encuentra las diferencias:** dos o tres detalles interactivos con zonas más precisas en dificultad alta.

Los perfiles son locales a cada navegador y dispositivo. La clasificación no es una tabla global ni se sincroniza entre personas o dispositivos; eso requeriría un backend.

## Archivos

- `index.html`, `styles.css`, `app.js`: interfaz y juegos.
- `manifest.json`, `service-worker.js`: instalación y caché offline.
- `icons/`: iconos SVG y PNG de 192/512 px.
- `Iniciar MindPlay.bat` y `server.js`: servidor local sin dependencias.

## Descarga del ZIP

Con el repositorio en GitHub, puedes descargar el código fuente como ZIP desde [esta dirección](https://github.com/cazadoriq39-jpg/mindplay/archive/refs/heads/main.zip) o desde **Code → Download ZIP**. La aplicación se instala desde la URL pública de Pages con el botón **Instalar app** y el flujo compatible del navegador. No se descarga un archivo ZIP para instalarla.

