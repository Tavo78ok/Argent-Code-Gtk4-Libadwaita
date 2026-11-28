# Argen Code

**Editor de código moderno y funcional para OpenArgentOS**

Argen Code es un editor de código ligero construido con **GTK4**, **Libadwaita** y **GtkSourceView 5**. Diseñado para integrarse de forma nativa en el entorno de escritorio OpenArgentOS (Debian + Cinnamon/Xfce), ofrece una experiencia limpia, oscura y enfocada en la productividad.

![Versión](https://img.shields.io/badge/versión-0.2.3-blue)
![Licencia](https://img.shields.io/badge/licencia-GPL--3.0-green)
![GTK](https://img.shields.io/badge/GTK-4-orange)
![Libadwaita](https://img.shields.io/badge/Libadwaita-1-blueviolet)

---

## Capturas de pantalla

<p align="center">
  <img src="https://github.com/user-attachments/assets/6ac3e7dc-4a79-449d-8196-35bebd5300ea" width="48%" alt="Pantalla de bienvenida" />
  <img src="https://github.com/user-attachments/assets/7a5892b1-f352-4c95-9431-5fd8ef377d03" width="48%" alt="Editor con minimapa" />
</p>

<p align="center">
  <img src="https://github.com/user-attachments/assets/58d8d29b-11b1-49f7-b775-ee775eb054f8" width="48%" alt="Preferencias" />
  <img src="https://github.com/user-attachments/assets/0f289f92-170c-4d64-89da-b72dba253227" width="48%" alt="Explorador de archivos" />
</p>

---

## Características

- **Interfaz moderna** con Libadwaita y tema oscuro forzado
- **Pestañas** con Adw.TabView (cierre, modificación, títulos dinámicos)
- **Resaltado de sintaxis** mediante GtkSourceView 5  
  (Python, Rust, JS/TS, C/C++, Go, Markdown, YAML, JSON, HTML/CSS y más)
- **Explorador de archivos** lateral con árbol expandible
- **Minimapa** opcional
- **Búsqueda** en el archivo actual (`Ctrl+F`)
- **Preferencias** completas:
  - Tamaño de fuente
  - Esquema de color
  - Números de línea
  - Resaltado de línea actual
  - Indentación automática
  - Espacios vs tabs
  - Ancho de tabulación
- **Archivos recientes** en la pantalla de bienvenida
- **Soporte nativo** para abrir archivos desde el menú contextual del sistema (`HANDLES_OPEN`)
- **Barra de estado** con lenguaje, codificación, indentación y posición del cursor
- **Atajos de teclado** completos

---

## Requisitos

- Python 3.10+
- GTK 4
- Libadwaita 1
- GtkSourceView 5 (recomendado)

### Instalación de dependencias (Debian / OpenArgentOS)

```bash
sudo apt update
sudo apt install python3-gi python3-gi-cairo \
    gir1.2-gtk-4.0 gir1.2-adw-1 gir1.2-gtksource-5
```

---

## Instalación

### Desde el código fuente

```bash
git clone https://github.com/Tavo78ok/Argent-Code-Gtk4-Libadwaita.git
cd Argent-Code-Gtk4-Libadwaita
python3 argent-code.py
```

### Paquete .deb

```bash
./build-deb.sh
# Luego instala el .deb generado
```

### AppImage

```bash
./build-appimage.sh
```

---

## Uso

```bash
# Ejecutar
python3 argent-code.py

# Abrir archivos directamente
python3 argent-code.py archivo.py otro_archivo.rs
```

---

## Atajos de teclado

| Acción                        | Atajo              |
|-------------------------------|--------------------|
| Nueva pestaña                 | `Ctrl + N`         |
| Abrir archivo                 | `Ctrl + O`         |
| Abrir carpeta                 | `Ctrl + Shift + O` |
| Guardar                       | `Ctrl + S`         |
| Guardar como                  | `Ctrl + Shift + S` |
| Cerrar pestaña                | `Ctrl + W`         |
| Buscar                        | `Ctrl + F`         |
| Mostrar/ocultar explorador    | `Ctrl + B`         |
| Preferencias                  | `Ctrl + P`         |
| Salir                         | `Ctrl + Q`         |

---

## Configuración

La configuración se guarda automáticamente en:

```
~/.config/argen-code/config.json
```

---

## Integración con OpenArgentOS

Argen Code forma parte del ecosistema de aplicaciones nativas de **OpenArgentOS**.

- Application ID: `org.openargentos.argencode`
- Diseñado para integrarse con el tema oscuro y la estética del escritorio
- Soporte completo para apertura desde el menú contextual del sistema de archivos

---

## Licencia

Este proyecto se distribuye bajo la licencia **GNU GPL-3.0**.

Ver el archivo [LICENSE](LICENSE) para más detalles.

---

## Créditos

Desarrollado para **OpenArgentOS** — escritorio Debian argentino.  
Versión actual: **0.2.3**
