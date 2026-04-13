# Memoria INF UTFSM - Template Typst

Template en [Typst](https://typst.app/) para memorias de título del Departamento de Informática de la Universidad Técnica Federico Santa María (UTFSM).

Basado en el [template oficial en LaTeX](https://github.com/Autopawn/tex-thesis-template) del departamento, replicando fielmente el formato requerido.

## Requisitos

- [Typst](https://typst.app/) >= 0.14
- Fuente [Carlito](https://fonts.google.com/specimen/Carlito) instalada en el sistema (en Fedora: `sudo dnf install google-carlito-fonts`)

## Uso rápido

```bash
# Compilar
make

# Compilar en modo watch (recompila al guardar)
make watch

# Limpiar
make clean
```

## Estructura del proyecto

```
.
├── thesis.typ              # Archivo principal
├── metadata.typ            # Datos de la memoria (título, autor, profesores, etc.)
├── thesis.bib              # Referencias bibliográficas
├── Makefile
├── content/                # Contenido de la memoria
│   ├── introduction.typ        # Introducción (sin número)
│   ├── definicion_problema.typ  # Capítulo 1
│   ├── marco_conceptual.typ     # Capítulo 2
│   ├── solucion_propuesta.typ   # Capítulo 3
│   ├── validacion.typ           # Capítulo 4
│   ├── conclusiones.typ         # Capítulo 5
│   ├── anexos.typ               # Anexos (sin número)
│   ├── dedicatoria.typ
│   ├── acknowledgement.typ      # Agradecimientos
│   ├── resumen.typ              # Resumen en español
│   ├── abstract_en.typ          # Abstract en inglés
│   └── glosario.typ
├── layout/                 # Archivos de formato (no modificar salvo ajustes finos)
│   ├── thesis_template.typ      # Orquestador principal
│   ├── cover.typ                # Portada
│   ├── dedication.typ
│   ├── acknowledgement.typ
│   ├── abstract.typ
│   ├── glossary.typ
│   └── fonts.typ
└── figures/                # Figuras e imágenes
    └── utfsm_logo.jpg
```

## Cómo empezar

1. Clona este repositorio
2. Edita `metadata.typ` con tus datos (título, nombre, profesores, fecha)
3. Escribe tu contenido en los archivos de `content/`
4. Agrega tus referencias en `thesis.bib`
5. Compila con `make`

## Formato

El template sigue el formato oficial del Departamento de Informática:

- Papel carta (letter), fuente Carlito 12pt
- Portada con escudo UTFSM
- Dedicatoria, agradecimientos, resumen/abstract, glosario
- Índice de contenidos con formato "CAPÍTULO X: TÍTULO"
- Índice de figuras e índice de tablas
- Numeración romana en páginas preliminares, arábiga en el cuerpo
- Header con título de la memoria y línea separadora
- Footer con "Página X de N"
- Capítulos numerados y secciones sin número (Introducción, Anexos)
- Referencias bibliográficas en estilo APA

## Capítulos numerados vs sin número

Para capítulos **numerados** (con "CAPÍTULO X:"), usa:
```typst
#heading(numbering: "1")[Título del Capítulo]
```

Para secciones **sin número** (Introducción, Anexos), usa:
```typst
#heading(numbering: none)[Introducción]
```

## Créditos

- Formato original LaTeX: [Autopawn/tex-thesis-template](https://github.com/Autopawn/tex-thesis-template)
- Template base Typst: [ls1intum/thesis-template-typst](https://github.com/ls1intum/thesis-template-typst)

## Licencia

MIT
